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


create table movimentacos(
id movimentacoes  int primary key identity(1,1),
id_produto int,
id_funcionario int,
tipo_movimentacoes varchar(10),
quantidade int not null,
data_movimentacoes date,
foreign key (id_produto) references produtos (id_produto),
foreign key (id_funcionarios) references produtos (id_funcionarios),
check (tipo_movimentacoes) in ('entrada', 'saida'))
)


create table pedidoscompra(
id_pedido  int primary key identity(1,1),
id_fornecedor int,
data_pedido date,
valor_total decimal(10,2),
foreign key (id_fornecedor) references fornecedores(id_fornecedor),
check (valor_total>0)
)


create table itenspedidos(
id_item int primary key identity(1,1),
id_pedido int,
id_produto int,
quantidade int,
valor_unitario decimal(10,2),
foreign key (id_pedido) references pedidoscompra(id_pedido),
foreign key (id_produto) references produtos(id_produto),
check (quantidade >0)
)




