"""Gera as texturas de corpo (albedo) por variante a partir das texturas CC0
da Quaternius (Universal Base Characters) presentes em assets/characters/base/.

Modelagem procedural em duas etapas:

1. Zonas de UV: os glTF dos corpos (Superhero_Male_FullBody.gltf /
   Superhero_Female_FullBody.gltf) são lidos em Python puro e cada triângulo
   da malha do corpo é rasterizado no atlas, marcando cada pixel com a zona
   anatômica dominante (cabeça, mãos, pescoço, pés, pernas/quadril e tronco/
   braços) conforme os pesos de skin. O resultado é um mapa de zonas por
   personagem (zonas_masculino.png / zonas_feminino.png).
2. Repintura por variante: o atlas original é repintado usando esse mapa de
   zonas e a paleta do arquétipo (uniforme policial, camisa do NPC, camisola
   de paciente, infectados), acrescentando sujeira e manchas de sangue
   procedurais. A paleta da policial segue a prancha do humano e os demais
   arquétipos seguem a seção "geometria" da docs/BIBLIA_REFERENCIAS.md.

Uso (a partir da raiz do worktree):
    python docs/em-desenvolvimento/personagem-texturas/gerar_variantes.py

Saída em assets/characters/variants/ (1024x1024):
    body_police_f.png            — jogadora: policial feminina (uniforme azul-marinho)
    body_npc.png                 — funcionário da recepção: homem mais velho barbudo, camisa oliva
    body_survivor.png            — sobrevivente ferida: camisola clara de paciente (base feminina)
    body_infected_police.png     — infectado comum: policial de uniforme sujo/sangrento
    body_infected_patient_f.png  — stalker: paciente de camisola clara (base feminina)
    body_infected_tactical.png   — brute: sobrevivente tático infectado (roupa tática escura)
    body_*_normal.png / body_*_roughness.png em 1024 (reaproveitados das originais)
"""
from __future__ import annotations

import json
import os
import random
import struct
from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
BASE = os.path.join(ROOT, "assets", "characters", "base")
OUT = os.path.join(ROOT, "assets", "characters", "variants")
os.makedirs(OUT, exist_ok=True)
SIZE = 1024

# Zonas anatômicas (índices gravados no mapa de zonas).
Z_NONE = 0
Z_HEAD = 1
Z_HAND = 2
Z_NECK = 3
Z_BOOT = 4
Z_LOWER = 5
Z_UPPER = 6

_COMP = {5120: ("b", 1), 5121: ("B", 1), 5122: ("h", 2), 5123: ("H", 2), 5125: ("I", 4), 5126: ("f", 4)}
_NCOMP = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4, "MAT4": 16}


# --- Zonas de UV a partir do glTF -------------------------------------------

def _read_accessor(g: dict, blob: bytes, idx: int) -> list[tuple]:
    acc = g["accessors"][idx]
    bv = g["bufferViews"][acc["bufferView"]]
    fmt, size = _COMP[acc["componentType"]]
    n = _NCOMP[acc["type"]]
    offset = bv.get("byteOffset", 0) + acc.get("byteOffset", 0)
    stride = bv.get("byteStride") or size * n
    unpack = struct.Struct("<" + fmt * n).unpack_from
    normalized = acc.get("normalized", False)
    out = []
    for i in range(acc["count"]):
        vals = unpack(blob, offset + i * stride)
        if normalized:
            if fmt == "H":
                vals = tuple(v / 65535.0 for v in vals)
            elif fmt == "B":
                vals = tuple(v / 255.0 for v in vals)
        out.append(vals)
    return out


def _zone_of_joint(name: str) -> int:
    low = name.lower()
    if low in ("head",):
        return Z_HEAD
    if low.startswith(("hand_", "index_", "middle_", "pinky_", "ring_", "thumb_")):
        return Z_HAND
    if low == "neck_01":
        return Z_NECK
    if low.startswith(("foot_", "ball_")):
        return Z_BOOT
    if low.startswith(("pelvis", "thigh_", "calf_")):
        return Z_LOWER
    return Z_UPPER


def build_zone_mask(gltf_name: str, size: int = SIZE) -> Image.Image:
    """Rasteriza o atlas de zonas (PIL modo "L") a partir da malha do corpo."""
    path = os.path.join(BASE, gltf_name)
    g = json.load(open(path, "r", encoding="utf-8"))
    blob = open(os.path.join(BASE, g["buffers"][0]["uri"]), "rb").read()
    # O corpo é a malha com JOINTS_0 e o maior número de vértices.
    prim = None
    best = -1
    for m in g["meshes"]:
        p = m["primitives"][0]
        a = p["attributes"]
        if "JOINTS_0" in a and "TEXCOORD_0" in a:
            cnt = g["accessors"][a["POSITION"]]["count"]
            if cnt > best:
                best = cnt
                prim = p
    attrs = prim["attributes"]
    uv = _read_accessor(g, blob, attrs["TEXCOORD_0"])
    joints = _read_accessor(g, blob, attrs["JOINTS_0"])
    weights = _read_accessor(g, blob, attrs["WEIGHTS_0"])
    indices = [v[0] for v in _read_accessor(g, blob, prim["indices"])]
    jnames = [g["nodes"][j].get("name", "") for j in g["skins"][0]["joints"]]

    # Por vértice: zona e peso do osso dominante.
    v_zone = []
    v_w = []
    for i in range(len(uv)):
        wk = weights[i]
        jk = joints[i]
        b = 0
        for k in range(1, 4):
            if wk[k] > wk[b]:
                b = k
        v_zone.append(_zone_of_joint(jnames[int(jk[b])]))
        v_w.append(float(wk[b]))

    mask = bytearray(size * size)
    for t in range(0, len(indices), 3):
        ia, ib, ic = indices[t], indices[t + 1], indices[t + 2]
        ax, ay = uv[ia][0] * size, uv[ia][1] * size
        bx, by = uv[ib][0] * size, uv[ib][1] * size
        cx, cy = uv[ic][0] * size, uv[ic][1] * size
        den = (by - cy) * (ax - cx) + (cx - bx) * (ay - cy)
        if abs(den) < 1e-9:
            continue
        x0 = max(0, int(min(ax, bx, cx)) - 1)
        x1 = min(size - 1, int(max(ax, bx, cx)) + 1)
        y0 = max(0, int(min(ay, by, cy)) - 1)
        y1 = min(size - 1, int(max(ay, by, cy)) + 1)
        za, zb, zc = v_zone[ia], v_zone[ib], v_zone[ic]
        wa, wb, wc = v_w[ia], v_w[ib], v_w[ic]
        single = za == zb == zc
        inv = 1.0 / den
        for y in range(y0, y1 + 1):
            py = y + 0.5
            row = y * size
            for x in range(x0, x1 + 1):
                px = x + 0.5
                l1 = ((by - cy) * (px - cx) + (cx - bx) * (py - cy)) * inv
                l2 = ((cy - ay) * (px - cx) + (ax - cx) * (py - cy)) * inv
                l3 = 1.0 - l1 - l2
                if l1 < -0.02 or l2 < -0.02 or l3 < -0.02:
                    continue
                if single:
                    mask[row + x] = za
                    continue
                sa = l1 * wa
                sb = l2 * wb
                sc = l3 * wc
                if sa >= sb and sa >= sc:
                    mask[row + x] = za
                elif sb >= sc:
                    mask[row + x] = zb
                else:
                    mask[row + x] = zc

    # Dilatação: preenche margens das ilhas de UV (até 8 px) com o vizinho mais frequente.
    for _ in range(12):
        nxt = bytearray(mask)
        changed = False
        for y in range(1, size - 1):
            row = y * size
            for x in range(1, size - 1):
                if mask[row + x] != 0:
                    continue
                counts: dict[int, int] = {}
                for oy, ox in ((-1, 0), (1, 0), (0, -1), (0, 1)):
                    z = mask[row + oy * size + ox]
                    if z != 0:
                        counts[z] = counts.get(z, 0) + 1
                if counts:
                    nxt[row + x] = max(counts, key=lambda k: counts[k])
                    changed = True
        mask = nxt
        if not changed:
            break
    return Image.frombytes("L", (size, size), bytes(mask))


# --- Repintura por variante ---------------------------------------------------

def luma(r: float, g: float, b: float) -> float:
    return 0.299 * r + 0.587 * g + 0.114 * b


def tint_skin(r: float, g: float, b: float, tint: tuple[float, float, float]) -> tuple[int, int, int]:
    l = luma(r, g, b)
    rr = (l * 0.30 + r * 0.70) * tint[0] * 255.0
    gg = (l * 0.30 + g * 0.70) * tint[1] * 255.0
    bb = (l * 0.30 + b * 0.70) * tint[2] * 255.0
    return (int(min(255, rr)), int(min(255, gg)), int(min(255, bb)))


def cloth_shade(base_luma: float, target: tuple[float, float, float]) -> tuple[int, int, int]:
    """Tingimento de tecido: comprime a variação de luma do atlas para que as
    formas de roupa íntima pintadas na base não apareçam como manchas na roupa,
    mantendo apenas um leve sombreado de dobras."""
    t = (base_luma - 0.10) / 0.55
    t = 0.0 if t < 0.0 else (1.0 if t > 1.0 else t)
    factor = 0.80 + 0.32 * t
    return tuple(int(max(0, min(255, c * factor * 255))) for c in target)


def zone_to_region(zone: int, kind: str, neck_as_cloth: bool) -> str:
    if zone == Z_HEAD or zone == Z_HAND:
        return "skin"
    if zone == Z_NECK:
        if neck_as_cloth:
            return "upper"
        return "skin"
    if zone == Z_BOOT:
        return "boots"
    if zone == Z_LOWER:
        return "pants" if kind == "male" else "gown"
    if zone == Z_UPPER:
        return "jacket" if kind == "male" else "gown"
    return "jacket" if kind == "male" else "gown"


def add_blood(out: Image.Image, blood: float, seed: int, mask: Image.Image | None = None,
              cloth_only: bool = False) -> None:
    """Manchas de sangue procedurais: respingos difusos + gotas pequenas."""
    if blood <= 0.0:
        return
    w, h = out.size
    rnd = random.Random(seed)
    overlay = Image.new("L", (w, h), 0)
    d = ImageDraw.Draw(overlay)
    for _ in range(int(46 * blood)):
        cx = rnd.randint(0, w)
        cy = rnd.randint(0, h)
        rad = rnd.randint(int(0.010 * w), int(0.065 * w))
        ry = rad * rnd.uniform(0.45, 1.5)
        d.ellipse([cx - rad, cy - ry, cx + rad, cy + ry], fill=rnd.randint(110, 235))
    for _ in range(int(60 * blood)):
        cx = rnd.randint(0, w)
        cy = rnd.randint(0, h)
        rad = rnd.randint(2, int(0.010 * w))
        d.ellipse([cx - rad, cy - rad, cx + rad, cy + rad], fill=rnd.randint(170, 255))
    overlay = overlay.filter(ImageFilter.GaussianBlur(5))
    core = Image.new("L", (w, h), 0)
    dc = ImageDraw.Draw(core)
    for _ in range(int(18 * blood)):
        cx = rnd.randint(0, w)
        cy = rnd.randint(0, h)
        rad = rnd.randint(3, int(0.022 * w))
        dc.ellipse([cx - rad, cy - rad * rnd.uniform(0.6, 1.3), cx + rad, cy + rad * rnd.uniform(0.6, 1.3)],
                   fill=rnd.randint(120, 220))
    core = core.filter(ImageFilter.GaussianBlur(1.6))
    ov = overlay.load()
    cv = core.load()
    out_px = out.load()
    mk = mask.load() if mask is not None else None
    strength = min(1.0, blood)
    for y in range(h):
        for x in range(w):
            if cloth_only and mk is not None and mk[x, y] == 0:
                continue
            a = (ov[x, y] * 0.72 + cv[x, y] * 0.55) / 255.0 * strength
            if a > 0.02:
                r, g, b = out_px[x, y]
                a = min(0.94, a)
                out_px[x, y] = (
                    int(r * (1 - a) + 74 * a),
                    int(g * (1 - a) + 9 * a),
                    int(b * (1 - a) + 10 * a),
                )


def add_grime(out: Image.Image, grime: float, seed: int, cloth_mask: Image.Image) -> None:
    """Sujeira procedural em manchas, aplicada só sobre tecido/calçado."""
    if grime <= 0.0:
        return
    w, h = out.size
    rnd = random.Random(seed)
    noise = Image.new("L", (w, h), 160)
    d = ImageDraw.Draw(noise)
    for _ in range(int(70 * grime)):
        cx = rnd.randint(0, w)
        cy = rnd.randint(0, h)
        rad = rnd.randint(int(0.02 * w), int(0.12 * w))
        d.ellipse([cx - rad, cy - rad, cx + rad, cy + rad], fill=rnd.randint(70, 255))
    noise = noise.filter(ImageFilter.GaussianBlur(14))
    nk = noise.load()
    mk = cloth_mask.load()
    out_px = out.load()
    for y in range(h):
        for x in range(w):
            if mk[x, y] == 0:
                continue
            m = nk[x, y] / 255.0
            if m > 0.05:
                dark = 1.0 - grime * 0.55 * m
                r, g, b = out_px[x, y]
                out_px[x, y] = (
                    max(0, int(r * dark)),
                    max(0, int(g * dark * 0.985)),
                    max(0, int(b * dark * 0.95)),
                )


def make_variant(
    src: str,
    dst: str,
    kind: str,
    zones: Image.Image,
    palette: dict[str, tuple[float, float, float]],
    skin_tint: tuple[float, float, float] | None = None,
    blood: float = 0.0,
    seed: int = 1,
    grime: float = 0.0,
    neck_as_cloth: bool = False,
) -> None:
    im = Image.open(os.path.join(BASE, src)).convert("RGB")
    w, h = im.size
    out = Image.new("RGB", (w, h))
    src_px = im.load()
    dst_px = out.load()
    zpx = zones.load()
    # Máscaras auxiliares: 255 = tecido/calçado (para sujeira e sangue).
    cloth = Image.new("L", (w, h), 0)
    cloth_px = cloth.load()
    for y in range(h):
        zy = y * SIZE // h
        for x in range(w):
            z = zpx[x * SIZE // w, zy]
            reg = zone_to_region(z, kind, neck_as_cloth)
            r, g, b = src_px[x, y]
            if reg == "skin":
                if skin_tint is not None:
                    dst_px[x, y] = tint_skin(r / 255.0, g / 255.0, b / 255.0, skin_tint)
                else:
                    dst_px[x, y] = (r, g, b)
                continue
            cloth_px[x, y] = 255
            color = palette.get(reg, palette.get("jacket" if kind == "male" else "gown", (0.2, 0.2, 0.2)))
            dst_px[x, y] = cloth_shade(luma(r / 255.0, g / 255.0, b / 255.0), color)
    add_grime(out, grime, seed * 7 + 3, cloth)
    add_blood(out, blood, seed, cloth)
    out = out.resize((SIZE, SIZE), Image.LANCZOS)
    out.save(os.path.join(OUT, dst), optimize=True)
    print("gerado", dst)


# Paletas (r, g, b em 0..1) ------------------------------------------------
# Policial (prancha do humano): uniforme azul-marinho, equipamentos/couro
# quase pretos, botas pretas.
NAVY = (0.135, 0.160, 0.225)
NAVY_DIRTY = (0.140, 0.165, 0.222)
BOOT_BLACK = (0.040, 0.040, 0.044)
SICK = (0.86, 0.93, 0.82)


def main() -> None:
    male = "T_Superhero_Male_Dark.png"
    female = "T_Superhero_Female_Dark_BaseColor.png"

    print("rasterizando zonas de UV...")
    zones_m = build_zone_mask("Superhero_Male_FullBody.gltf")
    zones_f = build_zone_mask("Superhero_Female_FullBody.gltf")
    zones_m.save(os.path.join(HERE, "zonas_masculino.png"), optimize=True)
    zones_f.save(os.path.join(HERE, "zonas_feminino.png"), optimize=True)
    print("zonas geradas")

    # Jogadora — policial feminina: uniforme azul-marinho, botas pretas,
    # gola alta, pele bronzeada (a cor do cabelo vem do CharacterModel).
    make_variant(
        female, "body_police_f.png", "female", zones_f,
        palette={"gown": NAVY, "boots": BOOT_BLACK},
        skin_tint=(1.0, 0.90, 0.82), seed=11, grime=0.14, neck_as_cloth=True,
    )
    # Funcionário da recepção — homem mais velho barbudo: camisa oliva gasta,
    # calça marrom-escura e botas de couro.
    make_variant(
        male, "body_npc.png", "male", zones_m,
        palette={"jacket": (0.250, 0.290, 0.190), "pants": (0.120, 0.100, 0.078), "boots": (0.070, 0.055, 0.045)},
        skin_tint=(1.0, 0.95, 0.90), seed=23, grime=0.35,
    )
    # Sobrevivente ferida — camisola clara de paciente da enfermaria.
    make_variant(
        female, "body_survivor.png", "female", zones_f,
        palette={"gown": (0.72, 0.73, 0.68), "boots": (0.40, 0.38, 0.35)},
        skin_tint=(0.94, 0.88, 0.84), seed=31, grime=0.20, blood=0.55,
    )
    # Infectado comum — policial infectado: uniforme azul-marinho sujo e sangrento.
    make_variant(
        male, "body_infected_police.png", "male", zones_m,
        palette={"jacket": NAVY_DIRTY, "pants": (0.100, 0.115, 0.160), "boots": BOOT_BLACK},
        skin_tint=SICK, blood=0.95, seed=41, grime=0.62, neck_as_cloth=True,
    )
    # Stalker (paciente) — camisola clara de paciente, muito sangue (base feminina).
    make_variant(
        female, "body_infected_patient_f.png", "female", zones_f,
        palette={"gown": (0.56, 0.57, 0.52), "boots": (0.30, 0.30, 0.27)},
        skin_tint=(0.82, 0.90, 0.78), blood=1.0, seed=43, grime=0.60,
    )
    # Brute (tático) — roupa tática escura/oliva com sangue.
    make_variant(
        male, "body_infected_tactical.png", "male", zones_m,
        palette={"jacket": (0.095, 0.105, 0.095), "pants": (0.080, 0.086, 0.078), "boots": (0.035, 0.035, 0.035)},
        skin_tint=(0.82, 0.90, 0.78), blood=0.85, seed=47, grime=0.55,
    )

    # normal / roughness em 1024 para as variantes
    for src, dst in [
        ("T_Superhero_Male_Normal.png", "body_male_normal.png"),
        ("T_Superhero_Male_Roughness.png", "body_male_roughness.png"),
        ("T_Superhero_Female_Normal.png", "body_female_normal.png"),
        ("T_Superhero_Female_Roughness.png", "body_female_roughness.png"),
    ]:
        im = Image.open(os.path.join(BASE, src)).convert("RGB")
        im.resize((SIZE, SIZE), Image.LANCZOS).save(os.path.join(OUT, dst), optimize=True)
        print("gerado", dst)


if __name__ == "__main__":
    main()
