#!/usr/bin/env bash
# Reconstrução de referência; compare com o código real antes de publicar.
source "$(dirname "${BASH_SOURCE[0]}")/../lbibliotecas/biblioteca.sh" || exit 1
mostrar_titulo
mostrar_linha
echo '========== DIAGNÓSTICO DE HARDWARE =========='
mostrar_linha
verificar_dependencia lscpu
verificar_dependencia lsblk
verificar_dependencia free
verificar_dependencia vcgencmd

diagnostico_cpu() {
    vazio; borda
    echo '======== INFORMAÇÕES DA CPU =================='
    mostrar_linha
    if verificar_comando lscpu; then
        LC_ALL=C lscpu | grep -E 'Architecture|Model name|CPU\(s\)|Thread|Core|Socket|Virtualization'
    else
        mostrar_erro 'lscpu não está disponível'
    fi
    borda
}
diagnostico_gpu() {
    vazio; borda
    echo '======== INFORMAÇÕES DA GPU =================='
    mostrar_linha
    echo 'GPU: Broadcom VideoCore IV (especificação do Pi 3)'
    echo 'Tipo: Integrada ao SoC'
    borda
}
diagnostico_ram() {
    vazio; borda
    echo '======== INFORMAÇÕES DA MEMÓRIA RAM =========='
    mostrar_linha
    executar_diagnostico free -h
    mostrar_linha
}
diagnostico_armazenamento() {
    vazio; borda
    echo '======= INFORMAÇÕES DE ARMAZENAMENTO ========='
    mostrar_linha
    executar_diagnostico lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS
    mostrar_linha
}
diagnostico_temperatura() {
    vazio; borda
    echo '======== TEMPERATURA DA CPU ========'
    mostrar_linha
    executar_diagnostico vcgencmd measure_temp
    borda
}
diagnostico_cpu
diagnostico_gpu
diagnostico_ram
diagnostico_armazenamento
diagnostico_temperatura
