# 🐳 Docker Compose Lab — MongoDB + MySQL

Ambiente de estudo com dois bancos de dados rodando em containers Docker, conectados
por uma **rede personalizada** e com **volumes** para persistência de dados.

---

## 🗂️ Estrutura do Projeto

```
docker-compose-lab/
├── docker-compose.yml        ← Orquestração dos serviços
├── mongo-init/
│   └── 01_init.js            ← Script de inicialização do MongoDB
├── mysql-init/
│   └── 01_schema.sql         ← Schema e dados de exemplo do MySQL
└── README.md
```

---

## 🚀 Como Usar

### 1. Subir todos os containers

```bash
docker compose up -d
```

### 2. Verificar se os containers estão rodando

```bash
docker compose ps
```

### 3. Ver os logs

```bash
# Todos os serviços
docker compose logs -f

# Apenas MongoDB
docker compose logs -f mongodb

# Apenas MySQL
docker compose logs -f mysql
```

---

## 🍃 Testando o MongoDB

### Acessar o shell interativo

```bash
docker exec -it lab_mongodb mongosh -u admin -p admin123 --authenticationDatabase admin
```

### Comandos dentro do `mongosh`

```javascript
// Listar bancos
show dbs

// Usar o banco labdb
use labdb

// Listar collections
show collections

// Listar todos os produtos
db.produtos.find().pretty()

// Buscar por categoria
db.produtos.find({ categoria: "Periféricos" })

// Inserir novo produto
db.produtos.insertOne({
  nome: "Monitor LG 27'",
  categoria: "Eletrônicos",
  preco: 1899.90,
  estoque: 10,
  criado_em: new Date()
})

// Contar documentos
db.produtos.countDocuments()
```

---

## 🐬 Testando o MySQL

### Acessar o shell interativo

```bash
docker exec -it lab_mysql mysql -ulab_user -plab_pass labdb
```

### Comandos dentro do `mysql`

```sql
-- Listar tabelas
SHOW TABLES;

-- Consultar usuários
SELECT * FROM usuarios;

-- Consultar pedidos com nome do usuário (JOIN)
SELECT
  p.id         AS pedido_id,
  u.nome       AS cliente,
  p.produto_ref,
  p.quantidade,
  p.valor_total,
  p.status
FROM pedidos p
JOIN usuarios u ON p.usuario_id = u.id;

-- Inserir novo usuário
INSERT INTO usuarios (nome, email) VALUES ('João Silva', 'joao@email.com');

-- Total de vendas por status
SELECT status, SUM(valor_total) AS total
FROM pedidos
GROUP BY status;
```

---

## 🌐 Network

| Propriedade | Valor |
|---|---|
| Nome | `lab_custom_network` |
| Driver | `bridge` |
| Containers | `lab_mongodb`, `lab_mysql` |

Os containers se comunicam entre si pelo nome do serviço (ex.: `mongodb:27017`).

---

## 💾 Volumes (Persistência)

| Volume | Caminho no Container | Serviço |
|---|---|---|
| `lab_mongo_data` | `/data/db` | MongoDB |
| `lab_mysql_data` | `/var/lib/mysql` | MySQL |

> 📌 Os dados **não são perdidos** ao reiniciar os containers. Para apagar, use `docker compose down -v`.

---

## 🔌 Portas Expostas

| Serviço | Porta Host | Porta Container |
|---|---|---|
| MongoDB | `27017` | `27017` |
| MySQL | `3306` | `3306` |

---

## ⚙️ Variáveis de Ambiente

### MongoDB
| Variável | Valor |
|---|---|
| `MONGO_INITDB_ROOT_USERNAME` | `admin` |
| `MONGO_INITDB_ROOT_PASSWORD` | `admin123` |
| `MONGO_INITDB_DATABASE` | `labdb` |

### MySQL
| Variável | Valor |
|---|---|
| `MYSQL_ROOT_PASSWORD` | `root123` |
| `MYSQL_DATABASE` | `labdb` |
| `MYSQL_USER` | `lab_user` |
| `MYSQL_PASSWORD` | `lab_pass` |

---

## 🛑 Parar os Containers

```bash
# Apenas parar (dados preservados)
docker compose down

# Parar E apagar os volumes (dados perdidos!)
docker compose down -v
```

---

## 🔍 Inspecionar a Network

```bash
docker network inspect lab_custom_network
```

## 🔍 Inspecionar os Volumes

```bash
docker volume ls
docker volume inspect lab_mongo_data
docker volume inspect lab_mysql_data
```
