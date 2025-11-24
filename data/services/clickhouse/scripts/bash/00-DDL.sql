CREATE DATABASE IF NOT EXISTS datamart_cif;
CREATE DATABASE IF NOT EXISTS datamart_mda;
CREATE DATABASE IF NOT EXISTS datamart_dv;

-- ############################################################
-- # datamart_cif                                             #
-- ############################################################

USE datamart_cif;

-- ##########################
-- # Dimensiones            #
-- ##########################

-- dim_fecha
CREATE TABLE dim_fecha (
    FechaSk Int32,
    FechaNk Int32,
    Fecha Date,
    Dia Int8,
    Mes Int8,
    Anio UInt16,
    Nombre_Dia String,
    Numero_Dia_Semana Int8,
    Nombre_Mes String,
    Num_Semana_Anio Int8,
    Periodo UInt32,
    Trimestre Int8,
    Feriado UInt8,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY FechaSk
PRIMARY KEY FechaSk;

-- dim_cliente
CREATE TABLE dim_cliente (
    ClienteSk Int32,
    ClienteNk Int32,
    Nombre_1 String,
    Nombre_2 String,
    Apellido_1 String,
    Apellido_2 String,
    Anio_Aprox_Nacimiento Int32,
    Grupo_Etario String,
    Mayor_Edad Int8,
    Municipio String,
    MunicipioIndec String,
    Provincia String,
    Localidad String,
    Partido String,
    Latitud Decimal(10,6),
    Longitud Decimal(10,6),
    Descartado UInt8,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY ClienteSk
PRIMARY KEY ClienteSk;

-- dim_sucursal
CREATE TABLE dim_sucursal (
    SucursalSk Int32,
    SucursalNk Int32,
    Sucursal_Completa String,
    Sucursal String,
    Numero_Sucursal Int32,
    Direccion_Completa String,
    Direccion String,
    Numero_Direccion Int32,
    Municipio String,
    MunicipioIndec String,
    Provincia String,
    Localidad String,
    Partido String,
    Latitud Decimal(10,6),
    Longitud Decimal(10,6),
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY SucursalSk
PRIMARY KEY SucursalSk;

-- dim_empleado
CREATE TABLE dim_empleado (
    EmpleadoSk Int32,
    EmpleadoNk Int32,
    Nombre_y_Apellido String,
    Apellido String,
    Nombre String,
    Sucursal String,
    Numero_Sucursal Int32,
    Sucursal_Completa String,
    Sector String,
    Cargo String,
    Salario Decimal(18,4),
    Sigue_Trabajando UInt8,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY EmpleadoSk
PRIMARY KEY EmpleadoSk;

-- dim_canal_venta
CREATE TABLE dim_canal_venta (
    CanalSk Int32,
    CanalNk Int32,
    Descripcion String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY CanalSk
PRIMARY KEY CanalSk;

-- dim_proveedor
CREATE TABLE dim_proveedor (
    ProveedorSk Int32,
    ProveedorNk Int32,
    Nombre String,
    Tipo_Sociedad String,
    Direccion String,
    Localidad String,
    Provincia String,
    Pais String,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY ProveedorSk
PRIMARY KEY ProveedorSk;

-- dim_tipo_gasto
CREATE TABLE dim_tipo_gasto (
    TipoGastoSk Int32,
    TipoGastoNk Int32,
    Descripcion String,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY TipoGastoSk
PRIMARY KEY TipoGastoSk;

-- dim_producto
CREATE TABLE dim_producto (
    ProductoSk Int32,
    ProductoNk Int32,
    Producto String,
    Componente String,
    Marca String,
    Modelo String,
    Color String,
    TipoProducto String,
    Precio Decimal(18,4),
    Producto_Descartado UInt8,
    Largo Int32,
    Ancho Int32,
    Alto Int32,
    Unidad_Dimension String,
    Caracteristica String,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_motherboard
CREATE TABLE dim_producto_motherboard (
    ProductoSk Int32,
    ProductoNk Int32,
    Socket String,
    Chipset String,
    TipoMemoriaRAM String,
    MemoriaMaxGB Int8,
    MemoriaVelocidadMAXMHz UInt16,
    Memoria_OC UInt8, 
    GraficoIntegrado String,
    TipoAlmacenamiento String,
    TipoCanalAudio String,
    Formato String,
    CantidadPuertosLAN Int8,
    SoportaBlueTooth Int8,
    CantidadPuertosAlmacenamiento Int8,
    CantidadUSB_2_0 Int8,
    CantidadUSB_3_0 Int8,
    CantidadUSB_3_1 Int8,
    CantidadHDMI Int8,
    CantidadVGA Int8,
    CantidadDisplayPort Int8,
    CantidadDVI Int8,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_socket Socket TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_chipset Chipset TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_protector
CREATE TABLE dim_producto_protector (
    ProductoSk Int32,
    ProductoNk Int32,
    Es_Para String,
    Tipo String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_dispositivo Es_Para TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_tipo Tipo TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_memoria
CREATE TABLE dim_producto_memoria (
    ProductoSk Int32,
    ProductoNk Int32,
    TipoMemoria String,
    Estandar String,
    Capacidad String,
    Velocidad Int32,
    Unidad_Velocidad String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_tipo TipoMemoria TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_estandar_capacidad (Estandar, Capacidad) TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_lector_optico
CREATE TABLE dim_producto_lector_optico (
    ProductoSk Int32,
    ProductoNk Int32,
    TipoLectora String,
    Es_Externo UInt8,
    Estandar String, 
    Velocidad_X Int32,
    Lee_CD UInt8, 
    Graba_CD UInt8, 
    Lee_DVD UInt8, 
    Graba_DVD UInt8, 
    Lee_BR UInt8, 
    Graba_BR UInt8, 
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_tipo TipoLectora TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_velocidad Velocidad_X TYPE minmax GRANULARITY 32 WHERE Velocidad_X > 16
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_gabinete
CREATE TABLE dim_producto_gabinete (
    ProductoSk Int32,
    ProductoNk Int32,
    Con_Fuente UInt8,
    Formato String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_formato Formato TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_fuente Con_Fuente TYPE set(2) GRANULARITY 1 WHERE Con_Fuente = 1
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_fuente_poder
CREATE TABLE dim_producto_fuente_poder (
    ProductoSk Int32,
    ProductoNk Int32,
    Potencia_Total Int16,
    Potencia_Combinada_W_3V Int16, 
    Potencia_Combinada_W_12V_POS Int16,
    Potencia_Combinada_W_5V Int16,
    Potencia_Combinada_W_12V_NEG Int16,
    Amperaje_3V  Float32,
    Amperaje_12V_POS  Float32,
    Amperaje_12V_NEG  Float32,
    Amperaje_5V  Float32,
    Es_Modular UInt8,
    Peso_KG  Float32,
    Cantidad_Conectores_MotherBoard Int8, 
    Cantidad_Conectores_CPU Int8, 
    Cantidad_Conectores_SATA Int8, 
    Cantidad_Conectores_Molex Int8, 
    Cantidad_Conectores_Floppy Int8, 
    Ventilador String,
    Tiene_Certificacion Int8, 
    Certificacion String,
    Formato String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1--,
--    INDEX idx_potencia Potencia_Total TYPE minmax GRANULARITY 32,
--    INDEX idx_certificacion Certificacion TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_transporte
CREATE TABLE dim_producto_transporte (
    ProductoSk Int32,
    ProductoNk Int32,
    TipoBolso String,
    Es_Para String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_tipo_dispositivo (TipoBolso, Es_Para) TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_capacidad Capacidad TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_disco_duro
CREATE TABLE dim_producto_disco_duro (
    ProductoSk Int32,
    ProductoNk Int32,
    TipoAlmacenamiento String,
    Capacidad Int32,
    Unidad_Capacidad String,
    Estandar String,
    Rotacion_Disco Int32,
    Velocidad_Escritura_MBs Int32,
    Velocidad_Lectura_MBs Int32,
    Formato_Pulgadas Decimal(3,1),
    Cache_MB Int32,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_tipo_almacenamiento TipoAlmacenamiento TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_capacidad_disco (Capacidad, Unidad_Capacidad) TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_parlante
CREATE TABLE dim_producto_parlante (
    ProductoSk Int32,
    ProductoNk Int32,
    Bluetooth UInt8,
    Jack UInt8,
    Resistencia_Agua UInt8,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_conectividad (Bluetooth, Jack) TYPE set(4) GRANULARITY 1
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_limpieza
CREATE TABLE dim_producto_limpieza (
    ProductoSk Int32,
    ProductoNk Int32,
    Cantidad Int32,
    Unidad_Medida String,
    Para_Componentes UInt8,
    Para_LCD UInt8,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_uso (Para_Componentes, Para_LCD) TYPE set(4) GRANULARITY 1
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_impresora
CREATE TABLE dim_producto_impresora (
    ProductoSk Int32,
    ProductoNk Int32,
    TipoImpresora String,
    Fecha_Lanzamiento Date,
    Es_Color UInt8,
    Es_multifuncion UInt8,
    Peso_KG Decimal(5,2),
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_tipo_impresora TipoImpresora TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_funcionalidad (Es_Color, Es_multifuncion) TYPE set(4) GRANULARITY 1
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;
-- ##########################
-- # Hechos                 #
-- ##########################

-- fact_venta
CREATE TABLE fact_venta (
    FechaSk_Venta Int32,
    FechaSk_Entrega Int32,
    Cant_Dias_Entrega Int32,
    CanalSk Int32,
    ClienteSk Int32,
    SucursalSk Int32,
    EmpleadoSk Int32,
    ProductoSk Int32,
    Precio Decimal(10,2),
    Cantidad Int32,
    Compra_Total Decimal(10,2),
    Outlier UInt8,
--    INDEX idx_fecha_venta FechaSk_Venta TYPE minmax GRANULARITY 32,
--    INDEX idx_producto ProductoSk TYPE bloom_filter(0.025) GRANULARITY 32,
--    INDEX idx_cliente ClienteSk TYPE bloom_filter(0.025) GRANULARITY 32,
--    INDEX idx_empleado EmpleadoSk TYPE bloom_filter(0.025) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY (FechaSk_Venta, FechaSk_Entrega, ClienteSk, SucursalSk, EmpleadoSk, ProductoSk)
PRIMARY KEY (FechaSk_Venta, FechaSk_Entrega, ClienteSk, SucursalSk, EmpleadoSk, ProductoSk);

-- fact_compra
CREATE TABLE fact_compra (
    FechaSk Int32,
    ProveedorSk Int32,
    ProductoSk Int32,
    Cantidad Int32,
    Precio Decimal(10,2),
    Compra_Total Decimal(10,2),
    Outlier UInt8,
--    INDEX idx_proveedor ProveedorSk TYPE bloom_filter(0.025) GRANULARITY 32,
--    INDEX idx_producto_compra (ProductoSk, FechaSk) TYPE minmax GRANULARITY 32,
--    INDEX idx_fecha_compra FechaSk TYPE minmax GRANULARITY 32,
--    INDEX idx_outlier Outlier TYPE set(100) GRANULARITY 1 WHERE Outlier = 1
) ENGINE = MergeTree()
ORDER BY (FechaSk, ProveedorSk, ProductoSk)
PRIMARY KEY (FechaSk, ProveedorSk, ProductoSk);

-- fact_gasto
CREATE TABLE fact_gasto (
    FechaSk Int32,
    SucursalSk Int32,
    TipoGastoSk Int32,
    Monto Decimal(10,2),
    Outlier UInt8,
--    INDEX idx_sucursal_tipo (SucursalSk, TipoGastoSk) TYPE minmax GRANULARITY 32,
--    INDEX idx_fecha_gasto FechaSk TYPE minmax GRANULARITY 32,
--    INDEX idx_tipo_gasto TipoGastoSk TYPE bloom_filter(0.025) GRANULARITY 32,
--    INDEX idx_monto Monto TYPE minmax GRANULARITY 64 WHERE Monto > 10000
) ENGINE = MergeTree()
ORDER BY (FechaSk, SucursalSk, TipoGastoSk)
PRIMARY KEY (FechaSk, SucursalSk, TipoGastoSk);

-- fact_rendimiento_empleado
CREATE TABLE fact_rendimiento_empleado (
    FechaSk_Venta Int32,
    EmpleadoSk Int32,
    SucursalSk Int32,
    ValorVenta Decimal(10,2),
    CantTransacciones Int32,
    AvgTransaccion Decimal(10,2),
--    INDEX idx_fecha_empleado (FechaSk_Venta, EmpleadoSk) TYPE minmax GRANULARITY 32,
--    INDEX idx_sucursal SucursalSk TYPE bloom_filter(0.025) GRANULARITY 32,
--    INDEX idx_fecha_venta_monto FechaSk_Venta TYPE minmax GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY (FechaSk_Venta, EmpleadoSk, SucursalSk)
PRIMARY KEY (FechaSk_Venta, EmpleadoSk, SucursalSk);

-- ##########################
-- # Usuarios               #
-- ##########################
CREATE USER IF NOT EXISTS nifi IDENTIFIED WITH sha256_password BY 'Clickhouse_p4ssw0rd_n1f1';

-- Privilegio de conexión
GRANT SHOW DATABASES, CREATE TEMPORARY TABLE ON *.* TO nifi;

-- Privilegios de consulta e inserción
GRANT SELECT, INSERT ON datamart_cif.* TO nifi;

-- Usuario visualización
CREATE USER IF NOT EXISTS visualizacion 
IDENTIFIED WITH sha256_password BY 'visualizacion_p4ssw0rd!'
SETTINGS readonly = 1;

GRANT SHOW DATABASES ON *.* TO visualizacion;
GRANT SELECT ON datamart_cif.* TO visualizacion;

-- ##############################
-- # Funciones                  #
-- ##############################

CREATE FUNCTION IF NOT EXISTS fn_generar_clave_hash AS (clave_negocio, nombre_tabla) -> 
    lower(hex(SHA256(concat(upper(nombre_tabla), '|', trimBoth(clave_negocio)))));

-- ############################################################
-- # datamart_mda                                             #
-- ############################################################

USE datamart_mda;

-- ##########################
-- # Dimensiones            #
-- ##########################

CREATE TABLE dim_fecha_region (
    FechaSk UInt32 PRIMARY KEY,
    FechaNk UInt32,
    Anio UInt16,
    Periodo String,
    Trimestre Int8,
    Feriado UInt8
) ENGINE = MergeTree()
ORDER BY (FechaSk);

CREATE TABLE dim_tipo_gasto (
    TipoGastoSk UInt32 PRIMARY KEY,
    TipoGastoNk UInt32,
    Descripcion String,
    TipoGasto String,
    AreaResponsable String,
    HashVal String
) ENGINE = MergeTree()
ORDER BY (TipoGastoSk);

CREATE TABLE dim_fecha_compras (
    FechaSk UInt32 PRIMARY KEY,
    FechaNk UInt32,
    Semestre Int8,
    Trimestre Int8,
    Anio UInt16,
    Mes Int8,
    Nombre_Mes String
) ENGINE = MergeTree()
ORDER BY (FechaSk);

CREATE TABLE dim_fecha_gasto (
    FechaSk UInt32 PRIMARY KEY,
    FechaNk UInt32,
    Dia UInt8,
    Nombre_Dia String,
    Mes UInt8,
    Nombre_Mes String,
    Anio UInt16,
    Bimestre Int8
) ENGINE = MergeTree()
ORDER BY (FechaSk);

CREATE TABLE dim_sucursal_region (
    SucursalSk UInt32,
    SucursalNk UInt32,
    Sucursal String,
    Tipo_Sucursal String,
    Region String,
    Provincia String,
    Partido String,
    Municipio String,
    MunicipioIndec String,
    Localidad String,
    Latitud Decimal(10,6),
    Longitud Decimal(10,6),
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY (SucursalSk, SucursalNk)
PRIMARY KEY (SucursalSk);

CREATE TABLE dim_producto_categoria (
    ProductoSk UInt32,
    ProductoNk UInt32,
    Producto String,
    Orientacion String,
    Categoria String,
    SubCategoria String,
    Componente String,
    Marca String,
    Modelo String,
    Color String,
    Precio Decimal(18,2),
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY (ProductoSk, ProductoNk)
PRIMARY KEY (ProductoSk);

CREATE TABLE dim_proveedor_provincia (
    ProveedorSk UInt32,
    ProveedorNk UInt32,
    Nombre String,
    Tipo_Sociedad String,
    Provincia String,
    Distancia_Km Int32,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY (ProveedorSk, ProveedorNk)
PRIMARY KEY (ProveedorSk);

CREATE TABLE dim_producto_compras (
    ProductoSk UInt32,
    ProductoNk UInt32,
    Producto String,
    Categoria_Compra String,
    Marca String,
    Dias_Pasado_Hasta_Recibir Int32,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY (ProductoSk, ProductoNk)
PRIMARY KEY (ProductoSk);

CREATE TABLE dim_sucursal_gasto (
    SucursalSk UInt32,
    SucursalNk UInt32,
    MunicipioIndec String,
    CodigoPostal UInt16,
    CategoriaCosto String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY (SucursalSk, SucursalNk)
PRIMARY KEY (SucursalSk);


-- ##############################
-- # Tablas de Hechos           #
-- ##############################

CREATE TABLE fact_venta_region (
    FechaSk UInt32,
    SucursalSk UInt32,
    ProductoSk UInt32,
    Cantidad Int32,
    Compra_Total Decimal(18,2),
    Outlier UInt8
) ENGINE = MergeTree()
ORDER BY (FechaSk, SucursalSk, ProductoSk);

CREATE TABLE fact_compra_provincia (
    FechaSk UInt32,
    ProveedorSk UInt32,
    ProductoSk UInt32,
    Cantidad Int32,
    Precio Decimal(18,2),
    Compra_Total Decimal(18,2),
    Outlier UInt8
) ENGINE = MergeTree()
ORDER BY (FechaSk, ProveedorSk, ProductoSk);

CREATE TABLE fact_gasto_localidad (
    FechaSk UInt32,
    SucursalSk UInt32,
    TipoGastoSk UInt32,
    Monto Decimal(18,2),
    VariacionMensual Decimal(18,2),
    Outlier UInt8
) ENGINE = MergeTree()
ORDER BY (FechaSk, SucursalSk, TipoGastoSk);


-- ##############################
-- # Usuarios                   #
-- ##############################
CREATE USER IF NOT EXISTS nifi IDENTIFIED WITH sha256_password BY 'Clickhouse_p4ssw0rd_n1f1';

-- Privilegio de conexión
GRANT SHOW DATABASES, CREATE TEMPORARY TABLE ON *.* TO nifi;

-- Privilegios de consulta e inserción
GRANT SELECT, INSERT ON datamart_mda.* TO nifi;

-- Usuario visualización
CREATE USER IF NOT EXISTS visualizacion 
IDENTIFIED WITH sha256_password BY 'visualizacion_p4ssw0rd!'
SETTINGS readonly = 1;

GRANT SHOW DATABASES ON *.* TO visualizacion;
GRANT SELECT ON datamart_mda.* TO visualizacion;

-- ##############################
-- # Funciones                  #
-- ##############################

CREATE FUNCTION IF NOT EXISTS fn_generar_clave_hash AS (clave_negocio, nombre_tabla) -> 
    lower(hex(SHA256(concat(upper(nombre_tabla), '|', trimBoth(clave_negocio)))));


-- ############################################################
-- # datamart_dv                                             #
-- ############################################################

USE datamart_dv;

-- ##########################
-- # Dimensiones            #
-- ##########################

-- dim_fecha
CREATE TABLE dim_fecha (
    FechaSk Int32,
    FechaNk Int32,
    Fecha Date,
    Dia Int8,
    Mes Int8,
    Anio UInt16,
    Nombre_Dia String,
    Numero_Dia_Semana Int8,
    Nombre_Mes String,
    Num_Semana_Anio Int8,
    Periodo UInt32,
    Trimestre Int8,
    Feriado UInt8,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY FechaSk
PRIMARY KEY FechaSk;

-- dim_cliente
CREATE TABLE dim_cliente (
    ClienteSk Int32,
    ClienteNk Int32,
    Nombre_1 String,
    Nombre_2 String,
    Apellido_1 String,
    Apellido_2 String,
    Anio_Aprox_Nacimiento Int32,
    Grupo_Etario String,
    Mayor_Edad Int8,
    Municipio String,
    MunicipioIndec String,
    Provincia String,
    Localidad String,
    Partido String,
    Latitud Decimal(10,6),
    Longitud Decimal(10,6),
    Descartado UInt8,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY ClienteSk
PRIMARY KEY ClienteSk;

-- dim_sucursal
CREATE TABLE dim_sucursal (
    SucursalSk Int32,
    SucursalNk Int32,
    Sucursal_Completa String,
    Sucursal String,
    Numero_Sucursal Int32,
    Direccion_Completa String,
    Direccion String,
    Numero_Direccion Int32,
    Municipio String,
    MunicipioIndec String,
    Provincia String,
    Localidad String,
    Partido String,
    Latitud Decimal(10,6),
    Longitud Decimal(10,6),
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY SucursalSk
PRIMARY KEY SucursalSk;

-- dim_empleado
CREATE TABLE dim_empleado (
    EmpleadoSk Int32,
    EmpleadoNk Int32,
    Nombre_y_Apellido String,
    Apellido String,
    Nombre String,
    Sucursal String,
    Numero_Sucursal Int32,
    Sucursal_Completa String,
    Sector String,
    Cargo String,
    Salario Decimal(18,4),
    Sigue_Trabajando UInt8,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY EmpleadoSk
PRIMARY KEY EmpleadoSk;

-- dim_canal_venta
CREATE TABLE dim_canal_venta (
    CanalSk Int32,
    CanalNk Int32,
    Descripcion String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY CanalSk
PRIMARY KEY CanalSk;

-- dim_proveedor
CREATE TABLE dim_proveedor (
    ProveedorSk Int32,
    ProveedorNk Int32,
    Nombre String,
    Tipo_Sociedad String,
    Direccion String,
    Localidad String,
    Provincia String,
    Pais String,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY ProveedorSk
PRIMARY KEY ProveedorSk;

-- dim_tipo_gasto
CREATE TABLE dim_tipo_gasto (
    TipoGastoSk Int32,
    TipoGastoNk Int32,
    Descripcion String,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY TipoGastoSk
PRIMARY KEY TipoGastoSk;

-- dim_producto
CREATE TABLE dim_producto (
    ProductoSk Int32,
    ProductoNk Int32,
    Producto String,
    Componente String,
    Marca String,
    Modelo String,
    Color String,
    TipoProducto String,
    Precio Decimal(18,4),
    Producto_Descartado UInt8,
    Largo Int32,
    Ancho Int32,
    Alto Int32,
    Unidad_Dimension String,
    Caracteristica String,
    HashVal String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_motherboard
CREATE TABLE dim_producto_motherboard (
    ProductoSk Int32,
    ProductoNk Int32,
    Socket String,
    Chipset String,
    TipoMemoriaRAM String,
    MemoriaMaxGB Int8,
    MemoriaVelocidadMAXMHz UInt16,
    Memoria_OC UInt8, 
    GraficoIntegrado String,
    TipoAlmacenamiento String,
    TipoCanalAudio String,
    Formato String,
    CantidadPuertosLAN Int8,
    SoportaBlueTooth Int8,
    CantidadPuertosAlmacenamiento Int8,
    CantidadUSB_2_0 Int8,
    CantidadUSB_3_0 Int8,
    CantidadUSB_3_1 Int8,
    CantidadHDMI Int8,
    CantidadVGA Int8,
    CantidadDisplayPort Int8,
    CantidadDVI Int8,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_socket Socket TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_chipset Chipset TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_protector
CREATE TABLE dim_producto_protector (
    ProductoSk Int32,
    ProductoNk Int32,
    Es_Para String,
    Tipo String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_dispositivo Es_Para TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_tipo Tipo TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_memoria
CREATE TABLE dim_producto_memoria (
    ProductoSk Int32,
    ProductoNk Int32,
    TipoMemoria String,
    Estandar String,
    Capacidad String,
    Velocidad Int32,
    Unidad_Velocidad String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_tipo TipoMemoria TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_estandar_capacidad (Estandar, Capacidad) TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_lector_optico
CREATE TABLE dim_producto_lector_optico (
    ProductoSk Int32,
    ProductoNk Int32,
    TipoLectora String,
    Es_Externo UInt8,
    Estandar String, 
    Velocidad_X Int32,
    Lee_CD UInt8, 
    Graba_CD UInt8, 
    Lee_DVD UInt8, 
    Graba_DVD UInt8, 
    Lee_BR UInt8, 
    Graba_BR UInt8, 
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_tipo TipoLectora TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_velocidad Velocidad_X TYPE minmax GRANULARITY 32 WHERE Velocidad_X > 16
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_gabinete
CREATE TABLE dim_producto_gabinete (
    ProductoSk Int32,
    ProductoNk Int32,
    Con_Fuente UInt8,
    Formato String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_formato Formato TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_fuente Con_Fuente TYPE set(2) GRANULARITY 1 WHERE Con_Fuente = 1
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_fuente_poder
CREATE TABLE dim_producto_fuente_poder (
    ProductoSk Int32,
    ProductoNk Int32,
    Potencia_Total Int16,
    Potencia_Combinada_W_3V Int16, 
    Potencia_Combinada_W_12V_POS Int16,
    Potencia_Combinada_W_5V Int16,
    Potencia_Combinada_W_12V_NEG Int16,
    Amperaje_3V  Float32,
    Amperaje_12V_POS  Float32,
    Amperaje_12V_NEG  Float32,
    Amperaje_5V  Float32,
    Es_Modular UInt8,
    Peso_KG  Float32,
    Cantidad_Conectores_MotherBoard Int8, 
    Cantidad_Conectores_CPU Int8, 
    Cantidad_Conectores_SATA Int8, 
    Cantidad_Conectores_Molex Int8, 
    Cantidad_Conectores_Floppy Int8, 
    Ventilador String,
    Tiene_Certificacion Int8, 
    Certificacion String,
    Formato String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1--,
--    INDEX idx_potencia Potencia_Total TYPE minmax GRANULARITY 32,
--    INDEX idx_certificacion Certificacion TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_transporte
CREATE TABLE dim_producto_transporte (
    ProductoSk Int32,
    ProductoNk Int32,
    TipoBolso String,
    Es_Para String,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_tipo_dispositivo (TipoBolso, Es_Para) TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_capacidad Capacidad TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_disco_duro
CREATE TABLE dim_producto_disco_duro (
    ProductoSk Int32,
    ProductoNk Int32,
    TipoAlmacenamiento String,
    Capacidad Int32,
    Unidad_Capacidad String,
    Estandar String,
    Rotacion_Disco Int32,
    Velocidad_Escritura_MBs Int32,
    Velocidad_Lectura_MBs Int32,
    Formato_Pulgadas Decimal(3,1),
    Cache_MB Int32,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_tipo_almacenamiento TipoAlmacenamiento TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_capacidad_disco (Capacidad, Unidad_Capacidad) TYPE bloom_filter(0.01) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_parlante
CREATE TABLE dim_producto_parlante (
    ProductoSk Int32,
    ProductoNk Int32,
    Bluetooth UInt8,
    Jack UInt8,
    Resistencia_Agua UInt8,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_conectividad (Bluetooth, Jack) TYPE set(4) GRANULARITY 1
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_limpieza
CREATE TABLE dim_producto_limpieza (
    ProductoSk Int32,
    ProductoNk Int32,
    Cantidad Int32,
    Unidad_Medida String,
    Para_Componentes UInt8,
    Para_LCD UInt8,
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_uso (Para_Componentes, Para_LCD) TYPE set(4) GRANULARITY 1
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- dim_producto_impresora
CREATE TABLE dim_producto_impresora (
    ProductoSk Int32,
    ProductoNk Int32,
    TipoImpresora String,
    Fecha_Lanzamiento Date,
    Es_Color UInt8,
    Es_multifuncion UInt8,
    Peso_KG Decimal(5,2),
    FechaCreacion DateTime DEFAULT NOW(),
    FechaModificacion Nullable(DateTime),
    Vigente UInt8 DEFAULT 1,
--    INDEX idx_tipo_impresora TipoImpresora TYPE bloom_filter(0.01) GRANULARITY 32,
--    INDEX idx_funcionalidad (Es_Color, Es_multifuncion) TYPE set(4) GRANULARITY 1
) ENGINE = MergeTree()
ORDER BY ProductoSk
PRIMARY KEY ProductoSk;

-- ##########################
-- # Hechos                 #
-- ##########################

-- fact_venta
CREATE TABLE fact_venta (
    FechaSk_Venta Int32,
    FechaSk_Entrega Int32,
    Cant_Dias_Entrega Int32,
    CanalSk Int32,
    ClienteSk Int32,
    SucursalSk Int32,
    EmpleadoSk Int32,
    ProductoSk Int32,
    Precio Decimal(10,2),
    Cantidad Int32,
    Compra_Total Decimal(10,2),
    Outlier UInt8,
--    INDEX idx_fecha_venta FechaSk_Venta TYPE minmax GRANULARITY 32,
--    INDEX idx_producto ProductoSk TYPE bloom_filter(0.025) GRANULARITY 32,
--    INDEX idx_cliente ClienteSk TYPE bloom_filter(0.025) GRANULARITY 32,
--    INDEX idx_empleado EmpleadoSk TYPE bloom_filter(0.025) GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY (FechaSk_Venta, FechaSk_Entrega, ClienteSk, SucursalSk, EmpleadoSk, ProductoSk)
PRIMARY KEY (FechaSk_Venta, FechaSk_Entrega, ClienteSk, SucursalSk, EmpleadoSk, ProductoSk);

-- fact_compra
CREATE TABLE fact_compra (
    FechaSk Int32,
    ProveedorSk Int32,
    ProductoSk Int32,
    Cantidad Int32,
    Precio Decimal(10,2),
    Compra_Total Decimal(10,2),
    Outlier UInt8,
--    INDEX idx_proveedor ProveedorSk TYPE bloom_filter(0.025) GRANULARITY 32,
--    INDEX idx_producto_compra (ProductoSk, FechaSk) TYPE minmax GRANULARITY 32,
--    INDEX idx_fecha_compra FechaSk TYPE minmax GRANULARITY 32,
--    INDEX idx_outlier Outlier TYPE set(100) GRANULARITY 1 WHERE Outlier = 1
) ENGINE = MergeTree()
ORDER BY (FechaSk, ProveedorSk, ProductoSk)
PRIMARY KEY (FechaSk, ProveedorSk, ProductoSk);

-- fact_gasto
CREATE TABLE fact_gasto (
    FechaSk Int32,
    SucursalSk Int32,
    TipoGastoSk Int32,
    Monto Decimal(10,2),
    Outlier UInt8,
--    INDEX idx_sucursal_tipo (SucursalSk, TipoGastoSk) TYPE minmax GRANULARITY 32,
--    INDEX idx_fecha_gasto FechaSk TYPE minmax GRANULARITY 32,
--    INDEX idx_tipo_gasto TipoGastoSk TYPE bloom_filter(0.025) GRANULARITY 32,
--    INDEX idx_monto Monto TYPE minmax GRANULARITY 64 WHERE Monto > 10000
) ENGINE = MergeTree()
ORDER BY (FechaSk, SucursalSk, TipoGastoSk)
PRIMARY KEY (FechaSk, SucursalSk, TipoGastoSk);

-- fact_rendimiento_empleado
CREATE TABLE fact_rendimiento_empleado (
    FechaSk_Venta Int32,
    EmpleadoSk Int32,
    SucursalSk Int32,
    ValorVenta Decimal(10,2),
    CantTransacciones Int32,
    AvgTransaccion Decimal(10,2),
--    INDEX idx_fecha_empleado (FechaSk_Venta, EmpleadoSk) TYPE minmax GRANULARITY 32,
--    INDEX idx_sucursal SucursalSk TYPE bloom_filter(0.025) GRANULARITY 32,
--    INDEX idx_fecha_venta_monto FechaSk_Venta TYPE minmax GRANULARITY 32
) ENGINE = MergeTree()
ORDER BY (FechaSk_Venta, EmpleadoSk, SucursalSk)
PRIMARY KEY (FechaSk_Venta, EmpleadoSk, SucursalSk);

-- ##############################
-- # Usuarios                   #
-- ##############################

CREATE USER IF NOT EXISTS nifi IDENTIFIED WITH sha256_password BY 'Clickhouse_p4ssw0rd_n1f1';

-- Privilegio de conexión
GRANT SHOW DATABASES, CREATE TEMPORARY TABLE ON *.* TO nifi;

-- Privilegios de consulta e inserción
GRANT SELECT, INSERT ON datamart_mda.* TO nifi;

-- Usuario visualización
CREATE USER IF NOT EXISTS visualizacion 
IDENTIFIED WITH sha256_password BY 'visualizacion_p4ssw0rd!'
SETTINGS readonly = 1;

GRANT SHOW DATABASES ON *.* TO visualizacion;
GRANT SELECT ON datamart_mda.* TO visualizacion;

-- ##############################
-- # Funciones                  #
-- ##############################

CREATE FUNCTION IF NOT EXISTS fn_generar_clave_hash AS (clave_negocio, nombre_tabla) -> 
    lower(hex(SHA256(concat(upper(nombre_tabla), '|', trimBoth(clave_negocio)))));
