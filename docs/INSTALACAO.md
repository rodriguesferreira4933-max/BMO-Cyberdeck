# Instalação e configuração

Este é um roteiro de reprodução, não uma transcrição integral de todas as instalações originais. Utilize Raspberry Pi OS Lite de 32 bits compatível com Pi 3, conexão de rede e uma conta comum. Faça backup das configurações existentes antes de alterá-las. Não execute comandos de instalação imediatamente antes de uma demonstração já funcional.

## Base

```bash
sudo apt update
sudo apt install docker.io labwc foot swaybg util-linux procps
```

Os pacotes podem variar conforme a versão da distribuição. `vcgencmd` já estava disponível no sistema testado. Verifique `command -v vcgencmd` antes de executar o diagnóstico. O Docker foi instalado pelos pacotes da distribuição; novas versões podem não oferecer suporte a ARMv7.

## Docker

```bash
sudo systemctl start docker
sudo docker run --rm hello-world
cd docker/network
sudo docker build -t bmo-network:1.0 .
sudo docker run --rm -it bmo-network:1.0
```

Dentro do contêiner: `curl --version`, `dig -v`, `dig example.com` (online), `exit`. A imagem base usa a tag padrão do Alpine, que pode mudar. Para reprodução exata futura, registre uma tag/digest compatível validado; o digest da base original não está disponível neste registro.

## Diagnóstico Bash

Mantenha `scripts/` e `lbibliotecas/` como diretórios irmãos dentro de `~/bmo-cyberdeck`. Execute `bash -n scripts/diagnostico_hardware.sh` e `bash scripts/diagnostico_hardware.sh`. Adicione ao `~/.bashrc`, sem duplicar aliases:

```bash
alias bmo-hardware='bash ~/bmo-cyberdeck/scripts/diagnostico_hardware.sh'
```

Valide com `bash -n ~/.bashrc`, execute `source ~/.bashrc` e teste `bmo-hardware`.

## Interface gráfica

Copie os arquivos de referência de `config/labwc/` para `~/.config/labwc/` e `config/foot/foot.ini` para `~/.config/foot/`, mesclando com configurações existentes. Copie `assets/bmo.png` para `~/bmo-cyberdeck/assets/bmo.png`. Inicie o Labwc em uma TTY local como usuário comum: `labwc` ou `labwc -s foot`. Teste Super + Enter. A seção de cores e o valor alpha de referência podem precisar de ajuste conforme a versão do Foot.

### Boot gráfico opcional

Somente após testar a interface manualmente, adicione ao final de `~/.profile`:

```bash
if [ "$(tty)" = "/dev/tty1" ] && [ -z "$WAYLAND_DISPLAY" ]; then
    labwc
fi
```

Em `sudo raspi-config`, selecione System Options → Boot → Console e, opcionalmente, Auto Login → console. Login automático permite acesso físico sem senha; mantenha o equipamento sob controle ou prefira login manual. Valide reiniciando. Caso necessário, use outra TTY (Ctrl+Alt+F2) ou SSH autorizado para recuperar a configuração. Não há confirmação independente de que o boot gráfico corrigido tenha funcionado no protótipo.
