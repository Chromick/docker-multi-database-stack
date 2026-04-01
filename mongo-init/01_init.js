// mongo-init/01_init.js
// Este script é executado automaticamente na primeira inicialização do MongoDB

db = db.getSiblingDB('labdb');

// Cria a collection e insere documentos de exemplo
db.createCollection('produtos');

db.produtos.insertMany([
  {
    nome: "Notebook Dell",
    categoria: "Eletrônicos",
    preco: 4599.90,
    estoque: 15,
    criado_em: new Date()
  },
  {
    nome: "Mouse Logitech MX Master",
    categoria: "Periféricos",
    preco: 599.90,
    estoque: 42,
    criado_em: new Date()
  },
  {
    nome: "Teclado Mecânico Keychron",
    categoria: "Periféricos",
    preco: 799.00,
    estoque: 28,
    criado_em: new Date()
  }
]);

// Cria índice para busca por categoria
db.produtos.createIndex({ categoria: 1 });
db.produtos.createIndex({ nome: "text" });

print("✅ MongoDB inicializado com sucesso! Collection 'produtos' criada com 3 documentos.");
