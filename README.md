# Grimório D&D 5e | GitHub Pages

Aplicação estática sem build, banco de dados ou dependências externas. Abra index.html para testar localmente. Versão 0.1: tutorial, ficha esquemática com 335 campos, criador, evolução, biblioteca parcial, simulador de combate e exportação JSON/impressão. Dados do personagem ficam no armazenamento local do navegador; exporte JSON para backup.

## Publicação
O script PUBLICAR-GITHUB.bat requer Git e GitHub CLI (`gh`) instalados no Windows e conta autenticada. Cria um repositório público novo `marcoszhp/grimorio-dnd` e ativa Pages na raiz da main. Se o nome já existir, o script interrompe antes de alterar o repositório. Se a API de Pages não permitir a ativação, use Settings > Pages > Deploy from a branch > main > /(root) > Save. Não há publicação efetiva até que o comando seja executado com sucesso.

## Materiais

Os documentos em PDF ficam em `assets/docs/`. As referências da interface abrem o documento em outra guia e usam `#page=N` para indicar a página correspondente. A ficha automática original também pode ser aberta pelo acervo. Os materiais permanecem separados do código e não são modificados.

## Limitações
A biblioteca e auditoria bibliográfica são parciais. As regras de criação complexas e multiclasse precisam de validação adicional. Os exemplos não são fichas totalmente validadas. Veja RULES.md e SOURCES.md. Os testes do motor podem ser executados com `node tests.js`.
