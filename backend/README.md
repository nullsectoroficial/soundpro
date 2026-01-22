# Loja API

API completa para uma loja online (e-commerce).

## 🚀 Instalação

1. Clone o repositório
2. Instale as dependências:
```bash
npm install
```

3. Configure o arquivo `.env` com suas variáveis de ambiente

4. Inicie o servidor:
```bash
npm run dev
```

## 📝 Endpoints

### Autenticação
- `POST /api/auth/register` - Registrar novo usuário
- `POST /api/auth/login` - Fazer login

### Produtos
- `GET /api/products` - Listar todos os produtos
- `GET /api/products/:id` - Buscar produto por ID
- `POST /api/products` - Criar novo produto (admin)
- `PUT /api/products/:id` - Atualizar produto (admin)
- `DELETE /api/products/:id` - Deletar produto (admin)

### Pedidos
- `POST /api/orders` - Criar novo pedido (autenticado)
- `GET /api/orders/my-orders` - Listar meus pedidos (autenticado)
- `GET /api/orders` - Listar todos os pedidos (admin)
- `PUT /api/orders/:id` - Atualizar status do pedido (admin)

## 🛠️ Tecnologias

- Node.js
- Express
- MongoDB
- JWT para autenticação
- bcryptjs para hash de senhas

## 📦 Estrutura

```
backend/
├── src/
│   ├── config/
│   │   └── database.js
│   ├── controllers/
│   │   ├── authController.js
│   │   ├── productController.js
│   │   └── orderController.js
│   ├── middleware/
│   │   └── auth.js
│   ├── models/
│   │   ├── User.js
│   │   ├── Product.js
│   │   └── Order.js
│   ├── routes/
│   │   ├── auth.js
│   │   ├── products.js
│   │   └── orders.js
├── server.js
├── package.json
└── .env
```
