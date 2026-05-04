# OS Manager

Sistema web para gerenciamento de ordens de servico, desenvolvido como projeto academico para praticar Sistemas de Informacao, CRUD, regras de negocio e controle de processos.

## Sobre o projeto

O OS Manager simula uma plataforma de controle de atendimentos tecnicos. O sistema permite registrar ordens de servico, acompanhar status, controlar prioridades, anexar imagens, gerenciar usuarios e exportar relatorios.

## Funcionalidades

- Cadastro de ordens de servico
- Listagem e busca de ordens
- Edicao e exclusao de registros
- Controle de status: Pendente, Em Execucao e Executado
- Controle de prioridade
- Sistema de login
- Perfis de usuario: administrador, tecnico e usuario
- Upload de imagens por ordem de servico
- Assinatura digital
- Dashboard com indicadores
- Exportacao de relatorios em CSV e PDF
- Cadastro e gerenciamento de tipos de servico
- Testes automatizados com PHPUnit/Pest

## Tecnologias utilizadas

- PHP
- MySQL
- HTML
- CSS
- JavaScript
- XAMPP
- Composer
- PHPUnit/Pest

## Como executar localmente

1. Copie a pasta do projeto para `C:/xampp/htdocs/os_manager`.
2. Inicie o Apache e o MySQL pelo XAMPP.
3. Acesse `http://localhost/os_manager`.
4. O sistema cria o banco e as tabelas automaticamente, ou voce pode importar o arquivo `schema.sql`.

## Acessos de exemplo

O sistema inclui usuarios iniciais para teste local.

- Administrador: `admin@osmanager.black`
- Tecnico: `tecnico@osmanager.black`
- Senha padrao usada no projeto academico: `password`

## Estrutura principal

- `config/`: configuracoes de banco, caminhos e autenticacao
- `includes/`: funcoes auxiliares
- `public/`: telas e rotas acessiveis pelo navegador
- `public/os/`: funcionalidades de ordens de servico
- `public/admin/`: area administrativa
- `schema.sql`: estrutura do banco de dados
- `tests/`: testes automatizados

## Objetivo academico

Este projeto demonstra conhecimentos de desenvolvimento web com PHP e MySQL, incluindo CRUD, autenticacao, controle de acesso, persistencia de dados, dashboard, relatorios e organizacao de codigo.

## Observacao

Por ser um projeto PHP com banco MySQL, ele nao roda diretamente no GitHub Pages. O GitHub e usado para apresentar o codigo-fonte e a documentacao do projeto.
