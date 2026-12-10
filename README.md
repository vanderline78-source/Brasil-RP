# GTA Brasil RP

Servidor de Roleplay para GTA San Andreas, com início em San Fierro.

## Stack
- open.mp (compatibilidade com o ecossistema SA-MP)
- Pawn
- Configuração inicial para 30 jogadores
- Porta padrão: 7777/UDP

## Estado atual
Esta é a base técnica inicial, não um servidor pronto para produção. A primeira versão inclui spawn em San Fierro, boas-vindas e comandos básicos. Sistemas de cadastro, persistência, economia, empregos, veículos, casas e administração serão implementados em etapas.

## Estrutura
- gamemodes/gta_brasil_rp.pwn — modo de jogo
- config.json — configuração do servidor
- .gitignore — arquivos locais ignorados

## Compilação
Compile o arquivo Pawn com o compilador incluído no pacote de servidor open.mp e coloque o arquivo .amx resultante na pasta `gamemodes`.

## Execução
Use o pacote oficial do servidor open.mp em uma máquina Linux/Windows ou VPS compatível. O servidor precisa expor a porta UDP configurada.

## Segurança
Não armazene senhas em texto puro. O sistema de contas deverá usar hash de senha e validação no servidor antes de ser considerado pronto para produção.
