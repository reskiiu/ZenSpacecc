create database zenspacebd character set utf8mb4 collate utf8mb4_spanish_ci;
use zenspacebd;

create table usuario(
nombre varchar(80) not null,
correo varchar(60) unique not null,
contraseña varchar(100) not null,
fecha_ingreso datetime default CURRENT_TIMESTAMP
);

create table categoria(
id_categoria int primary key auto_increment,
nombre varchar(80) not null,
descripcion text
);

create table producto(
id_producto int primary key auto_increment, 
nombre varchar(80) not null,
descripcion text,
precio decimal(10,2) not null,
stock int default 0,
estado boolean default true,
id_categoria int,
foreign key (id_categoria) references categoria(id_categoria)
on update cascade
on delete set null
);

create table pedido(
id_pedido int primary key auto_increment,
fecha_pedido datetime default current_timestamp,
estado varchar(30),
total decimal(10,2),
id_usuario int not null,
foreign key (id_usuario) references usuario(id_usuario)
);

create table detalle_pedido(
id_detalle int primary key auto_increment,
cantidad int not null,
subtotal decimal(10,2) not null,
precio_unitario decimal(10,2) not null,
id_pedido int not null,
id_producto int not null,
foreign key (id_pedido) references pedido(id_pedido)
on delete cascade
on update cascade,
foreign key (id_producto) references producto(id_producto)
);

create table pago( 
id_pago int primary key auto_increment,
metodo_pago varchar(30) not null,
estado_pago varchar(30) not null,
referencia_epayco varchar(80),
fecha_pago datetime default current_timestamp, 
id_pedido int unique not null,
foreign key (id_pedido) references pedido(id_pedido)
);

create table envio(
id_envio int primary key auto_increment,
direccion varchar(50) not null,
ciudad varchar(50) not null,
numero_guia varchar(80),
estado_envio varchar(80),
fecha_envio datetime,
id_pedido int unique not null,
foreign key (id_pedido) references pedido(id_pedido)
);

create table puntos(
id_puntos int primary key auto_increment,
total_puntos int default 0,
nivel_cliente varchar(20),
id_usuario int unique not null,
foreign key (id_usuario) references usuario(id_usuario)
);