--scripts de creación de tablas e inserción de datos (o instrucciones de carga del dataset)

-- ==========================================
-- CREACIÓN DE BASE DE DATO Y TABLAS
-- ==========================================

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

-- ==========================================
-- CARGA DE DATOS
-- ==========================================
--1) Insercción de datos para la tabla sucursal 
INSERT INTO sucursal (nombre, direccion, telefono) VALUES
('Sede Centro', 'Av. Corrientes 1250', '1145001001'),
('Sede Palermo', 'Honduras 4820', '1145001002'),
('Sede Belgrano', 'Av. Cabildo 2140', NULL),
('Sede Caballito', 'Av. Rivadavia 5120', '1145001004'),
('Sede Caseros', 'Av. San Martin 2890', '1145001005'),
('Sede Ramos Mejia', 'Av. de Mayo 410', NULL),
('Sede Almagro', NULL, '1145001007'),
('Sede Recoleta', 'Santa Fe 2680', '1145001008'),
('Sede Villa Crespo', 'Cordoba 4310', NULL),
('Sede Flores', 'Av. Rivadavia 6900', NULL),
('Sede Devoto', 'Av. Lincoln 3950', '1145001011'),
('Sede Nuñez', 'Av. Libertador 7410', '1145001012'),
('Sede San Telmo', 'Defensa 890', NULL),
('Sede Barracas', 'Av. Montes de Oca 1120', '1145001014'),
('Sede Moron', '25 de Mayo 230', '1145001015'),
('Sede Haedo', NULL, NULL),
('Sede Ciudadela', 'Rivadavia 12450', '1145001017'),
('Sede Liniers', 'Av. Rivadavia 11380', NULL),
('Sede Colegiales', 'Elcano 3210', '1145001019'),
('Sede Boedo', 'Av. Boedo 950', '1145001020');

select * from sucursal;

--2) Insercción de datos para la tabla plan
INSERT INTO plan (nombre, precio, duracion_dias) VALUES
('Pase Libre Mensual', 38000.00, 30),
('Musculacion 3x Semana', 29000.00, 30),
('Plan Trimestral', 98000.00, 90),
('Plan Semestral', 180000.00, 180),
('Plan Anual Promo', 320000.00, 365),
('Natacion Libre', 42000.00, 30),
('Funcional y Cardio', 31000.00, 30),
('Pase Diario', 4500.00, 1),
('Plan Estudiante', 24000.00, 30),
('Plan Senior', 25000.00, 30),
('Plan Verano', NULL, 60),
('Plan Invierno', 55000.00, NULL),
('Cross Training', 36000.00, 30),
('Pilates Reformer', 48000.00, 30),
('Boxeo Recreativo', 33000.00, 30),
('Plan Duo Mensual', 68000.00, 30),
('Plan Familiar', 95000.00, 30),
('Pase Fin de Semana', 18000.00, 30),
('Plan Prueba', NULL, 7),
('Plan VIP All Access', 52000.00, NULL);

select * from plan;

--3) Insercción de datos para la tabla entrenador
INSERT INTO entrenador (nombre, apellido, especialidad, id_sucursal) VALUES
('Lucas', 'Fernandez', 'Musculacion', 1),
('Valentina', 'Gomez', 'funcional', 2),
('Mateo', 'Rodriguez', 'NATACION', 1),
('Sofia', 'Lopez', NULL, 3),
('Tomas', 'Martinez', 'Crossfit', 4),
('Camila', 'Diaz', NULL, 5),
('Agustin', 'Perez', 'Cardio', 6),
('Martina', 'Sanchez', 'Pilates', 7),
('Joaquin', 'Romero', 'boxeo', 8),
('Lucia', 'Sosa', 'Musculacion', NULL),
('Facundo', 'Alvarez', NULL, 9),
('Julieta', 'Torres', 'Funcional', 10),
('Nicolas', 'Ruiz', 'Natacion', 11),
('Micaela', 'Ramirez', NULL, 12),
('Ignacio', 'Flores', 'Fuerza', 13),
('Agostina', 'Acosta', 'Stretching', 14),
('Bautista', 'Benitez', 'musculacion', 15),
('Candela', 'Medina', NULL, NULL),
('Ramiro', 'Herrera', 'Cardio', 16),
('Florencia', 'Castro', 'Funcional', 17);

select * from entrenador;

--4) Insercción de datos para la tabla socio
INSERT INTO socio (nombre, apellido, mail, fecha_alta, id_plan, id_sucursal) VALUES
('Martin', 'Suarez', 'martin.suarez@mail.com', '2026-01-10', 1, 1),
('Carla', 'Vega', 'carla.vega@mail.com', '2026-01-15', 2, 2),
('Diego', 'Molina', 'diego.molina@mail.com', NULL, 3, 3),
('Paula', 'Ortiz', 'paula.ortiz@mail.com', '2026-02-01', 1, 4),
('Hernan', 'Silva', 'hernan.silva@mail.com', '2026-02-05', NULL, 5),
('Romina', 'Rojas', 'romina.rojas@mail.com', '2026-02-12', 4, NULL),
('Esteban', 'Cabrera', 'esteban.cabrera@mail.com', NULL, 6, 1),
('Brenda', 'Navarro', 'brenda.navarro@mail.com', '2026-03-03', 7, 2),
('Leandro', 'Mendoza', 'leandro.mendoza@mail.com', '2026-03-10', 2, 5),
('Natalia', 'Guzman', 'natalia.guzman@mail.com', '2026-03-18', 13, 6),
('Gaston', 'Rios', 'gaston.rios@mail.com', NULL, NULL, 7),
('Melina', 'Paz', 'melina.paz@mail.com', '2026-04-02', 14, 8),
('sebastian', 'Juarez', 'sebastian.juarez@mail.com', '2026-04-11', 15, 9),
('Aylen', 'Vargas', 'aylen.vargas@mail.com', '2026-04-20', 1, 10),
('Cristian', 'Luna', 'cristian.luna@mail.com', NULL, 8, 11),
('Solange', 'Ferreyra', 'solange.ferreyra@mail.com', '2026-05-04', 16, 12),
('Dario', 'Peralta', 'dario.peralta@mail.com', '2026-05-14', 17, 13),
('Yamila', 'Godoy', 'yamila.godoy@mail.com', '2026-05-22', 9, 14),
('Franco', 'Morales', 'franco.morales@mail.com', NULL, 10, 15),
('Carolina', 'Gimenez', 'carolina.gimenez@mail.com', '2026-06-01', 20, 16);

select * from socio;

--5) Insercción de datos para la tabla pago
INSERT INTO pago (id_socio, monto, fecha_pago, medio_pago) VALUES
(1, 38000.00, '2026-01-10', 'efectivo'),
(2, 29000.00, '2026-01-15', 'Tarjeta de credito'),
(3, 98000.00, '2026-01-20', 'transferencia'),
(4, NULL, '2026-02-01', 'EFECTIVO'),
(5, 38000.00, NULL, 'debito'),
(6, 180000.00, '2026-02-12', 'TRANSFERENCIA'),
(7, 42000.00, '2026-02-18', NULL),
(8, 31000.00, '2026-03-03', NULL),
(9, 29000.00, '2026-03-10', 'tarjeta de debito'),
(10, 36000.00, '2026-03-18', 'TC'),
(11, NULL, NULL, 'efectivo'),
(12, 48000.00, '2026-04-02', 'Transferencia'),
(13, 33000.00, '2026-04-11', NULL),
(14, 38000.00, '2026-04-20', 'Efectivo'),
(15, 4500.00, '2026-04-25', 'Débito'),
(16, 68000.00, '2026-05-04', 'tarjeta credito'),
(17, 95000.00, '2026-05-14', 'transf'),
(18, 24000.00, NULL, 'efectivo'),
(19, 25000.00, '2026-06-02', NULL),
(NULL, 52000.00, '2026-06-05', 'transferencia');

select * from pago;
