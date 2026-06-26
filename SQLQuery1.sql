create database estoque;

use estoque;

create table fornecedores(
id_fornecedor int primary key identity(1,1),
razão_social varchar(100) not null,
cnpj char(18) unique,
email varchar(100) unique,
telefone varchar(20),
);

create table categorias(
id_categorias int primary key identity(1,1),
nome_categorias varchar(50) unique
);

create table produtos(
id_produtos int primary key identity(1,1),
nome_produtos varchar(100),
codigos_barras varchar(30),
preco decimal(10,2),
quantidade_estoque int,
id_categoria int,
id_fornecedor int,
);

foreign key (id_categoria) references  categorias (id_categoria), 
foreign key (id_fornecedor)  references fornecedores (id_fornecedor),
);

