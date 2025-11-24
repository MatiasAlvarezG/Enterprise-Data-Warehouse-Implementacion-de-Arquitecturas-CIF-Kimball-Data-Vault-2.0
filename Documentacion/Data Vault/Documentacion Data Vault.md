# Documentación Data Vault 

## Tabla De Contenido
- [**Diseño De La Documentación**](#diseño-de-la-documentación)
    - [**Nomenclatura**](#nomenclatura-utilizada)
        - [**Tablas**](#tablas)
        - [**Otros**](#otros)
    - [**Esquema**](#esquema)
        - [**Para Tablas**](#para-tablas)
- [**Tablas**](#tablas)
    - [**Hub**](#hub)
        - [**hub_proveedor**](#hub_proveedor)
        - [**hub_sucursal**](#hub_sucursal)
        - [**hub_compra**](#hub_compra)
        - [**hub_empleado**](#hub_empleado)
        - [**hub_venta**](#hub_venta)
        - [**hub_tipo_cargo_empleado**](#hub_tipo_cargo_empleado)
        - [**hub_tipo_canal_venta**](#hub_tipo_canal_venta)
        - [**hub_tipo_gasto**](#hub_tipo_gasto)
        - [**hub_fecha**](#hub_fecha)
        - [**hub_gasto**](#hub_gasto)
        - [**hub_cliente**](#hub_cliente)
        - [**hub_tipo_sector_empleado**](#hub_tipo_sector_empleado)
        - [**hub_producto**](#hub_producto)
    - [**Links**](#links)
        - [**link_venta_empleado**](#link_venta_empleado)
        - [**link_venta_producto**](#link_venta_producto)
        - [**link_venta_fecha**](#link_venta_fecha)
        - [**link_compra_producto**](#link_compra_producto)
        - [**link_gasto_tipogasto**](#link_gasto_tipogasto)
        - [**link_venta_entrega**](#link_venta_entrega)
        - [**link_gasto_sucursal**](#link_gasto_sucursal)
        - [**link_venta_canal**](#link_venta_canal)
        - [**link_venta_cliente**](#link_venta_cliente)
        - [**link_compra_proveedor**](#link_compra_proveedor)
        - [**link_empleado_trabajo**](#link_empleado_trabajo)
        - [**link_compra_fecha**](#link_compra_fecha)
        - [**link_gasto_fecha**](#link_gasto_fecha)
        - [**link_empleado_sucursal**](#link_empleado_sucursal)
    - [**Satellites**](#satellites)
        - [**sat_proveedor_direccion_detalle**](#sat_proveedor_direccion_detalle)
        - [**sat_gasto_detalle**](#sat_gasto_detalle)
        - [**sat_producto_detalle_fuente_poder**](#sat_producto_detalle_fuente_poder)
        - [**sat_producto_detalle_motherboard**](#sat_producto_detalle_motherboard)
        - [**sat_producto_detalle_protector**](#sat_producto_detalle_protector)
        - [**sat_producto_detalle**](#sat_producto_detalle)
        - [**sat_producto_detalle_memoria**](#sat_producto_detalle_memoria)
        - [**sat_empleado_detalle**](#sat_empleado_detalle)
        - [**sat_sucursal_direccion_detalle**](#sat_sucursal_direccion_detalle)
        - [**sat_sucursal_detalle**](#sat_sucursal_detalle)
        - [**sat_cliente_detalle**](#sat_cliente_detalle)
        - [**sat_fecha_detalle**](#sat_fecha_detalle)
        - [**sat_compra_detalle**](#sat_compra_detalle)
        - [**sat_producto_detalle_lector_optico**](#sat_producto_detalle_lector_optico)
        - [**sat_producto_detalle_gabinete**](#sat_producto_detalle_gabinete)
        - [**sat_canal_venta_detalle**](#sat_canal_venta_detalle)
        - [**sat_producto_detalle_impresora**](#sat_producto_detalle_impresora)
        - [**sat_producto_detalle_parlante**](#sat_producto_detalle_parlante)
        - [**sat_cliente_direccion_detalle**](#sat_cliente_direccion_detalle)
        - [**sat_sector_empleado_detalle**](#sat_sector_empleado_detalle)
        - [**sat_venta_detalle**](#sat_venta_detalle)
        - [**sat_producto_detalle_limpieza**](#sat_producto_detalle_limpieza)
        - [**sat_producto_detalle_disco_duro**](#sat_producto_detalle_disco_duro)
        - [**sat_proveedor_detalle**](#sat_proveedor_detalle)
        - [**sat_tipo_gasto_detalle**](#sat_tipo_gasto_detalle)
        - [**sat_cargo_empleado_detalle**](#sat_cargo_empleado_detalle)
        - [**sat_producto_detalle_transporte**](#sat_producto_detalle_transporte)
        - [**sat_empleado_sucursal_detalle_link**](#sat_empleado_sucursal_detalle_link)
- [**Usuarios**](#usuarios)
    - [**nifi**](#nifi)
    - [**visualizacion**](#visualizacion)
- [**Funciones**](#funciones)
    - [**fn_generar_clave_hash**](#fn_generar_clave_hash)

## **Diseño De La Documentación**
Para simplificar la documentación se define un conjunto de reglas de nomenclatura y esquemas a utilizar para explicar todas las tablas.

### **Nomenclatura utilizada**

#### **Tablas**
Se utilizan como prefijos el nombre de la estructura de la tablas seguidas del nombre de la misma.
- **Hub**: Prefijo "hub_"{nombre} (por ejemplo: hub_venta).
- **Link**: Prefijo de link_{entidad_1|entidad_2} (por ejemplo: link_venta_producto).
    - En general todos los link modelados son binarios pero puede haber alguno que moldele una relacion ternaria. 
- **Satellite**: Prefijo "sat_"{nombre}_detalle (por ejemplo: sat_producto_detalle).

#### **Otros**
Se utilizará para los siguientes objetos: 
- **Triggers**: Prefijo "trg_{nombre}".
- **Vistas**: Prefijo "vw_{nombre}".
- **Funciones**: Prefijo "fn_{nombre}".
- **Procedimientos Almacenados**: Prefijo "sp_{nombre}".
- **Índices**: Prefijo "idx_{nombre}".
- **Restricciones**: Prefijo "chk_{nombre}".

### **Esquema**

#### **Para Tablas**
Para documentar cada tabla se especificarán las siguiente columnas de información:
- **"Estructura"**: Especifica a que tipo de tabla pertenece.
- **"Descripción"**: Describe la función de la tabla.
- **"Esquema"**: Describe las columnas de forma ordenada junto a su tipo de datos y referencias en caso de existir.
- **"Dependencias"**: Nombra todas las tablas de la cual depende.
- **"Relacionada con"**: Nombra a todas las tablas con las que existe una relación.
- **"Reglas"**: En algunos casos se especifican ciertas reglas de algunos de los campos de las tablas.
- **"Index"**: Especifica los indices que contiene la tabla.


> [!NOTE]   
> (1) Los nombres de aquellas tablas que llevan tilde/acento no serán incluidas en la misma. Se hace la aclaración para evitar malentendidos.  
> (2)  Para evitar redundancias hay cierto tipo de columnas en las tablas que voy a ignorar al momento de explicar su esquema:   
> - **Todas las tablas (excepto aquellas para Soporte Carga Incremental)**:   
>   - **Metadata**:   
>     - **Sistema_Fuente**: (VARCHAR) Describe de qué sistema fuente vienen los datos. Para nuestro caso siempre será MySQL.   
>     - **Fecha_Carga**: (TIMESTAMP) Describe cuando se creó/cargó el registro.   
>   
> - **Satellite**
>   - **Hash**:
>       - **HashDiff**: (VARCHAR) Almacena el hash de los atributos (sin contar la clave hash y el mismo HashDiff). Permite identificar de forma rápida los cambios en un registro.
>

#### **Para Vistas**
Para documentar las vistas se especificarán las siguientes columnas de información:
- **Nombre**: Especifica el nombre de la Vista.
- **Tipo de Vista**: El tipo de vista.
- **Objetivo**: Una descripción de lo que busca la vista.
- **Frecuencia de actualización**Frecuencia de actualización de la misma, puede ser: Diaria, Semanal, etc.
- **Esquema**: Describe las columnas de la vista junto a sus tipos de datos.
- **Tablas Involucradas**: Tablas involucradas al momento de crear la vista.
- **Notas**: Notas explicativas, generalmente detalla si se aceptan o no outliers, etc.

## **Tablas**

### **Hub**
#### **hub_proveedor**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Proveedor
- **Descripción**: Almacena las claves de negocio de los proveedores.
- **Esquema**:
  - **ProveedorHk**: (VARCHAR, PK) Hash key único que identifica al proveedor.
  - **IdProveedor**: (INTEGER) Business key del proveedor (ID desde el sistema fuente).
- **Index**:
  - **IdProveedor**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_proveedor_idproveedor

#### **hub_sucursal**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Sucursal
- **Descripción**: Almacena las claves de negocio de las sucursales.
- **Esquema**:
  - **SucursalHk**: (VARCHAR, PK) Hash key único que identifica la sucursal.
  - **IdSucursal**: (INTEGER) Business key de la sucursal (ID desde el sistema fuente).
- **Index**:
  - **IdSucursal**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_sucursal_idsucursal

#### **hub_compra**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Compra
- **Descripción**: Almacena las claves de negocio de las compras.
- **Esquema**:
  - **CompraHk**: (VARCHAR, PK) Hash key único que identifica la compra.
  - **IdCompra**: (INTEGER) Business key de la compra (ID desde el sistema fuente).
- **Index**:
  - **IdCompra**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_compra_idcompra

#### **hub_empleado**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Empleado
- **Descripción**: Almacena las claves de negocio de los empleados.
- **Esquema**:
  - **EmpleadoHk**: (VARCHAR, PK) Hash key único que identifica al empleado.
  - **IdEmpleado**: (INTEGER) Business key del empleado (ID desde el sistema fuente).
- **Index**:
  - **IdEmpleado**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_empleado_idempleado

#### **hub_venta**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Venta
- **Descripción**: Almacena las claves de negocio de las ventas.
- **Esquema**:
  - **VentaHk**: (VARCHAR, PK) Hash key único que identifica la venta.
  - **IdVenta**: (INTEGER) Business key de la venta (ID desde el sistema fuente).
- **Index**:
  - **IdVenta**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_venta_idventa

#### **hub_tipo_cargo_empleado**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Tipo de Cargo del Empleado
- **Descripción**: Almacena las claves de negocio de los tipos de cargo de empleados.
- **Esquema**:
  - **CargoHk**: (VARCHAR, PK) Hash key único que identifica el cargo.
  - **IdCargo**: (INTEGER) Business key del cargo (ID desde el sistema fuente).
- **Index**:
  - **IdCargo**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_tipo_cargo_empleado_idcargo

#### **hub_tipo_canal_venta**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Tipo de Canal de Venta
- **Descripción**: Almacena las claves de negocio de los canales de venta.
- **Esquema**:
  - **CanalHk**: (VARCHAR, PK) Hash key único que identifica el canal.
  - **IdCanal**: (INTEGER) Business key del canal (ID desde el sistema fuente).
- **Index**:
  - **IdCanal**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_tipo_canal_venta_idcanal

#### **hub_tipo_gasto**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Tipo de Gasto
- **Descripción**: Almacena las claves de negocio de los tipos de gasto.
- **Esquema**:
  - **TipoGastoHk**: (VARCHAR, PK) Hash key único que identifica el tipo de gasto.
  - **IdTipoGasto**: (INTEGER) Business key del tipo de gasto (ID desde el sistema fuente).
- **Index**:
  - **IdTipoGasto**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_tipo_gasto_idtipogasto

#### **hub_fecha**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Fecha
- **Descripción**: Almacena las claves de negocio de las fechas (dimensión de tiempo).
- **Esquema**:
  - **FechaHk**: (VARCHAR, PK) Hash key único que identifica la fecha.
  - **IdFecha**: (INTEGER) Business key de la fecha (formato YYYYMMDD).
- **Index**:
  - **IdFecha**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_fecha_idfecha

#### **hub_gasto**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Gasto
- **Descripción**: Almacena las claves de negocio de los gastos.
- **Esquema**:
  - **GastoHk**: (VARCHAR, PK) Hash key único que identifica el gasto.
  - **IdGasto**: (INTEGER) Business key del gasto (ID desde el sistema fuente).
- **Index**:
  - **IdGasto**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_gasto_idgasto

#### **hub_cliente**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Cliente
- **Descripción**: Almacena las claves de negocio de los clientes.
- **Esquema**:
  - **ClienteHk**: (VARCHAR, PK) Hash key único que identifica al cliente.
  - **IdCliente**: (INTEGER) Business key del cliente (ID desde el sistema fuente).
- **Index**:
  - **IdCliente**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_cliente_idcliente

#### **hub_tipo_sector_empleado**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Tipo de Sector del Empleado
- **Descripción**: Almacena las claves de negocio de los sectores de empleados.
- **Esquema**:
  - **SectorHk**: (VARCHAR, PK) Hash key único que identifica el sector.
  - **IdSector**: (INTEGER) Business key del sector (ID desde el sistema fuente).
- **Index**:
  - **IdSector**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_tipo_sector_empleado_idsector

#### **hub_producto**
- **Estructura**: Hub.
- **Tipo Estructura**: Entidad de negocio: Producto
- **Descripción**: Almacena las claves de negocio de los productos.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key único que identifica el producto.
  - **IdProducto**: (INTEGER) Business key del producto (ID desde el sistema fuente).
- **Index**:
  - **IdProducto**: Índice para búsquedas por business key.
    - **Nombre**: idx_hub_producto_idproducto


### **Link**

#### **link_venta_empleado**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Venta y Empleado
- **Descripción**: Relaciona una venta con el empleado que la realizó.
- **Esquema**:
  - **VentaHk**: (VARCHAR, PK) Hash key de la venta (referencia a hub_venta).
  - **EmpleadoHk**: (VARCHAR, PK) Hash key del empleado (referencia a hub_empleado).
- **Index**:
  - **Ninguno**

#### **link_venta_producto**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Venta y Producto
- **Descripción**: Relaciona una venta con el producto vendido.
- **Esquema**:
  - **VentaHk**: (VARCHAR, PK) Hash key de la venta (referencia a hub_venta).
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
- **Index**:
  - **Ninguno**

#### **link_venta_fecha**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Venta y Fecha
- **Descripción**: Relaciona una venta con la fecha en que se realizó.
- **Esquema**:
  - **VentaHk**: (VARCHAR, PK) Hash key de la venta (referencia a hub_venta).
  - **FechaHk**: (VARCHAR, PK) Hash key de la fecha (referencia a hub_fecha).
- **Index**:
  - **Ninguno**

#### **link_compra_producto**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Compra y Producto
- **Descripción**: Relaciona una compra con el producto comprado.
- **Esquema**:
  - **CompraHk**: (VARCHAR, PK) Hash key de la compra (referencia à hub_compra).
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
- **Index**:
  - **Ninguno**

#### **link_gasto_tipogasto**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Gasto y Tipo de Gasto
- **Descripción**: Relaciona un gasto con su tipo de gasto.
- **Esquema**:
  - **GastoHk**: (VARCHAR, PK) Hash key del gasto (referencia a hub_gasto).
  - **TipoGastoHk**: (VARCHAR, PK) Hash key del tipo de gasto (referencia a hub_tipo_gasto).
- **Index**:
  - **Ninguno**

#### **link_venta_entrega**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Venta y Fecha de Entrega
- **Descripción**: Relaciona una venta con la fecha de entrega.
- **Esquema**:
  - **VentaHk**: (VARCHAR, PK) Hash key de la venta (referencia a hub_venta).
  - **FechaHk**: (VARCHAR, PK) Hash key de la fecha de entrega (referencia a hub_fecha).
- **Index**:
  - **Ninguno**
#### **link_gasto_sucursal**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Gasto y Sucursal
- **Descripción**: Relaciona un gasto con la sucursal donde se realizó.
- **Esquema**:
  - **GastoHk**: (VARCHAR, PK) Hash key del gasto (referencia a hub_gasto).
  - **SucursalHk**: (VARCHAR, PK) Hash key de la sucursal (referencia a hub_sucursal).
- **Index**:
  - **Ninguno**

#### **link_venta_canal**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Venta y Canal de Venta
- **Descripción**: Relaciona una venta con el canal through which se realizó.
- **Esquema**:
  - **VentaHk**: (VARCHAR, PK) Hash key de la venta (referencia a hub_venta).
  - **CanalHk**: (VARCHAR, PK) Hash key del canal (referencia a hub_tipo_canal_venta).
- **Index**:
  - **Ninguno**

#### **link_venta_cliente**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Venta y Cliente
- **Descripción**: Relaciona una venta con el cliente que la realizó.
- **Esquema**:
  - **VentaHk**: (VARCHAR, PK) Hash key de la venta (referencia a hub_venta).
  - **ClienteHk**: (VARCHAR, PK) Hash key del cliente (referencia a hub_cliente).
- **Index**:
  - **Ninguno**

#### **link_compra_proveedor**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Compra y Proveedor
- **Descripción**: Relaciona una compra con el proveedor.
- **Esquema**:
  - **CompraHk**: (VARCHAR, PK) Hash key de la compra (referencia a hub_compra).
  - **ProveedorHk**: (VARCHAR, PK) Hash key del proveedor (referencia a hub_proveedor).
- **Index**:
  - **Ninguno**
#### **link_empleado_trabajo**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Empleado, Sector y Cargo
- **Descripción**: Relaciona un empleado con su sector y cargo en un momento dado.
- **Esquema**:
  - **EmpleadoSectorCargoHk**: (VARCHAR, PK) Hash key única para la relación (clave primaria del link).
  - **EmpleadoHk**: (VARCHAR, PK) Hash key del empleado (referencia a hub_empleado).
  - **SectorHk**: (VARCHAR, PK) Hash key del sector (referencia a hub_tipo_sector_empleado).
  - **CargoHk**: (VARCHAR, PK) Hash key del cargo (referencia a hub_tipo_cargo_empleado).
- **Index**:
  - **Ninguno**

#### **link_compra_fecha**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Compra y Fecha
- **Descripción**: Relaciona una compra con la fecha en que se realizó.
- **Esquema**:
  - **CompraHk**: (VARCHAR, PK) Hash key de la compra (referencia a hub_compra).
  - **FechaHk**: (VARCHAR, PK) Hash key de la fecha (referencia a hub_fecha).
- **Index**:
  - **Ninguno**

#### **link_gasto_fecha**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Gasto and Fecha
- **Descripción**: Relaciona un gasto con la fecha en que se realizó.
- **Esquema**:
  - **GastoHk**: (VARCHAR, PK) Hash key del gasto (referencia a hub_gasto).
  - **FechaHk**: (VARCHAR, PK) Hash key de la fecha (referencia a hub_fecha).
- **Index**:
  - **Ninguno**

#### **link_empleado_sucursal**
- **Estructura**: Link.
- **Tipo Estructura**: Relación entre Empleado y Sucursal
- **Descripción**: Relaciona un empleado con la sucursal donde trabaja.
- **Esquema**:
  - **LinkEmpSucHk**: (VARCHAR, PK) Hash key única para la relación (clave primaria del link).
  - **EmpleadoHk**: (VARCHAR, PK) Hash key del empleado (referencia a hub_empleado).
  - **SucursalHk**: (VARCHAR, PK) Hash key de la sucursal (referencia a hub_sucursal).
- **Index**:
  - **Ninguno**

### **Satellite**

> [!NOTE]  
> Recordar que Fecha_Carga se ignora para todas las tablas por un tema de evitar redundancia.
> Para el caso de los Satelites debe tenerse en cuenta que el la clave hash y Fecha_Carga generan la clave primaria compuesta.  

#### **sat_proveedor_direccion_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles de dirección del Proveedor
- **Descripción**: Almacena los detalles de dirección de los proveedores con historial.
- **Esquema**:
  - **ProveedorHk**: (VARCHAR, PK) Hash key del proveedor (referencia a hub_proveedor).
  - **Direccion**: (VARCHAR) Dirección del proveedor.
  - **Localidad**: (VARCHAR) Localidad del proveedor.
  - **Provincia**: (VARCHAR) Provincia del proveedor.
  - **Pais**: (VARCHAR) País del proveedor.
  - **Partido**: (VARCHAR) Partido del proveedor.
  - **Municipio**: (VARCHAR) Municipio del proveedor.
  - **MunicipioIndec**: (VARCHAR) Código INDEC del municipio.
  - **Latitud**: (VARCHAR) Latitud de la ubicación.
  - **Longitud**: (VARCHAR) Longitud de la ubicación.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_proveedor_direccion_fecha_carga

#### **sat_gasto_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles del Gasto
- **Descripción**: Almacena los detalles de los gastos con historial.
- **Esquema**:
  - **GastoHk**: (VARCHAR, PK) Hash key del gasto (referencia a hub_gasto).
  - **Monto**: (DECIMAL) Monto del gasto.
  - **Outlier**: (BIT) Indicador de outlier (1 si es outlier, 0 si no).
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_gasto_detalle_fecha_carga

#### **sat_producto_detalle_fuente_poder**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles específicos de Fuente de Poder
- **Descripción**: Almacena los detalles técnicos de las fuentes de poder con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **Potencia_Total**: (SMALLINT) Potencia total en watts.
  - **Potencia_Combinada_W_3V**: (SMALLINT) Potencia combinada en 3V.
  - **Potencia_Combinada_W_12V_POS**: (SMALLINT) Potencia combinada en 12V positivo.
  - **Potencia_Combinada_W_5V**: (SMALLINT) Potencia combinada en 5V.
  - **Potencia_Combinada_W_12V_NEG**: (SMALLINT) Potencia combinada en 12V negativo.
  - **Amperaje_3V**: (SMALLINT) Amperaje en 3V.
  - **Amperaje_12V_POS**: (SMALLINT) Amperaje en 12V positivo.
  - **Amperaje_12V_NEG**: (REAL) Amperaje en 12V negativo.
  - **Amperaje_5V**: (SMALLINT) Amperaje en 5V.
  - **Es_Modular**: (BIT) Indicador si es modular (1 sí, 0 no).
  - **Peso_KG**: (REAL) Peso en kilogramos.
  - **Cantidad_Conectores_MotherBoard**: (SMALLINT) Número de conectores para motherboard.
  - **Cantidad_Conectores_CPU**: (SMALLINT) Número de conectores para CPU.
  - **Cantidad_Conectores_SATA**: (SMALLINT) Número de conectores SATA.
  - **Cantidad_Conectores_Molex**: (SMALLINT) Número de conectores Molex.
  - **Cantidad_Conectores_Floppy**: (SMALLINT) Número de conectores Floppy.
  - **Ventilador**: (VARCHAR) Tipo de ventilador.
  - **Tiene_Certificacion**: (BIT) Indicador si tiene certificación (1 sí, 0 no).
  - **Certificacion**: (VARCHAR) Tipo de certificación.
  - **Formato**: (VARCHAR) Formato de la fuente.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_fuente_poder_fecha_carga

#### **sat_producto_detalle_motherboard**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles específicos de Motherboard
- **Descripción**: Almacena los detalles técnicos de las motherboards con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **Socket**: (VARCHAR) Tipo de socket.
  - **Chipset**: (VARCHAR) Chipset de la motherboard.
  - **TipoMemoriaRAM**: (VARCHAR) Tipo de memoria RAM.
  - **MemoriaMaxGB**: (SMALLINT) Memoria máxima en GB.
  - **MemoriaVelocidadMAXMHz**: (SMALLINT) Velocidad máxima de memoria en MHz.
  - **Memoria_OC**: (BIT) Indicador de overclocking de memoria.
  - **GraficoIntegrado**: (VARCHAR) Gráfico integrado.
  - **TipoAlmacenamiento**: (VARCHAR) Tipo de almacenamiento soportado.
  - **TipoCanalAudio**: (VARCHAR) Tipo de canal de audio.
  - **Formato**: (VARCHAR) Formato de la motherboard.
  - **CantidadPuertosLAN**: (SMALLINT) Cantidad de puertos LAN.
  - **SoportaBlueTooth**: (BIT) Indicador de soporte Bluetooth.
  - **CantidadPuertosAlmacenamiento**: (SMALLINT) Cantidad de puertos de almacenamiento.
  - **CantidadUSB_2_0**: (SMALLINT) Cantidad de puertos USB 2.0.
  - **CantidadUSB_3_0**: (SMALLINT) Cantidad de puertos USB 3.0.
  - **CantidadUSB_3_1**: (SMALLINT) Cantidad de puertos USB 3.1.
  - **CantidadHDMI**: (SMALLINT) Cantidad de puertos HDMI.
  - **CantidadVGA**: (SMALLINT) Cantidad de puertos VGA.
  - **CantidadDisplayPort**: (SMALLINT) Cantidad de puertos DisplayPort.
  - **CantidadDVI**: (SMALLINT) Cantidad de puertos DVI.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_motherboard_fecha_carga

#### **sat_producto_detalle_protector**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles específicos de Protector
- **Descripción**: Almacena los detalles de protectores con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **Es_Para**: (VARCHAR) Indicador para qué es el protector.
  - **Tipo**: (VARCHAR) Tipo de protector.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_protector_fecha_carga

#### **sat_producto_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles generales del Producto
- **Descripción**: Almacena los detalles generales de los productos con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **Producto**: (VARCHAR) Nombre del producto.
  - **Componente**: (VARCHAR) Componente principal.
  - **Marca**: (VARCHAR) Marca del producto.
  - **Modelo**: (VARCHAR) Modelo del producto.
  - **Color**: (VARCHAR) Color del producto.
  - **TipoProducto**: (VARCHAR) Tipo de producto.
  - **Precio**: (DECIMAL) Precio del producto.
  - **Producto_Descartado**: (BIT) Indicador si el producto fue descartado.
  - **TipoProducto_Descartado**: (BIT) Indicador si el tipo de producto fue descartado.
  - **Largo**: (SMALLINT) Largo del producto.
  - **Ancho**: (SMALLINT) Ancho del producto.
  - **Alto**: (SMALLINT) Alto del producto.
  - **Unidad_Dimension**: (VARCHAR) Unidad de dimensión.
  - **Caracteristica**: (VARCHAR) Característica principal.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_detalle_fecha_carga

#### **sat_producto_detalle_memoria**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles específicos de Memoria
- **Descripción**: Almacena los detalles técnicos de las memorias con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **TipoMemoria**: (VARCHAR) Tipo de memoria.
  - **Estandar**: (VARCHAR) Estandar de la memoria.
  - **Capacidad**: (VARCHAR) Capacidad de la memoria.
  - **Velocidad**: (SMALLINT) Velocidad de la memoria.
  - **Unidad_Velocidad**: (VARCHAR) Unidad de velocidad.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_memoria_fecha_carga

#### **sat_empleado_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles del Empleado
- **Descripción**: Almacena los detalles personales de los empleados con historial.
- **Esquema**:
  - **EmpleadoHk**: (VARCHAR, PK) Hash key del empleado (referencia a hub_empleado).
  - **Apellido**: (VARCHAR) Apellido del empleado.
  - **Nombre**: (VARCHAR) Nombre del empleado.
  - **Descartado**: (BIT) Indicador si el empleado fue descartado.
  - **Activo**: (BIT) Indicador si el empleado está activo.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_empleado_detalle_fecha_carga

#### **sat_sucursal_direccion_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles de dirección de la Sucursal
- **Descripción**: Almacena los detalles de dirección de las sucursales con historial.
- **Esquema**:
  - **SucursalHk**: (VARCHAR, PK) Hash key de la sucursal (referencia a hub_sucursal).
  - **Direccion_Completa**: (VARCHAR) Dirección completa.
  - **Direccion**: (VARCHAR) Dirección.
  - **Numero_Direccion**: (INTEGER) Número de dirección.
  - **Municipio**: (VARCHAR) Municipio.
  - **MunicipioIndec**: (VARCHAR) Código INDEC del municipio.
  - **Provincia**: (VARCHAR) Provincia.
  - **Localidad**: (VARCHAR) Localidad.
  - **Partido**: (VARCHAR) Partido.
  - **Latitud**: (VARCHAR) Latitud.
  - **Longitud**: (VARCHAR) Longitud.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_sucursal_direccion_fecha_carga

#### **sat_sucursal_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles de la Sucursal
- **Descripción**: Almacena los detalles generales de las sucursales con historial.
- **Esquema**:
  - **SucursalHk**: (VARCHAR, PK) Hash key de la sucursal (referencia a hub_sucursal).
  - **Sucursal**: (VARCHAR) Nombre de la sucursal.
  - **Numero_Sucursal**: (SMALLINT) Número de sucursal.
  - **Sucursal_Completa**: (VARCHAR) Nombre completo de la sucursal.
  - **Descartado**: (BIT) Indicador si la sucursal fue descartada.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_sucursal_detalle_fecha_carga

#### **sat_cliente_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles del Cliente
- **Descripción**: Almacena los detalles personales de los clientes con historial.
- **Esquema**:
  - **ClienteHk**: (VARCHAR, PK) Hash key del cliente (referencia a hub_cliente).
  - **Nombre_1**: (VARCHAR) Primer nombre.
  - **Nombre_2**: (VARCHAR) Segundo nombre.
  - **Apellido_1**: (VARCHAR) Primer apellido.
  - **Apellido_2**: (VARCHAR) Segundo apellido.
  - **Año_Aprox_Nacimiento**: (INTEGER) Año aproximado de nacimiento.
  - **Descartado**: (BIT) Indicador si el cliente fue descartado.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_cliente_detalle_fecha_carga

#### **sat_fecha_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles de la Fecha
- **Descripción**: Almacena los detalles de las fechas (dimensión de tiempo) con historial.
- **Esquema**:
  - **FechaHk**: (VARCHAR, PK) Hash key de la fecha (referencia a hub_fecha).
  - **Fecha**: (VARCHAR) Fecha en formato string.
  - **Dia**: (SMALLINT) Día del mes.
  - **Mes**: (SMALLINT) Mes del año.
  - **Anio**: (SMALLINT) Año.
  - **Nombre_Dia**: (VARCHAR) Nombre del día de la semana.
  - **Numero_Dia_Semana**: (SMALLINT) Número del día de la semana (1-7).
  - **Nombre_Mes**: (VARCHAR) Nombre del mes.
  - **Num_Semana_Anio**: (SMALLINT) Número de semana del año.
  - **Periodo**: (SMALLINT) Periodo (e.g., trimestre).
  - **Trimestre**: (SMALLINT) Trimestre.
  - **Feriado**: (BIT) Indicador si es feriado (1 sí, 0 no).
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_fecha_detalle_fecha_carga

#### **sat_compra_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles de la Compra
- **Descripción**: Almacena los detalles de las compras con historial.
- **Esquema**:
  - **CompraHk**: (VARCHAR, PK) Hash key de la compra (referencia a hub_compra).
  - **Precio**: (DECIMAL) Precio de compra.
  - **Cantidad**: (SMALLINT) Cantidad comprada.
  - **Compra_Total**: (DECIMAL) Total de la compra.
  - **Outlier**: (BIT) Indicador de outlier.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_compra_detalle_fecha_carga

#### **sat_producto_detalle_lector_optico**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles específicos de Lector Óptico
- **Descripción**: Almacena los detalles técnicos de los lectores ópticos con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **TipoLectora**: (VARCHAR) Tipo de lectora.
  - **Es_Externo**: (BIT) Indicador si es externo.
  - **Estandar**: (VARCHAR) Estandar de la lectora.
  - **Velocidad_X**: (SMALLINT) Velocidad en X.
  - **Lee_CD**: (BIT) Indicador si lee CD.
  - **Graba_CD**: (BIT) Indicador si graba CD.
  - **Lee_DVD**: (BIT) Indicador si lee DVD.
  - **Graba_DVD**: (BIT) Indicador si graba DVD.
  - **Lee_BR**: (BIT) Indicador si lee Blu-ray.
  - **Graba_BR**: (BIT) Indicador si graba Blu-ray.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_lector_optico_fecha_carga

#### **sat_producto_detalle_gabinete**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles específicos de Gabinete
- **Descripción**: Almacena los detalles técnicos de los gabinetes con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **Con_Fuente**: (BIT) Indicador si incluye fuente.
  - **Formato**: (VARCHAR) Formato del gabinete.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_gabinete_fecha_carga

#### **sat_canal_venta_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles del Canal de Venta
- **Descripción**: Almacena los detalles de los canales de venta con historial.
- **Esquema**:
  - **CanalHk**: (VARCHAR, PK) Hash key del canal (referencia a hub_tipo_canal_venta).
  - **Descripcion**: (VARCHAR) Descripción del canal.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_canal_venta_detalle_fecha_carga

#### **sat_producto_detalle_impresora**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles específicos de Impresora
- **Descripción**: Almacena los detalles técnicos de las impresoras con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **TipoImpresora**: (VARCHAR) Tipo de impresora.
  - **Fecha_Lanzamiento**: (VARCHAR) Fecha de lanzamiento.
  - **Es_Color**: (BIT) Indicador si es a color.
  - **Es_multifuncion**: (BIT) Indicador si es multifunción.
  - **Peso_KG**: (REAL) Peso en kilogramos.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_impresora_fecha_carga

#### **sat_producto_detalle_parlante**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles específicos de Parlante
- **Descripción**: Almacena los detalles técnicos de los parlantes con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **Bluetooth**: (BIT) Indicador si tiene Bluetooth.
  - **Jack**: (BIT) Indicador si tiene jack.
  - **Resistencia_Agua**: (BIT) Indicador de resistencia al agua.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_parlante_fecha_carga

#### **sat_cliente_direccion_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles de dirección del Cliente
- **Descripción**: Almacena los detalles de dirección de los clientes con historial.
- **Esquema**:
  - **ClienteHk**: (VARCHAR, PK) Hash key del cliente (referencia a hub_cliente).
  - **Municipio**: (VARCHAR) Municipio.
  - **MunicipioIndec**: (VARCHAR) Código INDEC del municipio.
  - **Provincia**: (VARCHAR) Provincia.
  - **Localidad**: (VARCHAR) Localidad.
  - **Partido**: (VARCHAR) Partido.
  - **Latitud**: (VARCHAR) Latitud.
  - **Longitud**: (VARCHAR) Longitud.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_cliente_direccion_fecha_carga

#### **sat_sector_empleado_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles del Sector del Empleado
- **Descripción**: Almacena los detalles de los sectores de empleados con historial.
- **Esquema**:
  - **SectorHk**: (VARCHAR, PK) Hash key del sector (referencia a hub_tipo_sector_empleado).
  - **Sector**: (VARCHAR) Nombre del sector.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_sector_empleado_detalle_fecha_carga

#### **sat_venta_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles de la Venta
- **Descripción**: Almacena los detalles de las ventas con historial.
- **Esquema**:
  - **VentaHk**: (VARCHAR, PK) Hash key de la venta (referencia a hub_venta).
  - **Precio**: (DECIMAL) Precio de venta.
  - **Cantidad**: (SMALLINT) Cantidad vendida.
  - **Compra_Total**: (DECIMAL) Total de la venta.
  - **Cant_Dias_Entrega**: (SMALLINT) Cantidad de días para entrega.
  - **Outlier**: (BIT) Indicador de outlier.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_venta_detalle_fecha_carga

#### **sat_producto_detalle_limpieza**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles específicos de Productos de Limpieza
- **Descripción**: Almacena los detalles de productos de limpieza con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **Cantidad**: (SMALLINT) Cantidad.
  - **Unidad_Medida**: (VARCHAR) Unidad de medida.
  - **Para_Componentes**: (BIT) Indicador si es para componentes.
  - **Para_LCD**: (BIT) Indicador si es para LCD.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_limpieza_fecha_carga

#### **sat_producto_detalle_disco_duro**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles específicos de Disco Duro
- **Descripción**: Almacena los detalles técnicos de los discos duros con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **TipoAlmacenamiento**: (VARCHAR) Tipo de almacenamiento.
  - **Capacidad**: (INTEGER) Capacidad.
  - **Unidad_Capacidad**: (VARCHAR) Unidad de capacidad.
  - **Estandar**: (VARCHAR) Estandar.
  - **Rotacion_Disco**: (SMALLINT) Rotación del disco.
  - **Velocidad_Escritura_MBs**: (INTEGER) Velocidad de escritura en MB/s.
  - **Velocidad_Lectura_MBs**: (INTEGER) Velocidad de lectura en MB/s.
  - **Formato_Pulgadas**: (REAL) Formato en pulgadas.
  - **Cache_MB**: (INTEGER) Cache en MB.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_disco_duro_fecha_carga

#### **sat_proveedor_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles del Proveedor
- **Descripción**: Almacena los detalles generales de los proveedores con historial.
- **Esquema**:
  - **ProveedorHk**: (VARCHAR, PK) Hash key del proveedor (referencia a hub_proveedor).
  - **Nombre**: (VARCHAR) Nombre del proveedor.
  - **Tipo_Sociedad**: (VARCHAR) Tipo de sociedad.
  - **Descartado**: (BIT) Indicador si el proveedor fue descartado.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_proveedor_detalle_fecha_carga

#### **sat_tipo_gasto_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles del Tipo de Gasto
- **Descripción**: Almacena los detalles de los tipos de gasto con historial.
- **Esquema**:
  - **TipoGastoHk**: (VARCHAR, PK) Hash key del tipo de gasto (referencia a hub_tipo_gasto).
  - **Descripcion**: (VARCHAR) Descripción del tipo de gasto.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_tipo_gasto_detalle_fecha_carga

#### **sat_cargo_empleado_detalle**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles del Cargo del Empleado
- **Descripción**: Almacena los detalles de los cargos de empleados con historial.
- **Esquema**:
  - **CargoHk**: (VARCHAR, PK) Hash key del cargo (referencia a hub_tipo_cargo_empleado).
  - **Cargo**: (VARCHAR) Nombre del cargo.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_cargo_empleado_detalle_fecha_carga

#### **sat_producto_detalle_transporte**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles específicos de Productos de Transporte
- **Descripción**: Almacena los detalles de productos de transporte con historial.
- **Esquema**:
  - **ProductoHk**: (VARCHAR, PK) Hash key del producto (referencia a hub_producto).
  - **TipoBolso**: (VARCHAR) Tipo de bolso.
  - **Es_Para**: (VARCHAR) Indicador para qué es el producto.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_producto_transporte_fecha_carga

#### **sat_empleado_sucursal_detalle_link**
- **Estructura**: Satellite.
- **Tipo Estructura**: Detalles del Link Empleado-Sucursal
- **Descripción**: Almacena los detalles de la relación entre empleado y sucursal (como salario) con historial.
- **Esquema**:
  - **LinkEmpSucHk**: (VARCHAR, PK) Hash key del link (referencia a link_empleado_sucursal).
  - **Salario**: (DECIMAL) Salario del empleado en la sucursal.
  - **Moneda**: (VARCHAR) Moneda del salario.
  - **Tipo_Contrato**: (VARCHAR) Tipo de contrato.
- **Index**:
  - **Fecha_Carga**: Índice para consultas por fecha de carga.
    - **Nombre**: idx_sat_emp_suc_detalle_fecha_carga

## **Usuarios**

> [!WARNING]
> Dado que estamos en un proyecto las credenciales estarán visibles para facilitar la documentación.
> En un entorno real esto NO SE REALIZARÍA de esta forma.

### **nifi**
- **Credenciales**:
    - **rol**: "nifi".
    - **contraseña**: "Postgresql_p4ssw0rd_n1f1!".
- **Objetivo**: Usuario encargado de permitir la canalización de datos desde Apache NiFi al EDW.
- **Privilegios**:
    - **Conexión BD**: proyecto_matias_alvarez.
    - **Schema**: public, EDW.
    - **Acciones**: SELECT, INSERT, CONNECT.
    - **Tablas**: ALL.
- **Estado**: Activo.

### **visualizacion**
- **Credenciales**:
    - **rol**: "visualizacion".
    - **contraseña**: "visualizacion_p4ssw0rd!".
- **Objetivo**: Usuario para ser utilizado en servicios de dashboard y visualización.
- **Privilegios**:
    - **Conexión BD**: proyecto_matias_alvarez.
    - **Schema**: public
    - **Acciones**: SELECT
    - **Tablas**: ALL.
- **Estado**: Activo.

## **Funciones**

### **fn_generar_hash_dinamico**
- **Descripción**: Genera un hash SHA256 basado en los atributos o clave de negocio.
- **Parámetros**: 
    - **nombre_tabla**: (TEXT) Nombre de la estructura (hub, satellite o link).
    - **clave_negocio**: (TEXT) Cadena utilizada para calcular el hash. Puede ser simple (un ID, por ejemplo) o si se utiliza para calcular el HashDiff debe pasarse los atributos concatenados de la siguiente forma: "val_atr_1|val_atr_2|val_atr_n". 

> [!IMPORTANT]  
> Es importante que si va a usarse para calcular el HashDiff los atributos concatenados no tengan los atributos de metadata (Sistema_Fuente, Fecha_Carga y HashDiff).


<!-- <p align="center"> <img src="./.images/ejemplo_generar_hash.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/Z6LQyqFS/ejemplo-generar-hash.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/Z6LQyqFS/ejemplo-generar-hash.png)
