# Roadmap técnico — Grimório D&D 5e

Estado atualizado em 14/12/2026. A aplicação está publicada em <https://marcoszhp.github.io/grimorio-dnd/>. O escopo amplo abaixo não está concluído; marcar como feito exige evidência conforme os critérios.

## P0 — Auditoria e publicação inicial

- [x] Confirmar repositório, branch `main`, commit local/remoto e ausência de divergência.
- [x] Confirmar autenticação GitHub CLI sem expor credenciais.
- [x] Confirmar GitHub Pages ativo (`main`, raiz, estado `built`).
- [x] Confirmar URL pública respondendo HTTP 200 e servindo o HTML do Grimório.
- [x] Executar testes existentes (`node tests.js`: 20 verificações passam).
- [ ] Auditar erros e fluxos em navegador real, incluindo celular, armazenamento e acessibilidade.
- [ ] Reconciliar diferenças entre os pacotes local, público e ZIPs; identificar materiais omitidos sem publicar livros.
- [ ] Revisar segurança, desempenho, integridade do armazenamento, importação/exportação e compatibilidade Pages.

Critério de conclusão: relatório reproduzível dos fluxos principais e defeitos críticos corrigidos; nenhum material sem permissão de distribuição incluído no site.

## P1 — Motor determinístico e dados

- [ ] Definir schema versionado e recuperação de JSON inválido, com backups e múltiplos personagens.
- [ ] Completar cálculos, exceções e composições explicáveis (perícias, resistências, combate, conjuração, recursos, níveis e multiclasse).
- [ ] Separar regras 2014, suplementos, opções, terceiros, regras da casa e edição revisada 2024.
- [ ] Expandir testes unitários, progressão, personagens completos, multiclasse, armazenamento e importação/exportação.

Critério: cada cálculo implementado tem casos de teste e composição visível; conteúdo incompleto permanece identificado como não suportado.

## P2 — Tutorial, ficha e referências

- [ ] Completar as 12 etapas guiadas com validação contextual, salvamento e exemplo preenchido.
- [ ] Auditar mapa da ficha automática nas três páginas; confirmar 335 campos contra o PDF original (107/14/214 já registrados no código; confirmar arquivo e mapeamento integral).
- [ ] Explicar cada campo com significado, preenchimento, cálculo, exemplo, uso, erros e referência verificável.
- [ ] Criar índice bibliográfico estruturado com livro, capítulo, seção, página impressa/PDF e estado de verificação.
- [ ] Revisar documentos originais integralmente e documentar edição, autoria/origem, licença e compatibilidade.
- [ ] Ligar referências a documentos privados/localmente carregados e à página correta sem distribuir cópias públicas.

Critério: referências só são marcadas verificadas após conferência direta no documento correspondente; acesso local não implica link de Drive compartilhado.

## P3 — Criação, evolução e biblioteca

- [ ] Criar personagens completos e validar dependências de raça, classe, subclasse, antecedente, talento e equipamento.
- [ ] Implementar evolução até nível 20 com escolhas obrigatórias explícitas e características por classe.
- [ ] Ampliar biblioteca pesquisável, filtros, comparador e integração com o criador, com procedência para cada registro.
- [ ] Auditar valores de Vex Drakthorn e fornecer fichas demonstrativas de guerreiro, bárbaro, mago, clérigo e paladino.

Critério: fichas de exemplo têm escolhas e cálculos reproduzíveis, fontes verificadas e distinção explícita de regras da mesa.

## P4 — Interface, responsividade e acessibilidade

- [ ] Refinar identidade, logotipo e favicon mantendo grafite, marfim, dourado envelhecido e vinho definidos em `DESIGN.md`.
- [ ] Validar layouts nas larguras 360, 390, 768, 1024, 1440 e 1920 px.
- [ ] Implementar/validar temas claro e escuro, teclado, foco, contraste, movimento reduzido e impressão.

Critério: fluxos principais utilizáveis com toque e teclado, sem conteúdo cortado e com estados de foco/erro acessíveis.

## P5 — Sessão e aprendizado

- [ ] Completar modo sessão: PV/temporários, iniciativa, ataques, recursos, condições, descansos, salvamentos contra morte, dados e histórico.
- [ ] Criar simulações didáticas de ataque, dano, furtividade, perícias, vantagem/desvantagem, magias, concentração e economia de ações.
- [ ] Implementar feedback explicativo e consulta rápida com fonte.

Critério: resultados usam o motor determinístico, registram alterações de modo previsível e explicam regras aplicáveis.

## P6 — Importação, exportação e PDF

- [ ] Implementar importação/exportação JSON versionada, duplicação e backup local com validação.
- [ ] Validar impressão e geração de PDF.
- [ ] Investigar AcroForm, widgets e scripts internos do PDF sem alterar o original; documentar limites de cálculo.
- [ ] Manter carregamento local de documentos pessoais e nunca incluir PDFs protegidos no deploy sem autorização.

Critério: round-trip de exportar/importar preserva dados; PDF original fica intacto; limitações conhecidas são visíveis.

## P7 — Verificação final e publicação

- [ ] Testes de integração e e2e isolados para fluxos principais, importação/exportação e persistência.
- [ ] Verificar console, links, acessibilidade, telas, desempenho e segurança.
- [ ] Atualizar documentação de arquitetura, testes, implantação, fontes, regras, changelog e handoff.
- [ ] Publicar somente após revisão do diff e confirmação de que o remoto não contém mudanças divergentes.
- [ ] Abrir a versão publicada e validar os fluxos após deploy.

Critério: evidências concretas para os critérios finais; pendências e limitações restantes documentadas sem alegar aprovação de testes não executados.

## Decisões e dependências externas

- Preservar HTML/CSS/JS puro enquanto a arquitetura atender ao escopo; reavaliar migração incremental apenas quando houver benefício demonstrável.
- A conexão de Drive deve fornecer URL/ID acessível por quem usa a aplicação e permissão de compartilhamento adequada. Links autenticados pessoais não tornam documentos acessíveis ao público; até validar compartilhamento, oferecer carregamento local no navegador.
- O ZIP anexado contém materiais pessoais e conteúdo potencialmente protegido. Ele não é, por si só, autorização para republicação.
- A configuração local `origin` usa HTTPS. A publicação existente e o acesso HTTP 200 mostram que a falha anterior não está reproduzível nesta verificação; causa histórica do timeout não determinada.
