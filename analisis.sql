consultas de análisis comentadas

-- ==========================================
-- LIMPIEZA DE DATOS
-- ==========================================
--1) Listado de socios con fecha de alta confirmada para análisis de antigüedad
SELECT nombre, apellido, fecha_alta
FROM socio
WHERE fecha_alta IS NOT NULL;

--2)Detectar planes que aún no tienen precio definido
SELECT id_plan, nombre, precio, duracion_dias
FROM plan
WHERE precio IS NULL;
