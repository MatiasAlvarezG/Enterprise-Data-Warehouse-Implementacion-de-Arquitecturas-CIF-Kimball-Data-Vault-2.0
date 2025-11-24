-- #########################################################
-- # Data Vault                                            #
-- #########################################################

-- #############################################
-- # Capa RAW                                  # 
-- #############################################

-- ################################
-- # Hubs                         #
-- ################################
CREATE TABLE IF NOT EXISTS hub_raw_data_empleado(
    EmpleadoHk VARCHAR(64),
    ID_empleado INT NOT NULL, -- A diferencia de la capa de negocio los HUB no usarán una restricción UNIQUE
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS hub_raw_data_ventas(
    VentaHk VARCHAR(64),
    IdVenta INT NOT NULL,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS hub_raw_data_gasto(
    GastoHk VARCHAR(64),
    IdGasto INT NOT NULL,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS hub_raw_data_sucursales(
    SucursalHk VARCHAR(64),
    ID INT NOT NULL,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS hub_raw_data_canalventas(
    CanalVentaHk VARCHAR(64),
    CODIGO INT NOT NULL,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS hub_raw_data_tipo_producto(
    TipoProductoHk VARCHAR(64),
    IdTipoProducto INT NOT NULL,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS hub_raw_data_clientes(
    ClienteHk VARCHAR(64),
    ID INT NOT NULL,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS hub_raw_data_tipogasto(
    TipoGastoHk VARCHAR(64),
    IdTipoGasto INT NOT NULL,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS hub_raw_data_producto(
    ProductoHk VARCHAR(64),
    IdProducto INT NOT NULL,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS hub_raw_data_compra(
    CompraHk VARCHAR(64),
    IdCompra INT NOT NULL,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS hub_raw_data_proveedores(
    ProveedorHk VARCHAR(64),
    IDProveedor INT NOT NULL,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_raw_data_fecha(
    FechaHk VARCHAR(64) PRIMARY KEY,
    IdFecha INT NOT NULL,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

-- ################################
-- # Links                        #
-- ################################
CREATE TABLE IF NOT EXISTS link_raw_data_venta_empleado(
    VentaHk VARCHAR(64),
    EmpleadoHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_venta_producto(
    VentaHk VARCHAR(64),
    ProductoHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_venta_fecha(
    VentaHk VARCHAR(64),
    FechaHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_venta_entrega(
    VentaHk VARCHAR(64),
    FechaHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_venta_canal(
    VentaHk VARCHAR(64),
    CanalVentaHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_venta_cliente(
    VentaHk VARCHAR(64),
    ClienteHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_compra_producto(
    CompraHk VARCHAR(64),
    ProductoHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_compra_proveedor(
    CompraHk VARCHAR(64),
    ProveedorHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_compra_fecha(
    CompraHk VARCHAR(64),
    FechaHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_gasto_tipogasto(
    GastoHk VARCHAR(64),
    TipoGastoHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_gasto_sucursal(
    GastoHk VARCHAR(64),
    SucursalHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_gasto_fecha(
    GastoHk VARCHAR(64),
    FechaHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS link_raw_data_tipoproducto(
    ProductoHk VARCHAR(64),
    TipoProductoHk VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

-- ################################
-- # Satellites                   #
-- ################################

CREATE TABLE IF NOT EXISTS sat_raw_data_gasto_detalle(
    GastoHk VARCHAR(64),
    Monto VARCHAR(255),
    HashDiff VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS sat_raw_data_tipo_producto_detalle(
    TipoProductoHk VARCHAR(64),
    TipoProducto VARCHAR(255),
    HashDiff VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS sat_raw_data_producto_detalle(
    ProductoHk VARCHAR(64),
    Producto VARCHAR(255),
    Precio VARCHAR(255),
    HashDiff VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS sat_raw_data_empleado_detalle(
    EmpleadoHk VARCHAR(64),
    Apellido VARCHAR(255),
    Nombre VARCHAR(255),
    Sucursal VARCHAR(255),
    Sector VARCHAR(255),
    Cargo VARCHAR(255),
    Salario VARCHAR(255),
    HashDiff VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS sat_raw_data_sucursal_detalle(
    SucursalHk VARCHAR(64),
    Sucursal VARCHAR(255),
    Direccion VARCHAR(255),
    Localidad VARCHAR(255),
    Provincia VARCHAR(255),
    Latitud VARCHAR(255),
    Longitud VARCHAR(255),
    HashDiff VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS sat_raw_data_cliente_detalle(
    ClienteHk VARCHAR(64),
    Provincia VARCHAR(255),
    Nombre_y_Apellido VARCHAR(255),
    Domicilio VARCHAR(255),
    Edad VARCHAR(255),
    Localidad VARCHAR(255),
    X VARCHAR(255),
    Y VARCHAR(255),
    HashDiff VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS sat_raw_data_canal_venta_detalle(
    CanalVentaHk VARCHAR(64),
    DESCRIPCION VARCHAR(255),
    HashDiff VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS sat_raw_data_tipo_gasto_detalle(
    TipoGastoHk VARCHAR(64),
    Descripcion VARCHAR(255),
    Monto_Aproximado VARCHAR(255),
    HashDiff VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS sat_raw_data_proveedor_detalle(
    ProveedorHk VARCHAR(64),
    Nombre VARCHAR(255),
    Address VARCHAR(255),
    City VARCHAR(255),
    State VARCHAR(255),
    Country VARCHAR(255),
    departamen VARCHAR(255),
    HashDiff VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS sat_raw_data_compra_detalle(
    CompraHk VARCHAR(64),
    Cantidad VARCHAR(255),
    Precio VARCHAR(255),
    HashDiff VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);


CREATE TABLE IF NOT EXISTS sat_raw_data_sat_venta_detalle(
    VentaHk VARCHAR(64),
    Precio VARCHAR(255),
    Cantidad VARCHAR(255),
    HashDiff VARCHAR(64),
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS sat_raw_data_fecha_detalle (
    FechaHk VARCHAR(64) NOT NULL,
    Fecha VARCHAR NOT NULL,
    Dia SMALLINT NOT NULL,
    Mes SMALLINT NOT NULL,
    Anio SMALLINT NOT NULL,
    Nombre_Dia VARCHAR NOT NULL,
    Numero_Dia_Semana SMALLINT NOT NULL,
    Nombre_Mes VARCHAR NOT NULL,
    Num_Semana_Anio SMALLINT NOT NULL,
    Periodo INT NOT NULL,
    Trimestre SMALLINT NOT NULL,
    Feriado BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE
);

-- #############################################
-- # Capa de Negocio                           # 
-- #############################################

-- ################################
-- # Hubs                         #
-- ################################
CREATE TABLE IF NOT EXISTS hub_cliente(
    ClienteHk VARCHAR(64) PRIMARY KEY,
    IdCliente INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_producto(
    ProductoHk VARCHAR(64) PRIMARY KEY,
    IdProducto INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_sucursal(
    SucursalHk VARCHAR(64) PRIMARY KEY,
    IdSucursal INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_empleado(
    EmpleadoHk VARCHAR(64) PRIMARY KEY,
    IdEmpleado INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_proveedor(
    ProveedorHk VARCHAR(64) PRIMARY KEY,
    IdProveedor INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_venta(
    VentaHk VARCHAR(64) PRIMARY KEY,
    IdVenta INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_compra(
    CompraHk VARCHAR(64) PRIMARY KEY,
    IdCompra INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_gasto(
    GastoHk VARCHAR(64) PRIMARY KEY,
    IdGasto INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_fecha(
    FechaHk VARCHAR(64) PRIMARY KEY,
    IdFecha INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_tipo_canal_venta(
    CanalHk VARCHAR(64) PRIMARY KEY,
    IdCanal INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_tipo_gasto(
    TipoGastoHk VARCHAR(64) PRIMARY KEY,
    IdTipoGasto INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_tipo_sector_empleado(
    SectorHk VARCHAR(64) PRIMARY KEY,
    IdSector INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

CREATE TABLE IF NOT EXISTS hub_tipo_cargo_empleado(
    CargoHk VARCHAR(64) PRIMARY KEY,
    IdCargo INT NOT NULL UNIQUE,
    Fecha_Carga TIMESTAMP NOT NULL DEFAULT CURRENT_DATE,
    Sistema_Fuente VARCHAR(50) NOT NULL DEFAULT 'MySQL'
);

-- ################################
-- # Links                        #
-- ################################

CREATE TABLE IF NOT EXISTS link_venta_empleado (
    VentaHk VARCHAR(64) NOT NULL,
    EmpleadoHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_venta_empleado PRIMARY KEY (VentaHk, EmpleadoHk)
);

CREATE TABLE IF NOT EXISTS link_venta_producto (
    VentaHk VARCHAR(64) NOT NULL,
    ProductoHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_venta_producto PRIMARY KEY (VentaHk, ProductoHk)
);

CREATE TABLE IF NOT EXISTS link_venta_fecha (
    VentaHk VARCHAR(64) NOT NULL,
    FechaHk VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_venta_fecha PRIMARY KEY (VentaHk, FechaHk)
);

CREATE TABLE IF NOT EXISTS link_compra_producto (
    CompraHk VARCHAR(64) NOT NULL,
    ProductoHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_compra_producto PRIMARY KEY (CompraHk, ProductoHk)
);

CREATE TABLE IF NOT EXISTS link_gasto_tipogasto (
    GastoHk VARCHAR(64) NOT NULL,
    TipoGastoHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_gasto_tipogasto PRIMARY KEY (GastoHk, TipoGastoHk)
);

CREATE TABLE IF NOT EXISTS link_venta_entrega (
    VentaHk VARCHAR(64) NOT NULL,
    FechaHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_venta_entrega PRIMARY KEY (VentaHk, FechaHk)
);

CREATE TABLE IF NOT EXISTS link_gasto_sucursal (
    GastoHk VARCHAR(64) NOT NULL,
    SucursalHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_gasto_sucursal PRIMARY KEY (GastoHk, SucursalHk)
);

CREATE TABLE IF NOT EXISTS link_venta_canal (
    VentaHk VARCHAR(64) NOT NULL,
    CanalHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_venta_canal PRIMARY KEY (VentaHk, CanalHk)
);

CREATE TABLE IF NOT EXISTS link_venta_cliente (
    VentaHk VARCHAR(64) NOT NULL,
    ClienteHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_venta_cliente PRIMARY KEY (VentaHk, ClienteHk)
);

CREATE TABLE IF NOT EXISTS link_compra_proveedor (
    CompraHk VARCHAR(64) NOT NULL,
    ProveedorHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_compra_proveedor PRIMARY KEY (CompraHk, ProveedorHk)
);

CREATE TABLE IF NOT EXISTS link_empleado_trabajo (
    EmpleadoSectorCargoHk VARCHAR NOT NULL,
    EmpleadoHk VARCHAR(64) NOT NULL,
    SectorHk VARCHAR(64) NOT NULL,
    CargoHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_empleado_trabajo PRIMARY KEY (EmpleadoSectorCargoHk)
);

CREATE TABLE IF NOT EXISTS link_compra_fecha (
    CompraHk VARCHAR(64) NOT NULL,
    FechaHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_compra_fecha PRIMARY KEY (CompraHk, FechaHk)
);

CREATE TABLE IF NOT EXISTS link_gasto_fecha (
    GastoHk VARCHAR(64) NOT NULL,
    FechaHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_gasto_fecha PRIMARY KEY (GastoHk, FechaHk)
);

CREATE TABLE IF NOT EXISTS link_empleado_sucursal (
    LinkEmpSucHk VARCHAR NOT NULL,
    EmpleadoHk VARCHAR(64) NOT NULL,
    SucursalHk VARCHAR(64) NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_link_empleado_sucursal PRIMARY KEY (LinkEmpSucHk)
);

-- ################################
-- # Satellites                   #
-- ################################

CREATE TABLE IF NOT EXISTS sat_proveedor_direccion_detalle (
    ProveedorHk VARCHAR(64) NOT NULL,
    Direccion VARCHAR NOT NULL,
    Localidad VARCHAR NOT NULL,
    Provincia VARCHAR NOT NULL,
    Pais VARCHAR NOT NULL,
    Partido VARCHAR NOT NULL,
    Municipio VARCHAR NOT NULL,
    MunicipioIndec VARCHAR NOT NULL,
    Latitud VARCHAR NOT NULL,
    Longitud VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_proveedor_direccion_detalle PRIMARY KEY (ProveedorHk, Fecha_Carga)
);

CREATE INDEX idx_sat_proveedor_direccion_fecha_carga ON sat_proveedor_direccion_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_gasto_detalle (
    GastoHk VARCHAR(64) NOT NULL,
    Monto DECIMAL NOT NULL,
    Outlier BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_gasto_detalle PRIMARY KEY (GastoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_gasto_detalle_fecha_carga ON sat_gasto_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle_fuente_poder (
    ProductoHk VARCHAR(64) NOT NULL,
    Potencia_Total SMALLINT NOT NULL,
    Potencia_Combinada_W_3V SMALLINT NOT NULL,
    Potencia_Combinada_W_12V_POS SMALLINT NOT NULL,
    Potencia_Combinada_W_5V SMALLINT NOT NULL,
    Potencia_Combinada_W_12V_NEG SMALLINT NOT NULL,
    Amperaje_3V SMALLINT NOT NULL,
    Amperaje_12V_POS SMALLINT NOT NULL,
    Amperaje_12V_NEG REAL NOT NULL,
    Amperaje_5V SMALLINT NOT NULL,
    Es_Modular BIT NOT NULL,
    Peso_KG REAL NOT NULL,
    Cantidad_Conectores_MotherBoard SMALLINT NOT NULL,
    Cantidad_Conectores_CPU SMALLINT NOT NULL,
    Cantidad_Conectores_SATA SMALLINT NOT NULL,
    Cantidad_Conectores_Molex SMALLINT NOT NULL,
    Cantidad_Conectores_Floppy SMALLINT NOT NULL,
    Ventilador VARCHAR NOT NULL,
    Tiene_Certificacion BIT NOT NULL,
    Certificacion VARCHAR NOT NULL,
    Formato VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle_fuente_poder PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_fuente_poder_fecha_carga ON sat_producto_detalle_fuente_poder (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle_motherboard (
    ProductoHk VARCHAR(64) NOT NULL,
    Socket VARCHAR NOT NULL,
    Chipset VARCHAR NOT NULL,
    TipoMemoriaRAM VARCHAR NOT NULL,
    MemoriaMaxGB SMALLINT NOT NULL,
    MemoriaVelocidadMAXMHz SMALLINT NOT NULL,
    Memoria_OC BIT NOT NULL,
    GraficoIntegrado VARCHAR NOT NULL,
    TipoAlmacenamiento VARCHAR NOT NULL,
    TipoCanalAudio VARCHAR NOT NULL,
    Formato VARCHAR NOT NULL,
    CantidadPuertosLAN SMALLINT NOT NULL,
    SoportaBlueTooth BIT NOT NULL,
    CantidadPuertosAlmacenamiento SMALLINT NOT NULL,
    CantidadUSB_2_0 SMALLINT NOT NULL,
    CantidadUSB_3_0 SMALLINT NOT NULL,
    CantidadUSB_3_1 SMALLINT NOT NULL,
    CantidadHDMI SMALLINT NOT NULL,
    CantidadVGA SMALLINT NOT NULL,
    CantidadDisplayPort SMALLINT NOT NULL,
    CantidadDVI SMALLINT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle_motherboard PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_motherboard_fecha_carga ON sat_producto_detalle_motherboard (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle_protector (
    ProductoHk VARCHAR(64) NOT NULL,
    Es_Para VARCHAR NOT NULL,
    Tipo VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle_protector PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_protector_fecha_carga ON sat_producto_detalle_protector (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle (
    ProductoHk VARCHAR(64) NOT NULL,
    Producto VARCHAR NOT NULL,
    Componente VARCHAR NOT NULL,
    Marca VARCHAR NOT NULL,
    Modelo VARCHAR NOT NULL,
    Color VARCHAR NOT NULL,
    TipoProducto VARCHAR NOT NULL,
    Precio DECIMAL NOT NULL,
    Producto_Descartado BIT NOT NULL,
    TipoProducto_Descartado BIT NOT NULL,
    Largo SMALLINT NOT NULL,
    Ancho SMALLINT NOT NULL,
    Alto SMALLINT NOT NULL,
    Unidad_Dimension VARCHAR NOT NULL,
    Caracteristica VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_detalle_fecha_carga ON sat_producto_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle_memoria (
    ProductoHk VARCHAR(64) NOT NULL,
    TipoMemoria VARCHAR NOT NULL,
    Estandar VARCHAR NOT NULL,
    Capacidad VARCHAR NOT NULL,
    Velocidad SMALLINT NOT NULL,
    Unidad_Velocidad VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle_memoria PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_memoria_fecha_carga ON sat_producto_detalle_memoria (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_empleado_detalle (
    EmpleadoHk VARCHAR(64) NOT NULL,
    Apellido VARCHAR NOT NULL,
    Nombre VARCHAR NOT NULL,
    Descartado BIT NOT NULL,
    Activo BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_empleado_detalle PRIMARY KEY (EmpleadoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_empleado_detalle_fecha_carga ON sat_empleado_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_sucursal_direccion_detalle (
    SucursalHk VARCHAR(64) NOT NULL,
    Direccion_Completa VARCHAR NOT NULL,
    Direccion VARCHAR NOT NULL,
    Numero_Direccion INTEGER NOT NULL,
    Municipio VARCHAR NOT NULL,
    MunicipioIndec VARCHAR NOT NULL,
    Provincia VARCHAR NOT NULL,
    Localidad VARCHAR NOT NULL,
    Partido VARCHAR NOT NULL,
    Latitud VARCHAR NOT NULL,
    Longitud VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_sucursal_direccion_detalle PRIMARY KEY (SucursalHk, Fecha_Carga)
);

CREATE INDEX idx_sat_sucursal_direccion_fecha_carga ON sat_sucursal_direccion_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_sucursal_detalle (
    SucursalHk VARCHAR(64) NOT NULL,
    Sucursal VARCHAR NOT NULL,
    Numero_Sucursal SMALLINT NOT NULL,
    Sucursal_Completa VARCHAR NOT NULL,
    Descartado BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_sucursal_detalle PRIMARY KEY (SucursalHk, Fecha_Carga)
);

CREATE INDEX idx_sat_sucursal_detalle_fecha_carga ON sat_sucursal_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_cliente_detalle (
    ClienteHk VARCHAR(64) NOT NULL,
    Nombre_1 VARCHAR NOT NULL,
    Nombre_2 VARCHAR NOT NULL,
    Apellido_1 VARCHAR NOT NULL,
    Apellido_2 VARCHAR NOT NULL,
    Año_Aprox_Nacimiento INTEGER NOT NULL,
    Descartado BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_cliente_detalle PRIMARY KEY (ClienteHk, Fecha_Carga)
);

CREATE INDEX idx_sat_cliente_detalle_fecha_carga ON sat_cliente_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_fecha_detalle (
    FechaHk VARCHAR(64) NOT NULL,
    Fecha VARCHAR NOT NULL,
    Dia SMALLINT NOT NULL,
    Mes SMALLINT NOT NULL,
    Anio SMALLINT NOT NULL,
    Nombre_Dia VARCHAR NOT NULL,
    Numero_Dia_Semana SMALLINT NOT NULL,
    Nombre_Mes VARCHAR NOT NULL,
    Num_Semana_Anio SMALLINT NOT NULL,
    Periodo INT NOT NULL,
    Trimestre SMALLINT NOT NULL,
    Feriado BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_fecha_detalle PRIMARY KEY (FechaHk, Fecha_Carga)
);

CREATE INDEX idx_sat_fecha_detalle_fecha_carga ON sat_fecha_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_compra_detalle (
    CompraHk VARCHAR(64) NOT NULL,
    Precio DECIMAL NOT NULL,
    Cantidad SMALLINT NOT NULL,
    Compra_Total DECIMAL NOT NULL,
    Outlier BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_compra_detalle PRIMARY KEY (CompraHk, Fecha_Carga)
);

CREATE INDEX idx_sat_compra_detalle_fecha_carga ON sat_compra_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle_lector_optico (
    ProductoHk VARCHAR(64) NOT NULL,
    TipoLectora VARCHAR NOT NULL,
    Es_Externo BIT NOT NULL,
    Estandar VARCHAR NOT NULL,
    Velocidad_X SMALLINT NOT NULL,
    Lee_CD BIT NOT NULL,
    Graba_CD BIT NOT NULL,
    Lee_DVD BIT NOT NULL,
    Graba_DVD BIT NOT NULL,
    Lee_BR BIT NOT NULL,
    Graba_BR BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle_lector_optico PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_lector_optico_fecha_carga ON sat_producto_detalle_lector_optico (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle_gabinete (
    ProductoHk VARCHAR(64) NOT NULL,
    Con_Fuente BIT NOT NULL,
    Formato VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle_gabinete PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_gabinete_fecha_carga ON sat_producto_detalle_gabinete (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_canal_venta_detalle (
    CanalHk VARCHAR(64) NOT NULL,
    Descripcion VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_canal_venta_detalle PRIMARY KEY (CanalHk, Fecha_Carga)
);

CREATE INDEX idx_sat_canal_venta_detalle_fecha_carga ON sat_canal_venta_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle_impresora (
    ProductoHk VARCHAR(64) NOT NULL,
    TipoImpresora VARCHAR NOT NULL,
    Fecha_Lanzamiento VARCHAR NOT NULL,
    Es_Color BIT NOT NULL,
    Es_multifuncion BIT NOT NULL,
    Peso_KG REAL NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle_impresora PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_impresora_fecha_carga ON sat_producto_detalle_impresora (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle_parlante (
    ProductoHk VARCHAR(64) NOT NULL,
    Bluetooth BIT NOT NULL,
    Jack BIT NOT NULL,
    Resistencia_Agua BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle_parlante PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_parlante_fecha_carga ON sat_producto_detalle_parlante (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_cliente_direccion_detalle (
    ClienteHk VARCHAR(64) NOT NULL,
    Municipio VARCHAR NOT NULL,
    MunicipioIndec VARCHAR NOT NULL,
    Provincia VARCHAR NOT NULL,
    Localidad VARCHAR NOT NULL,
    Partido VARCHAR NOT NULL,
    Latitud VARCHAR NOT NULL,
    Longitud VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_cliente_direccion_detalle PRIMARY KEY (ClienteHk, Fecha_Carga)
);

CREATE INDEX idx_sat_cliente_direccion_fecha_carga ON sat_cliente_direccion_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_sector_empleado_detalle (
    SectorHk VARCHAR(64) NOT NULL,
    Sector VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_sector_empleado_detalle PRIMARY KEY (SectorHk, Fecha_Carga)
);

CREATE INDEX idx_sat_sector_empleado_detalle_fecha_carga ON sat_sector_empleado_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_venta_detalle (
    VentaHk VARCHAR(64) NOT NULL,
    Precio DECIMAL NOT NULL,
    Cantidad SMALLINT NOT NULL,
    Compra_Total DECIMAL NOT NULL,
    Cant_Dias_Entrega SMALLINT NOT NULL,
    Outlier BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_venta_detalle PRIMARY KEY (VentaHk, Fecha_Carga)
);

CREATE INDEX idx_sat_venta_detalle_fecha_carga ON sat_venta_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle_limpieza (
    ProductoHk VARCHAR(64) NOT NULL,
    Cantidad SMALLINT NOT NULL,
    Unidad_Medida VARCHAR NOT NULL,
    Para_Componentes BIT NOT NULL,
    Para_LCD BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle_limpieza PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_limpieza_fecha_carga ON sat_producto_detalle_limpieza (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle_disco_duro (
    ProductoHk VARCHAR(64) NOT NULL,
    TipoAlmacenamiento VARCHAR NOT NULL,
    Capacidad INTEGER NOT NULL,
    Unidad_Capacidad VARCHAR NOT NULL,
    Estandar VARCHAR NOT NULL,
    Rotacion_Disco SMALLINT NOT NULL,
    Velocidad_Escritura_MBs INTEGER NOT NULL,
    Velocidad_Lectura_MBs INTEGER NOT NULL,
    Formato_Pulgadas REAL NOT NULL,
    Cache_MB INTEGER NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle_disco_duro PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_disco_duro_fecha_carga ON sat_producto_detalle_disco_duro (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_proveedor_detalle (
    ProveedorHk VARCHAR(64) NOT NULL,
    Nombre VARCHAR NOT NULL,
    Tipo_Sociedad VARCHAR NOT NULL,
    Descartado BIT NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_proveedor_detalle PRIMARY KEY (ProveedorHk, Fecha_Carga)
);

CREATE INDEX idx_sat_proveedor_detalle_fecha_carga ON sat_proveedor_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_tipo_gasto_detalle (
    TipoGastoHk VARCHAR(64) NOT NULL,
    Descripcion VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_tipo_gasto_detalle PRIMARY KEY (TipoGastoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_tipo_gasto_detalle_fecha_carga ON sat_tipo_gasto_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_cargo_empleado_detalle (
    CargoHk VARCHAR(64) NOT NULL,
    Cargo VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_cargo_empleado_detalle PRIMARY KEY (CargoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_cargo_empleado_detalle_fecha_carga ON sat_cargo_empleado_detalle (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_producto_detalle_transporte (
    ProductoHk VARCHAR(64) NOT NULL,
    TipoBolso VARCHAR NOT NULL,
    Es_Para VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_producto_detalle_transporte PRIMARY KEY (ProductoHk, Fecha_Carga)
);

CREATE INDEX idx_sat_producto_transporte_fecha_carga ON sat_producto_detalle_transporte (Fecha_Carga);

CREATE TABLE IF NOT EXISTS sat_empleado_sucursal_detalle_link (
    LinkEmpSucHk VARCHAR(64) NOT NULL,
    Salario DECIMAL NOT NULL,
    Moneda VARCHAR NOT NULL,
    Tipo_Contrato VARCHAR NOT NULL,
    HashDiff VARCHAR NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE,
    CONSTRAINT pk_sat_empleado_sucursal_detalle_link PRIMARY KEY (LinkEmpSucHk, Fecha_Carga)
);

CREATE INDEX idx_sat_emp_suc_detalle_fecha_carga ON sat_empleado_sucursal_detalle_link (Fecha_Carga);

-- #########################################################
-- # Creación de Usuarios                                  #
-- #########################################################

-- Usuario para apache nifi
DO $$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'nifi') THEN
    CREATE ROLE nifi WITH LOGIN PASSWORD 'Postgresql_p4ssw0rd_n1f1!';
  ELSE
    ALTER ROLE nifi WITH PASSWORD 'Postgresql_p4ssw0rd_n1f1!';
  END IF;
END
$$;

GRANT CONNECT ON DATABASE proyecto_matias_alvarez TO nifi;
GRANT USAGE ON SCHEMA public TO nifi;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA public TO nifi;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT ON TABLES TO nifi;

-- Usuario visualizacion
DO $$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'visualizacion') THEN
    CREATE ROLE visualizacion WITH LOGIN PASSWORD 'visualizacion_p4ssw0rd!';
  ELSE
    ALTER ROLE visualizacion WITH PASSWORD 'visualizacion_p4ssw0rd!';
  END IF;
END
$$;

GRANT CONNECT ON DATABASE proyecto_matias_alvarez TO visualizacion;
GRANT USAGE ON SCHEMA public TO visualizacion;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO visualizacion;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO visualizacion;

-- #########################################################
-- # Funciones                                             #
-- #########################################################

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- Se utiliza la misma lógica que fue utilizada para crear los hash en los dataset 
CREATE OR REPLACE FUNCTION fn_generar_clave_hash(clave_negocio TEXT, nombre_tabla TEXT)
RETURNS TEXT AS $$
DECLARE
    cadena TEXT;
BEGIN
    cadena := UPPER(nombre_tabla) || '|' || TRIM(clave_negocio);
    RETURN encode(digest(cadena, 'sha256'), 'hex');
END;
$$ LANGUAGE plpgsql;