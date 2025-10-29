create database if not exists grupo5;
use grupo5;


create table login (
email varchar(100) primary key not null,
password_hash VARCHAR(255) NOT NULL, 
username varchar (20));

create table marca(
codigo int primary key,
marca varchar(50),
fabricante varchar(50));

create table referencia(
codigo int primary key,
referencia varchar(50),
quantidade int,
codigo_marca int,
foreign key (codigo_marca) references marca(codigo) on delete cascade);

create table cor(
codigo int primary key,
cor varchar(30),
codigo_marca int,
codigo_referencia int,
foreign key (codigo_marca) references marca(codigo) on delete cascade,
foreign key (codigo_referencia) references referencia(codigo) on delete cascade);

create table celular(
codigo int primary key,
preco double, 
codigo_marca int,
codigo_referencia int,
codigo_cor int,
foreign key (codigo_marca) references marca(codigo) on delete cascade,
foreign key (codigo_referencia) references referencia(codigo) on delete cascade,
foreign key (codigo_cor) references cor(codigo) on delete cascade);

create table vendedor (
codigo INT PRIMARY KEY,
nome VARCHAR(50) NOT NULL,
apelido VARCHAR(50) NOT NULL);

create table vendas (
codigo_venda int primary key,
codigo_marca int,
codigo_referencias int,
quantidade int,
codigo_vendedor int,
foreign key (codigo_marca) references marca(codigo) on delete cascade,
foreign key (codigo_referencias) references referencia(codigo) on delete cascade,
foreign key (codigo_vendedor) references vendedor (codigo) on delete cascade);

show tables;

