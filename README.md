# Grimório D&D 5e | GitHub Pages

Aplicação estática sem build, banco de dados ou dependências externas. Abra index.html para testar localmente. Versão 0.1: tutorial, ficha esquemática com 335 campos, criador, evolução, biblioteca parcial, simulador de combate e exportação JSON/impressão. Dados do personagem ficam no armazenamento local do navegador; exporte JSON para backup.

## Publicação
O script PUBLICAR-GITHUB.bat requer Git e GitHub CLI (`gh`) instalados no Windows e conta autenticada. Cria um repositório público novo `marcoszhp/grimorio-dnd` e ativa Pages na raiz da main. Se o nome já existir, o script interrompe antes de alterar o repositório. Se a API de Pages não permitir a ativação, use Settings > Pages > Deploy from a branch > main > /(root) > Save. Não há publicação efetiva até que o comando seja executado com sucesso.

## Materiais
Esta versão pública não contém os PDFs ou imagens originais do formulário. Use o seletor de arquivo do navegador para abrir PDFs pessoais nas páginas referenciadas. A ficha usa um esquema próprio baseado nos campos mapeados; na tela Ficha interativa é possível carregar uma imagem pessoal de cada página (por exemplo, as imagens page1.png, page2.png e page3.png do pacote local). Os arquivos selecionados não são enviados ao servidor, e precisam ser selecionados novamente ao recarregar. O preenchimento do PDF original continua disponível apenas no pacote local experimental.

## Limitações
A biblioteca e auditoria bibliográfica são parciais. As regras de criação complexas e multiclasse precisam de validação adicional. Os exemplos não são fichas totalmente validadas. Veja RULES.md e SOURCES.md. Os testes do motor podem ser executados com `node tests.js`.
