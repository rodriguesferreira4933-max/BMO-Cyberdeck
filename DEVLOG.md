# DEVLOG — BMO Cyberdeck V1.0

Registro retrospectivo elaborado a partir dos testes, fotografias e confirmações durante o desenvolvimento. Datas indicam as etapas registradas; não são datas de commits.

## 06–07/12 — Base Linux e conteinerização

- Definição do objetivo: cyberdeck inspirado no BMO, com Raspberry Pi 3 e tela reaproveitada.
- Raspberry Pi OS Lite em ARMv7; medição inicial: 920 MiB de RAM total, 115 MiB usados, 804 MiB disponíveis; raiz com cerca de 25 GiB disponíveis.
- Instalação/teste de ferramentas Linux, incluindo Fastfetch; primeira tentativa de interface com Openbox apresentou problemas de interação.
- Docker instalado; `hello-world` executado com sucesso em arm32v7. Versão 26.1.5+dfsg1, build a72d7cd. RAM do sistema após instalação: 166 MiB; swap sem uso.
- Alpine interativo validado; instalação de Curl e bind-tools via APK (16,8 MiB em 42 pacotes no ambiente de teste). HTTPS retornou redirecionamento 301 e DNS retornou NOERROR e registro A.
- Desanexar e reanexar contêiner testado. `docker stats` no hospedeiro retornou CPU 0%, memória 0 B / 0 B (inconclusiva), um PID.
- Construção local de `bmo-network:1.0`: 118 segundos, 17,7 MB. Curl 8.23.0 e DiG 9.20.30 verificados. Após encerrar o contêiner: 168 MiB usados e 751 MiB disponíveis. A imagem foi definida como prova de conceito, não como ferramenta completa de segurança.

## 08/12 — Diagnóstico autoral

- Modelo confirmado pelo device tree: Raspberry Pi 3 Model B Rev 1.2.
- `vcgencmd measure_temp` retornou 39,2 °C; `vcgencmd get_throttled` retornou 0x0.
- Pendrive Ventoy reconhecido, partição exFAT montada com `udisksctl`.
- Importação do script original de hardware e biblioteca do Linux Boot Kit, mantendo os originais no pendrive. O módulo de rede incompleto foi adiado.
- Teste inicial confirmou CPU, RAM, armazenamento e biblioteca; `lspci` falhou.
- GPU passou a ser exibida como especificação estática; temperatura adicionada com `vcgencmd`. Usuário confirmou funcionamento.
- Alias `bmo-hardware` configurado no `.bashrc`; erro de aspas corrigido e funcionamento confirmado.

## 09/12 — Interface gráfica e recuperação do sistema

- Logs Xorg analisados; avisos de fontes, fbdev, VGA arbiter e EDID, sem causa definitiva para a falha do Openbox.
- Operação APT bloqueada por dpkg interrompido; recuperação orientada. Atualização apresentou diálogo de reinício de serviços. Labwc instalado e executado posteriormente; remoção efetiva do Openbox não foi verificada separadamente.
- Labwc exibiu cursor e menu; terminal abriu com `labwc -s foot`. Causa da falha da opção Terminal padrão não confirmada.
- Foot e Swaybg validados. Fundo verde inicial `#B5E3BE`. `bmo-hardware` executado no ambiente gráfico. RAM: 224 MiB usados, 695 MiB disponíveis, swap 0 B (antes do Swaybg).
- Autostart e atalho Super + Enter validados; Foot recebeu título, cores e fonte personalizada. Aviso de fonte não monoespaçada corrigido.
- Teclado local passou a produzir letras trocadas. Portas USB e reinicialização não resolveram. PC Arch sem interface Wi-Fi reconhecida; celular forneceu conexão por ancoragem USB, permitindo SSH até o Raspberry via rede local.
- Variante `nativo` encontrada em `/etc/default/keyboard`; retorno à variante brasileira padrão resolveu o problema, conforme confirmação do usuário.
- Console Autologin funcionou; o `.profile` não iniciou Labwc devido a espaços ausentes em `[ ... ]`. Correção indicada; resultado do boot após correção não confirmado separadamente.

## 10/12 — Identidade visual e fechamento

- Etiquetas das telas: Samsung LTN140AT26-804 e LTN140AT22-201; resolução de trabalho 1366 × 768; controladora disponível segundo equipe. Compatibilidade elétrica e montagem devem ser verificadas pela equipe/professor.
- Wallpaper gerado, transferido por pendrive e configurado no autostart do Swaybg. Funcionamento confirmado.
- Transparência do Foot restaurada; valor exato de alpha não registrado.
- Apresentação técnica de 14 slides elaborada e revisada. Desenvolvimento de novas funcionalidades encerrado para priorizar estudo e apresentação.
- Pendências de validação: RAM final, boot gráfico automático e montagem/tela definitivas.
