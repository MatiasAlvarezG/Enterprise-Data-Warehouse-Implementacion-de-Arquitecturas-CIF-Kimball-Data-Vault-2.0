CREATE DATABASE IF NOT EXISTS sistema_fuente;

use sistema_fuente;

-- Clientes
CREATE TABLE IF NOT EXISTS tbl_clientes (
    ID VARCHAR(255),
    Provincia VARCHAR(255),
    Nombre_y_Apellido VARCHAR(255),
    Domicilio VARCHAR(255),
    Edad VARCHAR(255),
    Localidad VARCHAR(255),
    X VARCHAR(255),
    Y VARCHAR(255),
    col10 VARCHAR(255)
);

-- Compra
CREATE TABLE IF NOT EXISTS tbl_compra (
    IdCompra VARCHAR(255),
    Fecha VARCHAR(255),
    Fecha_Anio VARCHAR(255),
    Fecha_Mes VARCHAR(255),
    Fecha_Periodo VARCHAR(255),
    IdProducto VARCHAR(255),
    Cantidad VARCHAR(255),
    Precio VARCHAR(255),
    IdProveedor VARCHAR(255)
);

-- Empleado
CREATE TABLE IF NOT EXISTS tbl_empleado (
    ID_empleado VARCHAR(255),
    Apellido VARCHAR(255),
    Nombre VARCHAR(255),
    Sucursal VARCHAR(255),
    Sector VARCHAR(255),
    Cargo VARCHAR(255),
    Salario VARCHAR(255)
);

-- Gasto
CREATE TABLE IF NOT EXISTS tbl_gasto (
    IdGasto VARCHAR(255),
    IdSucursal VARCHAR(255),
    IdTipoGasto VARCHAR(255),
    Fecha VARCHAR(255),
    Monto VARCHAR(255)
);

-- Producto
CREATE TABLE IF NOT EXISTS tbl_producto (
    IdProducto VARCHAR(255),
    Producto VARCHAR(255),
    Precio VARCHAR(255),
    IdTipoProducto VARCHAR(255)
);

-- Proveedor
CREATE TABLE IF NOT EXISTS tbl_proveedor (
    IDProveedor VARCHAR(255),
    Nombre VARCHAR(255),
    Address VARCHAR(255),
    City VARCHAR(255),
    State VARCHAR(255),
    Country VARCHAR(255),
    departamen VARCHAR(255)
);

-- Sucursal
CREATE TABLE IF NOT EXISTS tbl_sucursal (
    ID VARCHAR(255),
    Sucursal VARCHAR(255),
    Direccion VARCHAR(255),
    Localidad VARCHAR(255),
    Provincia VARCHAR(255),
    Latitud VARCHAR(255),
    Longitud VARCHAR(255)
);

-- Tipo_Producto
CREATE TABLE IF NOT EXISTS tbl_tipo_producto (
    IdTipoProducto VARCHAR(255),
    TipoProducto VARCHAR(255)
);

-- TipoGasto
CREATE TABLE IF NOT EXISTS tbl_tipoGasto (
    IdTipoGasto VARCHAR(255),
    Descripcion VARCHAR(255),
    Monto_Aproximado VARCHAR(255)
);

-- Ventas
CREATE TABLE IF NOT EXISTS tbl_ventas (
    IdVenta VARCHAR(255),
    Fecha VARCHAR(255),
    Fecha_Entrega VARCHAR(255),
    IdCanal VARCHAR(255),
    IdCliente VARCHAR(255),
    IdSucursal VARCHAR(255),
    IdEmpleado VARCHAR(255),
    IdProducto VARCHAR(255),
    Precio VARCHAR(255),
    Cantidad VARCHAR(255)
);

-- Canal de Ventas
CREATE TABLE IF NOT EXISTS tbl_canal_venta (
    CODIGO VARCHAR(255),
    DESCRIPCION VARCHAR(255)
);

-- Geografía Argentina
CREATE TABLE IF NOT EXISTS tbl_geografia_argentina(
    Municipio VARCHAR(255) NOT NULL,
    MunicipioIndec VARCHAR(255) NOT NULL,
    Provincia VARCHAR(255) NOT NULL,
    Localidad VARCHAR(255) NOT NULL,
    Partido VARCHAR(255) NOT NULL,
    IdProvincia INT,
    IdPartido INT,
    IdMunicipio INT,
    IdMunicipioIndec INT,
    IdLocalidad BIGINT
);

-- Se crea un usuario para ser utilizado en apache nifi
CREATE USER IF NOT EXISTS 'nifi'@'%' IDENTIFIED WITH caching_sha2_password BY 'Mysql_p4ssw0rd_n1f1';
GRANT SELECT, INSERT ON sistema_fuente.* TO 'nifi'@'%';
