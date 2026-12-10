# Testes e critérios de aceitação

| Teste | Evidência / resultado |
|---|---|
| Arquitetura | `uname -m`: armv7l |
| Docker inicial | hello-world em arm32v7 |
| Alpine | Shell interativo, instalação APK e rede funcionando |
| Imagem personalizada | 17,7 MB, build de 118 s, Curl 8.23.0 e DiG 9.20.30 |
| Diagnóstico Bash | Biblioteca, CPU, RAM, armazenamento, temperatura e alias funcionais; GPU estática |
| Interface | Labwc, cursor, Foot e Swaybg funcionais |
| Atalho | Super + Enter confirmado |
| Wallpaper/transparência | Confirmados pelo usuário |
| Teclado | Recuperação confirmada |
| Boot gráfico | Console autologin confirmado; Labwc pós-correção pendente de confirmação |
| Montagem definitiva | Não confirmada neste registro |

## Medições de memória

| Etapa | Total (MiB) | Usada (MiB) | Disponível (MiB) | Swap usada |
|---|---:|---:|---:|---|
| Inicial | 920 | 115 | 804 | 0 B |
| Docker instalado | 920 | 166 | 753 | 0 B |
| Após build, contêiner encerrado | 920 | 168 | 751 | 0 B |
| Labwc + Foot, antes de Swaybg | 920 | 224 | 695 | 0 B |

A diferença de 51 MiB após instalar Docker não mede exclusivamente o daemon. A diferença de 109 MiB entre inicial e gráfico não mede exclusivamente Labwc. As condições não foram controladas como em benchmark de laboratório.

## Validação final antes da entrega

- [ ] Conferir boot automático ou manter plano manual `labwc`.
- [ ] Conferir tela/controladora e montagem com o professor.
- [ ] Executar `free -h`, `vcgencmd measure_temp`, `vcgencmd get_throttled`, `df -h /` e registrar valores reais.
- [ ] Testar bmo-hardware e Docker offline com `dig -v`.
- [ ] Inserir fotos autorizadas e nomes no README/apresentação.
- [ ] Conferir código e configurações reais antes de publicar.

## Referências técnicas para consulta

- Raspberry Pi: https://www.raspberrypi.com/documentation/
- Docker: https://docs.docker.com/
- Labwc: https://labwc.github.io/
- Alpine: https://wiki.alpinelinux.org/
- GNU Bash: https://www.gnu.org/software/bash/manual/
