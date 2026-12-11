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

--3)-- Campaña de promociones: los ejecutivos quieren evaluar una campaña promocional del 10% sobre los planes para ver cómo quedarían los valores 
--y analizar en qué planes conviene aplicarla.
select nombre, precio, 
precio - COALESCE(precio * 0.10, 0) AS precio_final,duracion_dias
FROM plan;

-- 4) Envío de merchandising: Administración necesita saber si cuenta con datos de contacto o ubicación 
-- de cada sucursal para enviarles productos para vender a los socios.
SELECT
    nombre,
    COALESCE(telefono, direccion, 'Sin dato de contacto') AS dato_referencia_sede
FROM sucursal;

-- ==========================================
-- ANÁLISIS DE DATOS
-- ==========================================
-- Consulta 1: Top 5 socios por gasto total. El área comercial quiere identificar a los 5 socios con mayor gasto acumulado (y conocer su sede y plan actual) para ofrecerles beneficios de fidelidad y retención.
SELECT
    s.id_socio,
    s.nombre,
    s.apellido,
    su.nombre AS sucursal,
    pl.nombre AS plan_actual,
    SUM(p.monto) AS gasto_total
FROM socio s
JOIN sucursal su ON s.id_sucursal = su.id_sucursal
JOIN plan pl ON s.id_plan = pl.id_plan
JOIN pago p ON s.id_socio = p.id_socio
WHERE p.monto IS NOT NULL
GROUP BY s.id_socio, s.nombre, s.apellido, su.nombre, pl.nombre
ORDER BY gasto_total DESC
LIMIT 5;

-- Consulta 2: Ingresos trimestrales por sucursal. La Gerencia quiere ver los ingresos de cada sucursal agrupados por trimestre para comparar el rendimiento de las sedes.
WITH ingresos_trimestrales AS (
    SELECT
        DATE_TRUNC('quarter', p.fecha_pago) AS trimestre,
        su.nombre AS sucursal,
        COALESCE(SUM(p.monto), 0) AS total_ingresos
    FROM pago p
    JOIN socio s ON p.id_socio = s.id_socio
    JOIN sucursal su ON s.id_sucursal = su.id_sucursal
    WHERE p.fecha_pago IS NOT NULL
    GROUP BY DATE_TRUNC('quarter', p.fecha_pago), su.nombre
)
SELECT
    trimestre,
    sucursal,
    total_ingresos
FROM ingresos_trimestrales
ORDER BY trimestre, total_ingresos DESC;

-- Consulta 3: Ranking de planes por cantidad de socios. El área comercial necesita rankear los planes según su cantidad de socios inscriptos para identificar cuáles son los más elegidos en toda la cadena.
WITH socios_por_plan AS (
    SELECT
        pl.nombre AS plan,
        COUNT(s.id_socio) AS cantidad_socios
    FROM plan pl
    JOIN socio s ON pl.id_plan = s.id_plan
    GROUP BY pl.nombre
)
SELECT
    plan,
    cantidad_socios,
    RANK() OVER (ORDER BY cantidad_socios DESC) AS ranking_popularidad
FROM socios_por_plan
ORDER BY ranking_popularidad, plan;

