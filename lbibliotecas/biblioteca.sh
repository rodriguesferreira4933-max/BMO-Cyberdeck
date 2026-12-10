#!/usr/bin/env bash
# Reconstrução de referência a partir da biblioteca autoral enviada na conversa.
mostrar_titulo() {
    echo ' ==================================='
    echo '|        BMO CYBERDECK 1.0          |'
    echo ' ==================================='
}
mostrar_linha() { echo '-----------------------------------------------'; }
separar_bonito() { echo '###################################'; }
mostrar_aviso() { echo "[AVISO] $1"; }
mostrar_erro() { echo "[ERRO] $1"; }
mostrar_sucesso() { echo "[OK] $1"; }
verificar_comando() { command -v "$1" >/dev/null 2>&1; }
verificar_dependencia() {
    local comando="$1"
    if verificar_comando "$comando"; then
        mostrar_sucesso "$comando encontrado"
    else
        mostrar_erro "$comando não encontrado"
        return 1
    fi
}
vazio() { echo; }
borda() { echo '==============================================='; }
executar_diagnostico() {
    local comando="$1"
    if verificar_comando "$comando"; then
        "$@"
    else
        mostrar_erro "$comando não está instalado"
        return 1
    fi
}
