# Proyecto Capstone: Análisis Exploratorio de Datos (EDA) en PostgreSQL
descripción del problema de negocio, hallazgos principales y pasos para ejecutar el código

##Descripcion del problema: 
El gimnasio requiere un sistema que permita almacenar y gestionar de forma centralizada la información de sus socios, planes de suscripción, entrenadores, sucursales y pagos realizados.

Sin una base de datos organizada, la administración tendría dificultades para:
- Controlar los socios registrados.
- Gestionar las sucursales y el personal asignado.
- Administrar los planes de membresía.
- Registrar y consultar pagos.
- Obtener información para la toma de decisiones.

##Diagrama de Entidad-Relación (DER)
<img width="1028" height="520" alt="Captura de pantalla 2026-12-05 163221" src="https://github.com/user-attachments/assets/093fa57b-67db-4afd-877c-04e6fc00777f" />

##Estructura del modelo relacional

<img width="736" height="380" alt="sucursal y plan" src="https://github.com/user-attachments/assets/a662f738-6490-429f-8a2a-2f170a5ab15b" />
<img width="742" height="472" alt="entrenador y socio" src="https://github.com/user-attachments/assets/8df8b400-dc97-499c-88fe-479e68bfff11" />
<img width="737" height="210" alt="pago" src="https://github.com/user-attachments/assets/bb3a8839-cc8a-47cd-9f2a-906a39d17754" />

## Ejecución y creación de tablas
El proyecto se desarrolla utilizando **PostgreSQL** como motor de base de datos y **DBeaver** para administrar la conexión y ejecutar los scripts SQL.
El script `estructura.sql` crea la base de datos `capstone_project` y define las 5 tablas normalizadas del modelo (`sucursal`, `plan`, `entrenador`, `socio` y `pago`) junto con sus claves primarias, foráneas y restricciones:

-Importes y precios: definidos con `NUMERIC(10,2)` (`precio` en `plan` y `monto` en `pago`) para evitar errores de redondeo decimal.
-Fechas: definidas con tipo `DATE` (`fecha_alta` en `socio` y `fecha_pago` en `pago`).

### Cómo ejecutarlo en PostgreSQL con DBeaver
1. Conectarse al servidor de **PostgreSQL** desde **DBeaver**
2. Crear la base de datos `capstone_project`.
3. Crear tablas y cargar datos:  abrir el archivo `estructura.sql`, asegurarse de que la conexión activa esté apuntando a la base `capstone_project` y ejecutar primero los `CREATE TABLE` y luego el bloque de `INSERT INTO` (en el orden de las tablas: `sucursal`, `plan`, `entrenador`, `socio` y `pago`, para respetar las claves foráneas).
4. Abrir `analisis.sql` conectado a `capstone_project` y ejecutar las consultas de limpieza y análisis.

## Limpieza y tratamiento de nulos

El dataset presenta valores `NULL` en distintas columnas y tablas. En lugar de forzar una limpieza total o borrar registros incompletos, se aplicó un criterio selectivo orientado a las necesidades operativas y de análisis:

- Fechas de alta (`socio`):se filtran los registros con `fecha_alta IS NOT NULL` cuando se necesita analizar antigüedad con fechas confirmadas, evitando sesgos por altas sin registrar.
- Planes sin precio (`plan`):se identifican los planes con `precio IS NULL` para detectar ofertas aún no tarifadas antes de lanzar acciones comerciales.
- Simulación de promoción (`plan`): se calcula el descuento del 10 % utilizando `COALESCE` para evaluar en qué planes conviene aplicarlo.
- Datos de contacto y ubicación (`sucursal`):se utiliza `COALESCE` para resolver el envío de merchandising priorizando el teléfono, luego la dirección y marcando explícitamente las sedes sin información disponible.

  ## Análisis exploratorio de datos

Para responder a las necesidades comerciales y de gestión de la cadena, se desarrollaron tres consultas analíticas en `analisis.sql`:

- Top 5 socios por gasto total: identifica a los clientes con mayor facturación acumulada junto con su sede y plan vigente, considerando únicamente pagos con monto válido para orientar acciones de fidelización y retención.
- Ingresos trimestrales por sucursal: agrupa la recaudación de cada sede por trimestre calendario, filtrando pagos con fecha confirmada para comparar el desempeño entre sucursales a lo largo del tiempo.
  Cabe aclarar que el resultado expresa cada período con su fecha de inicio (`2026-01-01` corresponde al 1.º trimestre enero–marzo, y `2026-04-01` al 2.º trimestre abril–junio).
- Ranking de planes por cantidad de socios: ordena los planes según su volumen de inscriptos mediante una función de ventana, evaluando los planes con socios activos asignados para detectar las membresías más elegidas en toda la cadena.

## Hallazgos principales

A partir de las consultas de análisis realizadas sobre `capstone_project`, se destacan los siguientes puntos clave para el negocio:

- **Concentración de facturación en socios de mayor gasto (Consulta 1):** los 5 socios con mayor gasto acumulado aportan `[completar monto o %]` del total analizado, concentrados principalmente en las sedes `[completar sedes]` y planes `[completar planes]`. Esto permite priorizar acciones de fidelización y beneficios de retención sobre los clientes de mayor valor.
- **Evolución de ingresos trimestrales por sede (Consulta 2):** al agrupar los pagos por trimestre (`DATE_TRUNC('quarter', fecha_pago)`), se observa que los ingresos se concentran en `[completar trimestre/s]` y que `[completar sucursal/es líder/es]` lidera/n la recaudación, mientras que otras sedes muestran un aporte menor o más irregular. Esto ayuda a evaluar el rendimiento de cada sede y detectar oportunidades de impulso comercial.
- **Preferencia de planes de suscripción (Consulta 3):** al rankear los planes según la cantidad de socios inscriptos (`RANK()`), el plan `[completar plan N° 1]` ocupa el primer puesto con `[completar cantidad]` socios, seguido por `[completar siguientes planes]`. Esto muestra qué modalidades tienen mayor aceptación en la cadena y orienta dónde enfocar promociones o disponibilidad de cupos.
