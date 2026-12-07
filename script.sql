CREATE TABLE cliente(
	id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE perfil (
    id_perfil SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
 
    id_cliente INT NOT NULL UNIQUE
        REFERENCES cliente(id_cliente)
);

CREATE TABLE pedido (
    id_pedido SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE produto(
	id_produto SERIAL PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	preco DECIMAL(10,2) NOT NULL,
);

CREATE TABLE pedido_produto(
id_pedido_produto SERIAL PRIMARY KEY,

		id_pedido INT NOT NULL UNIQUE
        REFERENCES pedido(id_pedido)

		id_produto INT NOT NULL UNIQUE
        REFERENCES produto(id_produto)
);

CREATE TABLE categoria(
	id_categoria SERIAL PRIMARY KEY,
	nome VARCHAR(50) NOT NULL,
)

CREATE TABLE pagamento(
	id_pagamento SERIAL PRIMARY KEY,
	forma_pagamento VARCHAR(50) NOT NULL,

	
	preco INT NOT NULL UNIQUE
        REFERENCES produto(preco)
)