create schema s16a1 character set utf8mb4 collate utf8mb4_general_ci;

use s16a1 ;

create table cliente (

id int primary key not null auto_increment,
nome varchar (100),
email varchar (100) unique,
telefone int

);

create table pedidos (
 id int primary key not null auto_increment,
 data_do_pedido date,
 valor decimal(10,2),
 id_cliente int,
 foreign key (id_cliente) references cliente(id)
);


create table produto (
id int primary key not null auto_increment,
preco decimal(10,2)
);

create table item_pedido (
id int primary key not null auto_increment,
id_pedido int,
id_produto int,
foreign key (id_pedido) references pedidos(id),
foreign key (id_produto) references produto(id),
quantidade int
);

alter table produto add column nome_produto varchar( 100);

alter table pedidos drop column nome_produto;

DELETE FROM produto where id=5;



insert into cliente (nome, email, telefone)
values
	('Ana Silva', 'ana.silva@email.com', 991234567),
	('Bruno Souza', 'bruno.souza@email.com', 998765432),
	('Carlos Lima', 'carlos.lima@email.com', 995551234);
    
insert into produto (nome_produto, preco) 
values
	('Caderno Spiral', 15.50),
	('Mochila Escolar', 49.90),
	('Tênis Esportivo', 120.00),
	('Caneta Azul', 5.75),
	('Jaqueta Jeans', 89.99);
    
insert into pedidos (data_do_pedido, valor, id_cliente) 
values
	('2026-06-01', 150.50, 1),
	('2026-06-02', 89.90, 2),
	('2026-06-03', 250.00, 1),
	('2026-06-04', 45.30, 3);
	
        

SELECT c.id, c.nome, COUNT(p.id) AS quantidade_pedidos 
FROM cliente AS c 
INNER JOIN pedidos AS p ON c.id = p.id_cliente 
GROUP BY c.id, c.nome;

create index idx_email on cliente(emial);

explain select * from cliente where email='ana.silva@email.com';

    


