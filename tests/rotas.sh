#!/usr/bin/env bash
# Executar na raiz. Uso GODOT=/caminho/godot bash tests/rotas.sh
set -euo pipefail
out=$(mktemp -d)
export XDG_DATA_HOME="$out/user"
echo "Logs em $out"
run() {
    local label="$1" script="$2"
    shift 2
    local log="$out/$label.txt"
    "${GODOT:-godot}" --headless --fixed-fps 30 --script "tests/$script.gd" -- "$@" >"$log" 2>&1
    if grep -E 'ERROR:|SCRIPT ERROR|FALHA|Parse Error' "$log"; then
        exit 1
    fi
    if [[ "$script" == percurso ]]; then
        grep -E '^Documentos 6 resgate (true|false) extração true' "$log"
    fi
    echo "OK $label"
}
run chave percurso
run chave-cedo percurso cedo
run servico percurso alternativo
run servico-cedo percurso alternativo cedo
run gravar checkpoint gravar
run continuar checkpoint
run energia energia
run radio radio
run integracao integracao_cabana
