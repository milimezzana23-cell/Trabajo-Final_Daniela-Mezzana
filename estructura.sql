scripts de creación de tablas e inserción de datos (o instrucciones de carga del dataset)
  
--1) Crear la base de datos
create database capstone_project;

--2) Creación de las tablas
create table sucursal(
id_sucursal serial primary key,
nombre varchar(30) not null,
direccion varchar(40),
telefono varchar(15));
 
create table plan(
id_plan serial primary key,
nombre varchar(30) not null,
precio numeric (10,2),
duracion_dias integer);
 
create table entrenador(
id_entrenador serial primary key,
nombre varchar(20) not null,
apellido varchar(20) not null,
especialidad varchar(20),
id_sucursal int references sucursal(id_sucursal));
 
create table socio(
id_socio serial primary key,
nombre varchar(20) not null,
apellido varchar(20) not null,
mail varchar(50) unique not null,
fecha_alta date,
id_plan int references plan(id_plan) ,
id_sucursal int references sucursal(id_sucursal));
 
create table pago(
id_pago serial primary key,
id_socio int references socio(id_socio),
monto numeric(10,2),
fecha_pago date,
medio_pago varchar(20));
