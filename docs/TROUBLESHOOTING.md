# Erros e soluções

| ID | Sintoma | Causa / evidência | Resolução / estado |
|---|---|---|---|
| ERR-001* | Openbox sem cursor/interação adequada | Causa exata não identificada | Migração para Labwc; interface funcional |
| ERR-002 | `docker: not found` dentro do Alpine | CLI ausente no contêiner | Executar Docker no hospedeiro; resolvido |
| ERR-003 | `unknown shorthand flag`, contexto ausente, `pull access denied` | Confusão entre build/run e falta do ponto final | `docker build -t bmo-network:1.0 .`; resolvido |
| ERR-004 | Falha ao montar `/dev/sdb1` | Nome incorreto do dispositivo | Identificar com lsblk; montar `/dev/sda1` no teste; resolvido |
| ERR-005 | lspci não encontrou método de acesso PCI | GPU integrada e ausência de acesso PCI nesse Pi | Exibir especificação estática e usar vcgencmd para temperatura; resolvido |
| ERR-006 | `.bashrc`: unexpected EOF | Provável aspa incorreta/não fechada | Reescrever alias, validar e recarregar; resolvido |
| ERR-007 | APT bloqueado por dpkg interrompido | Operação anterior incompleta | `sudo dpkg --configure -a`; Labwc instalado depois, reparo específico não comprovado separadamente |
| ERR-008 | Foot alerta fonte não monoespaçada | DejaVu Sans | Usar DejaVu Sans Mono; resolvido segundo usuário |
| ERR-009 | Letras trocadas na TTY | XKBVARIANT="nativo" | Recuperação via SSH, variante vazia e reinício; resolvido |
| ERR-010 | Login automático sem Labwc | Espaços ausentes nos testes `[ ... ]` | Corrigir `.profile`; boot pós-correção não confirmado |

\* ERR-001 é uma identificação retrospectiva proposta para a primeira falha gráfica; o rótulo original não está comprovado.

## Recuperação do teclado (ERR-009)

O computador não tinha Wi-Fi reconhecido e o cabo Ethernet estava no Raspberry. O celular conectado ao Wi-Fi forneceu uma interface de rede USB ao PC Arch. Com SSH autorizado e credenciais da própria conta, foi possível editar o Raspberry sem depender do teclado local.

Foi encontrado `XKBVARIANT="nativo"` com `XKBLAYOUT="br"`. Para o teclado brasileiro QWERTY utilizado, a variante foi restaurada para `XKBVARIANT=""`. A orientação incluiu backup de `/etc/default/keyboard`, `sudo setupcon --save-only` e reinicialização. O usuário confirmou retorno do teclado normal.

## Observações adicionais

- `docker stats` exibiu memória 0 B / 0 B; possível falta de contabilização de memória por cgroups, não confirmada. Não interpretar como consumo zero.
- Menu padrão do Labwc não abriu Foot inicialmente; `labwc -s foot` e atalho personalizado funcionaram. Causa original desconhecida.
- `alpha=1.0` deixa o Foot opaco; redução de alpha restaurou a transparência.
- Nunca publique IPs pessoais, credenciais, números de série ou fotografias de terceiros sem autorização.
