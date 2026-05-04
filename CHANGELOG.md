# Changelog - Sistema de OS Melhorado

## Funcionalidades Implementadas

### ✅ 1. Página Pública para Solicitação de OS
- **Arquivo**: `public/request_os.php`
- Clientes podem solicitar OS sem login
- Formulário com campos necessários (título, tipo de serviço, descrição, cliente, contato)
- **Assinatura digital obrigatória** do cliente no momento da solicitação
- Notificação automática para todos os usuários quando uma nova OS é solicitada

### ✅ 2. CRUD de Tipos de Técnicos (Admin)
- **Arquivos**: 
  - `public/admin.php` (interface)
  - `public/admin_save_tecnico_type.php`
  - `public/admin_delete_tecnico_type.php`
- Apenas admin pode gerenciar tipos de técnicos
- Campos: Nome, Descrição, Status (Ativo/Inativo)
- Relacionamento com tabela `users` via `tecnico_type_id`

### ✅ 3. CRUD de Tipos de OS (Admin)
- **Arquivos**:
  - `public/admin.php` (interface)
  - `public/admin_save_service_type.php`
  - `public/admin_delete_service_type.php`
- Apenas admin pode gerenciar tipos de OS
- Código de 6 dígitos numéricos
- Validação para não excluir tipos que estão em uso

### ✅ 4. Controle Manual de Timing (Apenas Admin)
- **Arquivo**: `public/os_view.php`
- Campo especial no formulário de edição (apenas visível para admin)
- Admin pode definir manualmente `started_at` e `completed_at`
- Registro de quem alterou manualmente via `timing_manually_set_by`
- Técnicos não podem alterar horários - apenas o sistema automaticamente

### ✅ 5. Assinatura Automática do Técnico
- **Arquivo**: `public/os_view.php`
- Quando uma OS é marcada como "Executado", o sistema automaticamente cria uma assinatura do técnico responsável
- Usa o nome do técnico logado
- Assinatura é criada automaticamente se ainda não existir

### ✅ 6. Sistema de Notificações
- **Tabela**: `notifications`
- Notificações são criadas quando:
  - Nova OS é solicitada publicamente
  - Nova OS é criada pelo sistema interno
- Campo `user_id = NULL` significa notificação para todos
- Visualização no painel admin

### ✅ 7. Painel Administrativo Completo
- **Arquivo**: `public/admin.php`
- **Abas**:
  - Dashboard (estatísticas gerais)
  - Usuários (gerenciar usuários do sistema)
  - Tipos de Técnicos (CRUD)
  - Tipos de OS (CRUD)
  - Notificações (histórico)
- Link público para solicitação de OS (copiar)
- Controle total do sistema

### ✅ 8. Melhorias de Responsividade
- **Arquivo**: `public/style.css`
- Media queries para mobile (< 768px)
- Sidebar adaptável
- Tabelas responsivas com scroll horizontal
- Formulários otimizados para telas pequenas
- Botões e elementos adaptados para toque

### ✅ 9. Atualizações no Banco de Dados
- **Arquivo**: `config/db.php`
- **Novas tabelas**:
  - `notifications` - Sistema de notificações
  - `tecnico_types` - Tipos de técnicos
- **Novos campos**:
  - `users.tecnico_type_id` - Relacionamento com tipos de técnicos
  - `orders.timing_manually_set_by` - Rastreamento de alterações manuais

## Como Usar

### Para Clientes (Solicitação de OS)
1. Acesse: `http://localhost/os_manager/public/request_os.php`
2. Preencha o formulário
3. Assine digitalmente
4. Envie a solicitação

### Para Admin
1. Faça login como admin
2. Acesse **Administração** no menu lateral
3. Gerencie tipos de técnicos e tipos de OS
4. Copie o link público para compartilhar com clientes
5. Acompanhe notificações

### Para Técnicos
1. Sistema funciona normalmente
2. Ao marcar OS como "Executado", assinatura é criada automaticamente
3. Não podem alterar horários manualmente (apenas admin)

## Credenciais Padrão
- **Admin**: `admin@osmanager.black` / `password`
- **Técnico**: `tecnico@osmanager.black` / `password`

## Observações Importantes
- O banco de dados é criado automaticamente na primeira execução
- As tabelas são criadas/atualizadas automaticamente via `config/db.php`
- Assinaturas são armazenadas em base64
- Notificações são para todos quando `user_id` é NULL
