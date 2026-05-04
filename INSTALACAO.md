# 🚀 INSTALAÇÃO - TechSeg OS Manager

**Guia Rápido de Instalação do Sistema de Ordens de Serviço**

---

## ⚡ **INSTALAÇÃO RÁPIDA** *(5 minutos)*

### **1️⃣ BAIXAR E INSTALAR XAMPP**
```bash
# Download: https://www.apachefriends.org/download.html
# Instalar versão mais recente (PHP 8.0+)
# Aceitar configurações padrão
```

### **2️⃣ INICIAR SERVIÇOS**
```
✅ Abrir XAMPP Control Panel
✅ Clicar em "Start" no Apache
✅ Clicar em "Start" no MySQL
```

### **3️⃣ COPIAR ARQUIVOS**
```bash
# Extrair/copiar todos os arquivos para:
C:\xampp\htdocs\os_manager\

# Estrutura deve ficar:
C:\xampp\htdocs\os_manager\index.php
C:\xampp\htdocs\os_manager\config\
C:\xampp\htdocs\os_manager\public\
```

### **4️⃣ ACESSAR SISTEMA**
```
🌐 URL: http://localhost/os_manager/
⚡ O banco de dados é criado AUTOMATICAMENTE
🔐 Login automático será redirecionado
```

---

## 🔐 **USUÁRIOS PADRÃO**

| **Usuário** | **Email** | **Senha** | **Tipo** |
|-------------|-----------|-----------|----------|
| **Administrador** | admin@osmanager.black | password | Admin |
| **Técnico** | tecnico@osmanager.black | password | Técnico |

---

## ✅ **VERIFICAR INSTALAÇÃO**

### **Teste Básico:**
```
1. http://localhost/os_manager/ → Dashboard deve carregar
2. Criar uma nova OS → Botão "Nova OS"
3. Listar OS → Menu "Ordens de Serviço"
4. Exportar relatório → Menu "Exportar CSV"
```

### **Se algo não funcionar:**
```bash
# Verificar serviços XAMPP:
✅ Apache: luz verde
✅ MySQL: luz verde

# URLs de diagnóstico:
🔧 http://localhost/os_manager/public/debug.php
🗄️ http://localhost/phpmyadmin/ (banco: techseg_os)
```

---

## 🛠️ **CONFIGURAÇÃO AUTOMÁTICA**

O sistema faz **TUDO automaticamente**:
- ✅ Cria banco de dados `techseg_os`
- ✅ Cria 7 tabelas necessárias (service_types, tecnico_types, users, orders, order_images, order_signatures, notifications)
- ✅ Insere 24 tipos de serviço
- ✅ Cria usuários padrão
- ✅ Configura permissões

**Não precisa configurar nada manualmente!**

---

## 📁 **ESTRUTURA MÍNIMA NECESSÁRIA**

```
os_manager/
├── 📄 index.php                 # Página inicial
├── 📁 config/
│   ├── 📄 db.php              # ⚡ Criação automática do banco
│   └── 📄 auth.php            # Sistema de login
└── 📁 public/
    ├── 📄 index.php           # Dashboard
    ├── 📄 style.css           # Estilos
    ├── 📄 os_list.php         # Lista de OS
    ├── 📄 os_save.php         # Criar/Salvar OS
    ├── 📄 os_view.php         # Ver/Editar OS
    └── 📁 uploads/            # Pasta de imagens
```

---

## 🚨 **PROBLEMAS COMUNS**

### **❌ "Página não carrega"**
```
Solução:
1. Verificar se XAMPP está rodando
2. Conferir URL: http://localhost/os_manager/
3. Verificar se arquivos estão em C:\xampp\htdocs\os_manager\
```

### **❌ "Apache não inicia"**
```
Solução:
1. Fechar Skype (usa porta 80)
2. Parar IIS se estiver rodando
3. Trocar porta no XAMPP Config
```

### **❌ "MySQL não inicia"**
```
Solução:
1. Parar outros MySQL em execução
2. Verificar porta 3306 livre
3. Reiniciar XAMPP como Administrador
```

### **❌ "Erro de banco"**
```
Solução:
1. Deletar pasta: C:\xampp\mysql\data\techseg_os\
2. Acessar novamente: http://localhost/os_manager/
3. Sistema recria banco automaticamente
```

---

## ⚡ **INSTALAÇÃO EXPRESSA** *(1 minuto)*

```bash
# Para quem já tem XAMPP instalado:
1. Copiar arquivos para: C:\xampp\htdocs\os_manager\
2. Iniciar Apache + MySQL no XAMPP
3. Acessar: http://localhost/os_manager/
4. Pronto! Sistema funcionando!
```

---

## 🔧 **REQUISITOS TÉCNICOS**

- ✅ **Windows** 7/8/10/11
- ✅ **XAMPP** com PHP 7.4+ e MySQL 5.7+
- ✅ **Navegador** moderno (Chrome, Firefox, Edge)
- ✅ **Espaço** 50MB livres

---

## 📞 **SUPORTE RÁPIDO**

### **URLs Importantes:**
```
🏠 Sistema: http://localhost/os_manager/
🗄️ Banco: http://localhost/phpmyadmin/
🔧 XAMPP: http://localhost/dashboard/
```

### **Comandos Úteis:**
```bash
# Verificar PHP:
C:\xampp\php\php.exe -v

# Reiniciar MySQL:
net stop mysql
net start mysql
```

---

## ✅ **CHECKLIST DE INSTALAÇÃO**

- [ ] XAMPP baixado e instalado
- [ ] Apache iniciado (luz verde)
- [ ] MySQL iniciado (luz verde)
- [ ] Arquivos copiados para `C:\xampp\htdocs\os_manager\`
- [ ] URL `http://localhost/os_manager/` abre o sistema
- [ ] Login funciona com admin@osmanager.black / password
- [ ] É possível criar uma nova OS
- [ ] Dashboard mostra estatísticas

**Se todos os itens estão ✅ = Sistema instalado com sucesso!**

---

**🚀 Sistema pronto para uso! Instalação completa em menos de 5 minutos!**