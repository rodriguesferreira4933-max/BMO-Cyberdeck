# BMO Cyberdeck — Version 1.0

> Hardware, Linux, redes e conteinerização | Projeto Técnico em Informática — Senac

![Wallpaper do BMO](assets/bmo.png)

O BMO Cyberdeck é um protótipo de computador personalizado inspirado no personagem BMO, de Hora de Aventura. O projeto combina um Raspberry Pi 3, reaproveitamento de uma tela de notebook, ferramentas de administração Linux, diagnóstico autoral em Bash e aplicações conteinerizadas. O objetivo é demonstrar a integração dessas tecnologias com recursos limitados, não substituir uma estação de trabalho convencional.

**Período de desenvolvimento:** 06–10/12/2026. **Entrega prevista:** 11/12/2026.

## Hardware

| Componente | Especificação |
|---|---|
| Placa | Raspberry Pi 3 Model B Rev 1.2 |
| SoC | Broadcom BCM2837, Cortex-A53, quatro núcleos, CPU de 64 bits |
| Sistema em uso | ARMv7 de 32 bits (`armv7l`) |
| GPU | Broadcom VideoCore IV integrada |
| RAM | 1 GB nominal; 920 MiB reconhecidos na medição |
| Armazenamento | microSD de 32 GB (29,7 GiB detectados) |
| Tela prevista | LCD de notebook Samsung de 14 polegadas, 1366 × 768, com controladora disponível |
| Gabinete | Inspirado no BMO; montagem final ainda não comprovada neste registro |

## Arquitetura

```mermaid
flowchart BT
 H[Hardware Raspberry Pi 3] --> K[Raspberry Pi OS Lite / kernel Linux]
 K --> N[Ferramentas nativas]
 K --> B[Scripts Bash]
 K --> D[Docker Engine]
 K --> L[Labwc / Wayland]
 L --> F[Foot e Swaybg]
 D --> C[bmo-network:1.0]
```

A interface gráfica é opcional para o funcionamento do diagnóstico e do Docker. O sistema tem base Debian; a edição Lite permite instalar seletivamente os componentes necessários.

## Funcionalidades

- Diagnóstico de CPU, memória, armazenamento e temperatura com `bmo-hardware`.
- Exibição da especificação conhecida da GPU (não é detecção dinâmica).
- Biblioteca Bash reutilizável, verificação de dependências e formatação de saída.
- Ferramentas Linux para diagnóstico e administração de redes autorizadas.
- Docker Engine 26.1.5+dfsg1 validado em ARMv7.
- Imagem local `bmo-network:1.0`, baseada em Alpine, contendo Curl e DiG.
- Compositor Labwc, terminal Foot, wallpaper com Swaybg, cores e transparência personalizadas, atalho Super + Enter.

## Resultados observados

| Etapa | RAM usada pelo sistema |
|---|---:|
| Sistema inicial | 115 MiB |
| Após instalar Docker | 166 MiB |
| Após construir a imagem e sair do contêiner | 168 MiB |
| Labwc e Foot abertos, antes de iniciar Swaybg | 224 MiB |

No teste gráfico: 695 MiB disponíveis, 0 B de swap em uso, aproximadamente 24,3% da RAM usada. A imagem personalizada ocupava 17,7 MB e foi construída em 118 s. Temperatura registrada em teste anterior: 39,2 °C; `get_throttled=0x0`.

As medições são instantâneos do sistema inteiro, não benchmarks isolados nem resultados finais com wallpaper. O `docker stats` retornou `0 B / 0 B` para memória, portanto não permite estimar a RAM individual do contêiner.

## Demonstração

1. Abra o Foot com Super + Enter.
2. Execute `bmo-hardware`.
3. Execute `sudo docker run --rm -it bmo-network:1.0`.
4. No contêiner, execute `dig example.com` (internet necessária) ou `dig -v` (offline).
5. Execute `exit` e, no hospedeiro, `free -h`.

## Documentação e reprodução

- [Instalação e configuração](docs/INSTALACAO.md)
- [Histórico de desenvolvimento](DEVLOG.md)
- [Erros e soluções](docs/TROUBLESHOOTING.md)
- [Testes e limitações](docs/TESTES.md)
- [Dockerfile](docker/network/Dockerfile)
- [Script Bash de referência](scripts/diagnostico_hardware.sh)
- [Biblioteca Bash de referência](lbibliotecas/biblioteca.sh)

Os scripts e configurações deste pacote foram reconstruídos a partir dos trechos da conversa; compare-os com os arquivos reais do Raspberry antes de publicar. As versões reais têm prioridade. O wallpaper incluído foi gerado para o projeto; não é fotografia do protótipo.

## Estado e próximos passos

Software funcional conforme testes e confirmações do desenvolvimento. Ainda faltam confirmação independente do boot gráfico após a correção do `.profile`, medição final com wallpaper e teste da tela/montagem definitiva. O módulo autoral de redes e a integração de outras imagens ficaram fora do escopo da V1.0.

## Créditos

Projeto acadêmico do curso Técnico em Informática — Senac. Preencher nomes dos integrantes e professor responsável antes da publicação. BMO é um personagem de Hora de Aventura; este é um projeto educacional não oficial, sem associação com os titulares da obra. Definir licença para o código autoral somente com autorização dos autores. Componentes de terceiros mantêm suas licenças próprias.
