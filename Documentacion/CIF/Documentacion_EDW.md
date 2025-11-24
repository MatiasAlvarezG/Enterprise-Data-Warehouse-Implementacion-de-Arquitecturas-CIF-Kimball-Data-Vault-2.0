# **Documentación de Tablas del EDW (Arquitectura CIF)**

## Tabla De Contenido
- [**Diseño De La Documentación**](#diseño-de-la-documentación)
    - [**Nomenclatura**](#nomenclatura-utilizada)
        - [**Tablas**](#tablas)
        - [**Otros**](#otros)
    - [**Esquema**](#esquema)
        - [**Para Tablas**](#para-tablas)
        - [**Para Vistas**](#para-vistas)

- [**Tablas**](#tablas)
    - [**Entidades Fuertes**](#entidades-fuertes)
        - [**Cliente**](#cliente)
        - [**Producto**](#producto)
        - [**Sucursal**](#sucursal)
        - [**Empleado**](#empleado)
        - [**Proveedor**](#proveedor)

    - [**Entidades Débiles**](#entidades-débiles)
        - [**ubicacion_entidad**](#ubicacion_entidad)

    - [**Hechos**](#hechos)
        - [**Venta**](#venta)
        - [**Compra**](#compra)
        - [**Gasto**](#gasto)

    - [**Subclases**](#subclases)
        - [**producto_motherboards**](#producto_motherboards)
        - [**producto_fuente_de_poder**](#producto_fuente_de_poder)
        - [**producto_memoria**](#producto_memoria)
        - [**producto_disco_duro**](#producto_disco_duro)
        - [**producto_lector_optico**](#producto_lector_optico)
        - [**producto_impresoras**](#producto_impresoras)
        - [**producto_impresora_insumos**](#producto_impresora_insumos)
        - [**producto_gabinete**](#producto_gabinete)
        - [**producto_transporte**](#producto_transporte)
        - [**producto_protector**](#producto_protector)
        - [**producto_apoya_muñeca**](#producto_apoya_muñeca)
        - [**producto_limpieza**](#producto_limpieza)
        - [**producto_pad**](#producto_pad)
        - [**producto_parlante**](#producto_parlante)
        - [**producto_soporte**](#producto_soporte)
        - [**producto_generico**](#producto_generico)
        - [**producto_bases**](#producto_bases)

    - [**Catálogos**](#catálogo)
        - [**tipo_componente**](#tipo_componente)
        - [**tipo_provincia**](#tipo_provincia)
        - [**tipo_partido**](#tipo_partido)
        - [**tipo_municipio**](#tipo_municipio)
        - [**tipo_municipio_indec**](#tipo_municipio_indec)
        - [**tipo_localidad**](#tipo_localidad)
        - [**tipo_producto**](#tipo_producto)
        - [**tipo_marca**](#tipo_marca)
        - [**tipo_color**](#tipo_color)
        - [**tipo_almacenamiento**](#tipo_almacenamiento)
        - [**tipo_impresoras**](#tipo_impresoras)
        - [**tipo_formato_gabinetes**](#tipo_formato_gabinetes)
        - [**tipo_socket**](#tipo_socket)
        - [**tipo_chipset**](#tipo_chipset)
        - [**tipo_certificacion_80_plus**](#tipo_certificacion_80_plus)
        - [**tipo_velocidad_ram**](#tipo_velocidad_ram)
        - [**tipo_bolsos**](#tipo_bolsos)
        - [**tipo_protector**](#tipo_protector)
        - [**tipo_dispositivo_informatico**](#tipo_dispositivo_informatico)
        - [**tipo_grabacion_disco_optico**](#tipo_grabacion_disco_optico)
        - [**tipo_sociedad_empresa**](#tipo_sociedad_empresa)
        - [**tipo_canal_venta**](#tipo_canal_venta)
        - [**tipo_escritura_disco_optico**](#tipo_escritura_disco_optico)
        - [**tipo_cargo_empleado**](#tipo_cargo_empleado)
        - [**tipo_estandar**](#tipo_estandar)
        - [**tipo_familia_graficos**](#tipo_familia_graficos)
        - [**tipo_gasto**](#tipo_gasto)
        - [**tipo_onboard**](#tipo_onboard)
        - [**tipo_modelo_base**](#tipo_modelo_base)
        - [**tipo_disco_optico**](#tipo_disco_optico)
        - [**tipo_variante_modelo**](#tipo_variante_modelo)
        - [**tipo_modelos_gpu**](#tipo_modelos_gpu)
        - [**tipo_sector_empleado**](#tipo_sector_empleado)
        - [**tipo_velocidad_escritura_lector_optico**](#tipo_velocidad_escritura_lector_optico)
        - [**tipo_fecha**](#tipo_fecha)

    - [**Relaciones/Puente**](#relaciónpuente)
        - [**relacion_producto_color**](#relacion_producto_color)
        - [**relacion_producto_marca_modelo**](#relacion_producto_marca_modelo)
        - [**relacion_modelo_variante**](#relacion_modelo_variante)
        - [**relacion_lector_optico_caracteristica_rw**](#relacion_lector_optico_caracteristica_rw)
        - [**relacion_conjunto_producto**](#relacion_conjunto_producto)
        - [**relacion_memoria_velocidad**](#relacion_memoria_velocidad)
        - [**relacion_gpu_modelo_familia**](#relacion_gpu_modelo_familia)

    - [**Auditoría**](#auditoría)
        - [**auditoria_correccion_ids**](#auditoria_correccion_ids)
        - [**auditoria_relacion_correlaciones**](#auditoria_relacion_correlaciones)
        - [**auditoria_control_calidad**](#auditoria_control_calidad)

    - [**Histórica**](#histórica)
        - [**historico_cambios**](#historico_cambios)

    - [**Soporte Cargas Incrementales**](#soporte-cargas-incrementales)
        - [**control_cargas**](#control_cargas)
        - [**dependencias_carga**](#dependencias_carga)

- [**Usuarios**](#usuarios)
    - [**nifi**](#nifi)
    - [**visualizacion**](#visualizacion)
    
- [**Funciones**](#funciones)
    - [**fn_generar_clave_hash**](#fn_generar_clave_hash)

- [**Vistas**](#vistas)
    - [**Ventas Consolidadas**](#ventas-consolidadas)
    - [**Rentabilidad Productos**](#rentabilidad-productos)
    - [**Clientes Históricos**](#clientes-históricos)
    - [**Análisis de Proveedores**](#análisis-de-proveedores)

- [**Consultar Datos Desnormalizados**](#consultar-datos-desnormalizados)
    - [**Hechos**](#hechos-1)
        - [**Ventas**](#ventas)
        - [**Compras a Proveedores**](#compras-a-proveedores)
        - [**Gastos**](#gastos)
    - [**Entidades Fuertes**](#entidades-fuertes-1)
        - [**Proveedor**](#proveedor-1)
        - [**Sucursal**](#sucursal-1)
        - [**Empleados**](#empleados)
        - [**Productos**](#productos)
            - [**Motherboards**](#placas-madre)
            - [**Fuentes de Poder**](#fuentes-de-poder)
            - [**Memorias RAM**](#memorias-ram)
            - [**Discos Duros**](#discos-duros)
            - [**Lectores Ópticos**](#lectores-ópticos)
            - [**Gabinetes**](#gabinetes)
            - [**Genéricos**](#genéricos)
            - [**Impresoras**](#impresoras)
            - [**Insumos para Impresoras**](#insumos-para-impresoras)
            - [**De Transporte**](#de-transporte)
            - [**Protectores**](#protectores)
            - [**Apoya Muñecas**](#apoya-muñecas)
            - [**De Limpieza**](#de-limpieza)
            - [**Mouse Pads**](#mouse-pads)
            - [**Parlantes**](#parlantes)
            - [**Soportes**](#soportes)
            - [**Bases Ajustables**](#bases-ajustables)
        - [**GPU y Gráficos**](#gpu-y-gráficos)
        - [**Entidades Débiles**](#entidades-débiles)
            - [**Ubicaciones de Entidades**](#ubicaciones-de-entidades)
        - [**Auditoría y Control**](#auditoría-y-control)
        - [**Cargas Incrementales**](#cargas-incrementales)


## **Diseño De La Documentación**
Para simplificar la documentación se define un conjunto de reglas de nomenclatura y esquemas a utilizar para explicar todas las tablas.

### **Nomenclatura utilizada**

#### Tablas
Se utilizan nombres descriptivos sin abreviaturas ambiguas, siguiendo el estándar de Bill Inmon para modelos 3NF en arquitecturas CIF:
- **Entidades Fuertes**: Nombre simple en singular (por ejemplo: cliente, producto).
- **Hechos**: Prefijo "hecho_"{nombre} (por ejemplo: hecho_venta).
- **Subclases**: Prefijo de entidad_padre_{especialización} (por ejemplo: producto_motherboard).
- **Catálogos**: Prefijo "tipo_"{dominio} (tpor ejemplo: tipo_producto).
- **Relaciones**: Prefijo "relacion_"{entidad-rel1_entidad-rel2_...} (por ejemplo: relacion_producto_color).
- **Auditoría**: Prefijo "auditoria_"{nombre} (por ejemplo: auditoria_correccion_ids).
- **Históricas**: Prefijo "historico_"{nombre} (por ejemplo: historico_cambios)

#### Otros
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
- **"Tipo Tabla"**: Especifica a que tipo de tabla pertenece.
- **"Descripción"**: Describe la función de la tabla.
- **"Esquema"**: Describe las columnas de forma ordenada junto a su tipo de datos y referencias en caso de existir.
- **"Dependencias"**: Nombra todas las tablas de la cual depende.
- **"Relacionada con"**: Nombra a todas las tablas con las que existe una relación.
- **"Reglas"**: En algunos casos se especifican ciertas reglas de algunos de los campos de las tablas.
- **"Index"**: Especifica los índices que contiene la tabla.


> [!NOTE]   
> (1) Los nombres de aquellas tablas que llevan tilde/acento no serán incluidas en la misma. Se hace la aclaración para evitar malentendidos.  
> (2)  Para evitar redundancias hay cierto tipo de columnas en las tablas que voy a ignorar al momento de explicar su esquema:   
> - **Todas las tablas (excepto aquellas para Soporte Carga Incremental)**:   
>   - **Metadata**:   
>     - **Sistema_Fuente**: (VARCHAR) Describe de qué sistema fuente vienen los datos. Para nuestro caso siempre será MySQL.   
>     - **FechaCreacion**: (DATE) Describe cuando se creó el registro.   
>   
> - **Entidades Fuerte y Débiles**:
>   - **Control de cambio**
>       - **FechaModificacion**: (DATE) Describe si fue modificado. NULL significa que no.
>       - **Vigente**: (BIT) Describe si es la versión actual/última.
>
> - **Entidades Fuerte y de Hechos** tendrán la columna:
>   - **Hash**:
>       - **HashVal**: (VARCHAR) Almacena el hash del registro para facilitar la carga incremental.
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

## Tablas

### **Entidades Fuertes**

### **cliente**
- **Tipo Tabla y Entidad**: Entidad Fuerte.
- **Descripción**: Almacena información básica de clientes (nombre, apellido, año de nacimiento).
- **Esquema**:
    - **IdCliente**: (PK, INT) Identificador único.
    - **Nombre_1**: (VARCHAR) Primer nombre.
    - **Nombre_2**: (VARCHAR) Segundo nombre.
    - **Apellido_1**: (VARCHAR) Primer Apellido.
    - **Apellido_2**: (VARCHAR) Segundo Apellido.
    - **Año_Aprox_Nacimiento**: (INT) Año estimado de nacimiento.
    - **Descartado**: (BOOLEAN) Indica si el cliente está inactivo.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**venta**](#venta)
    - [**ubicacion_entidad**](#ubicacion_entidad)
- **Index**:
    - **Año_Aprox_Nacimiento**: (BTREE) Para búsquedas por rango de edad.
    - **Descartado**: (BTREE) Para filtrar clientes activos/inactivos.

---

### **producto**
- **Tipo Tabla y Entidad**: Entidad Fuerte.
- **Descripción**: Maestro de productos con precios y categorías.
- **Esquema**:
    - **IdProducto**: (PK, INT) Identificador único del producto.
    - **IdTipoProducto**: (FK, INT) Tipo de Producto.
    - **IdComponente**: (FK, INT) Tipo de Componente.
    - **Precio**: (DECIMAL) Precio unitario.
    - **Descartado**: (BOOLEAN) Indica si el producto está descartado.
- **Dependencias**:
    - [**tipo_producto**](#tipo_producto)
    - [**tipo_componente**](#tipo_componente)
- **Relacionada con**:
    - [**Todas las Subclases de producto**](#subclases)
    - [**venta**](#venta)
    - [**compra**](#compra)
    - [**relacion_producto_color**](#relacion_producto_color)
    - [**relacion_conjunto_producto**](#relacion_conjunto_producto)
- **Index**:
    - **IdTipoProducto**: (BTREE) Para búsquedas por tipo de producto.
    - **IdComponente**: (BTREE) Para búsquedas por componente.
    - **Precio**: (BTREE) Para consultas por rango de precios.
    - **Descartado**: (BTREE) Para filtrar productos activos/inactivos.

---

### **sucursal**
- **Tipo Tabla y Entidad**: Entidad Fuerte.
- **Descripción**: Almacena información de sucursales físicas o virtuales de la empresa.
- **Esquema**:
    - **IdSucursal**: (PK, INT) Identificador único.
    - **Sucursal**: (VARCHAR) Nombre descriptivo.
    - **Numero_Sucursal**: (INT) Número identificador.
    - **Descartado**: (BOOLEAN) Indica si la sucursal está inactiva.
- **Dependencias**: Ninguna.
- **Relacionada con**:
    - [**venta**](#venta)
    - [**gasto**](#gasto)
    - [**ubicacion_entidad**](#ubicacion_entidad)
    - [**empleado**](#empleado)
- **Index**:
    - **Numero_Sucursal**: (BTREE) Para búsquedas por número de sucursal.
    - **Descartado**: (BTREE) Para filtrar sucursales activas/inactivas.

---

### **empleado**
- **Tipo Tabla y Entidad**: Entidad Fuerte.
- **Descripción**: Registra datos de empleados, incluyendo su rol y ubicación.
- **Esquema**:
    - **IdEmpleado**: (PK, INT) Identificador único.
    - **Apellido**: (VARCHAR) Apellido.
    - **Nombre**: (VARCHAR) Primer nombre.
    - **IdSucursal**: (FK, INT) Sucursal asignada.
    - **IdSector**: (FK, INT) Sector asignado.
    - **IdCargo**: (FK, INT) Referencia a tipo_cargo_empleado.
    - **Salario**: (DECIMAL) Salario mensual.
    - **Descartado**: (BOOLEAN) El registro del empleado fue descartado.
    - **Activo**: (BOOLEAN) El empleado sigue activo.
- **Dependencias**:
    - [**sucursal**](#sucursal)
    - [**tipo_cargo_empleado**](#tipo_cargo_empleado)
    - [**tipo_sector_empleado**](#tipo_sector_empleado)
- **Relacionada con**:
    - [**venta**](#venta)
- **Index**:
    - **IdSucursal**: (BTREE) Para búsquedas por sucursal.
    - **IdSector**: (BTREE) Para búsquedas por sector.
    - **IdCargo**: (BTREE) Para búsquedas por cargo.
    - **Activo**: (BTREE) Para filtrar empleados activos/inactivos.
    - **Descartado**: (BTREE) Para filtrar registros válidos/descartados.

---

### **proveedor**
- **Tipo Tabla y Entidad**: Entidad Fuerte.
- **Descripción**: Proveedores de productos o servicios.
- **Esquema**:
    - **IdProveedor**: (PK, INT) Identificador único.
    - **IdSociedad**: (FK, INT) Tipo de sociedad.
    - **Nombre**: (VARCHAR) Nombre del proveedor.
    - **Descartado**: (BOOLEAN) Indica si el proveedor está inactivo.
- **Dependencias**:
    - [**tipo_sociedad_empresa**](#tipo_sociedad_empresa)
- **Relacionada con**:
    - [**compra**](#compra)
    - [**ubicacion_entidad**](#ubicacion_entidad)
- **Index**:
    - **IdSociedad**: (BTREE) Para búsquedas por tipo de sociedad.
    - **Descartado**: (BTREE) Para filtrar proveedores activos/inactivos.

---
## **Entidades Débiles**
---
### **ubicacion_entidad**
- **Tipo Tabla y Entidad**: Entidad Débil.
- **Descripción**: Ubicaciones exactas de las distintas entidades (cliente, proveedores, etc).
- **Esquema**:
    - **IdPrincipalEntidad**: (PK, INT) Id principal de la entidad.
    - **Nombre_Entidad**: (PK, VARCHAR) Nombre de la entidad.
    - **IdProvincia**: (FK, INT) Id de la provincia al que pertenece.
    - **IdPartido**: (FK, INT) Id del Partido al que pertenece.
    - **IdMunicipio**: (FK, INT) Id del Municipio al que pertenece.
    - **IdMunicipioIndec**: (FK, INT) Id del MunicipioIndec al que pertenece.
    - **IdLocalidad**: (FK, BIGINT) Id de la Localidad a la que pertenece.
    - **Latitud**: (VARCHAR) Latitud de la entidad.
    - **Longitud**: (VARCHAR) Longitud de la entidad.
    - **Direccion**: (VARCHAR) Dirección de la entidad.
    - **Numero**: (INT) Número de la dirección.
- **Dependencias**:
    - [**tipo_provincia**](#tipo_provincia)
    - [**tipo_partido**](#tipo_partido)
    - [**tipo_municipio**](#tipo_municipio)
    - [**tipo_municipio_indec**](#tipo_municipio_indec)
    - [**tipo_localidad**](#tipo_localidad)
- **Relacionada con**:
    - [**cliente**](#cliente)
    - [**proveedor**](#proveedor)
    - [**sucursal**](#sucursal)
- **Index**:
    - **Nombre_Entidad**: (BTREE) Para búsquedas por tipo de entidad.
    - **IdProvincia**: (BTREE) Para búsquedas por provincia.
    - **IdPartido**: (BTREE) Para búsquedas por partido.
    - **IdMunicipio**: (BTREE) Para búsquedas por municipio.
    - **IdMunicipioIndec**: (BTREE) Para búsquedas por municipio INDEC.
    - **IdLocalidad**: (BTREE) Para búsquedas por localidad.
    - **(Latitud, Longitud)**: (BTREE) Para búsquedas geográficas.

---
## **Hechos**
---

### **venta**
- **Tipo Tabla y Entidad**: Hecho
- **Descripción**: Registra transacciones de ventas.
- **Esquema**:
    - **IdVenta**: (PK, INT) Identificador único.
    - **IdFecha_Venta**: (FK, INT) Referencia a tipo_fecha.
    - **IdFecha_Entrega**: (FK, INT) Referencia a tipo_fecha.
    - **IdCanal**: (FK, INT) Referencia a tipo_canal_venta.
    - **IdCliente**: (FK, INT) Referencia a Cliente.
    - **IdSucursal**: (FK, INT) Referencia a Sucursal.
    - **IdEmpleado**: (FK, INT) Referencia a Empleado.
    - **IdProducto**: (FK, INT) Referencia a producto.
    - **Precio**: (DECIMAL) Precio del Producto.
    - **Cantidad**: (INT) Unidades compradas.
    - **Outlier**: (BOOLEAN) Si el precio es o fue Outlier.
- **Dependencias**:
    - [**tipo_fecha**](#tipo_fecha)
    - [**producto**](#producto)
    - [**cliente**](#cliente)
    - [**tipo_canal_venta**](#tipo_canal_venta)
    - [**sucursal**](#sucursal)
    - [**empleado**](#empleado)
- **Relacionada con**:
    - **Ninguno**
- **Index**:
    - **IdFecha_Venta**: (BTREE) Para consultas por fecha de venta.
    - **IdCliente**: (BTREE) Para consultas por cliente.
    - **IdSucursal**: (BTREE) Para consultas por sucursal.
    - **IdEmpleado**: (BTREE) Para consultas por empleado.
    - **IdProducto**: (BTREE) Para consultas por producto.
    - **Outlier**: (BTREE) Para filtrar outliers.

---

### **compra**
- **Tipo Tabla y Entidad**: Hecho
- **Descripción**: Registra compras a proveedores.
- **Esquema**:
    - **IdCompra**: (PK, INT) Identificador único.
    - **IdFecha**: (FK, INT) Referencia a tipo_fecha
    - **IdProducto**: (FK, INT) Referencia a producto.
    - **IdProveedor**: (FK, INT) Referencia a proveedor.
    - **Cantidad**: (INT) Unidades compradas.
    - **Precio**: (DECIMAL) Precio del Producto.
    - **Outlier**: (BOOLEAN) Si el precio es o fue Outlier.
- **Dependencias**:
    - [**tipo_fecha**](#tipo_fecha)
    - [**producto**](#producto)
    - [**proveedor**](#proveedor)
- **Relacionada con**:
    - **Ninguno**
- **Index**:
    - **IdFecha**: (BTREE) Para consultas por fecha.
    - **IdProducto**: (BTREE) Para consultas por producto.
    - **IdProveedor**: (BTREE) Para consultas por proveedor.
    - **Outlier**: (BTREE) Para filtrar outliers.

---

### **gasto**
- **Tipo Tabla y Entidad**: Hecho
- **Descripción**: Gastos operativos (alquiler, servicios, etc.).
- **Esquema**:
    - **IdGasto**: (PK, INT) Identificador único.
    - **IdFecha**: (FK, INT) Referencia a tipo_fecha
    - **IdSucursal**: (FK, INT) Referencia a sucursal.
    - **IdTipoGasto**: (FK, INT) Referencia a tipo_gasto.
    - **Monto**: (DECIMAL) Valor del gasto.
    - **Outlier**: (BOOLEAN) Si el monto es o fue Outlier.
- **Dependencias**:
    - [**sucursal**](#sucursal)
    - [**tipo_gasto**](#tipo_gasto)
    - [**tipo_fecha**](#tipo_fecha)
- **Relacionada con**:
    - [**tipo_fecha**](#tipo_fecha)
- **Index**:
    - **IdFecha**: (BTREE) Para consultas por fecha.
    - **IdSucursal**: (BTREE) Para consultas por sucursal.
    - **IdTipoGasto**: (BTREE) Para consultas por tipo de gasto.
    - **Outlier**: (BTREE) Para filtrar outliers.

---

## **Subclases**
Las tablas de jerarquía para nuestro caso serán solo para Productos.

### **producto_motherboards**
- **Tipo Tabla y Entidad**: Subclase (Especialización de producto).
- **Descripción**: Especificaciones técnicas de placas madre.
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **IdSocket**: (FK, INT) Referencia a tipo_socket.
    - **IdChipset**: (FK, INT) Referencia a tipo_chipset.
    - **IdEstandarMemoriaRAM**: (FK, INT) Referencia a tipo_estandar.
    - **MemoriaMaxGB**: (INT) Cantidad máxima de memoria RAM soportada.
    - **MemoriaVelocidadMAXMHz**: (INT) Velocidad máxima soportada.
    - **Memoria_OC**: (BOOL) Si la velocidad MAX es solo con OC.
    - **IdGraficoOnboard**: (FK, INT) Referencia a tipo_onboard.
    - **IdEstandarCanalAudio**: (FK, INT) Referencia a tipo_estandar.
    - **CantidadPuertosLAN**: (INT) Cantidad de puertos LAN.
    - **SoportaBlueTooth**: (BOOL) Si soporta bluetooth.
    - **IdEstandarAlmacenamiento**: (FK, INT) Referencia a tipo_estandar.
    - **CantidadPuertosAlmacenamiento**: (INT) Cantidad de conectores SATA/SATA3/ATA.
    - **CantidadUSB_2_0**: (INT) Cantidad de conectores USB 2.0.
    - **CantidadUSB_3_0**: (INT) Cantidad de conectores USB 3.0.
    - **CantidadUSB_3_1**: (INT) Cantidad de conectores USB 3.1.
    - **CantidadHDMI**: (INT) Cantidad de conectores HDMI.
    - **CantidadVGA**: (INT) Cantidad de conectores VGA.
    - **CantidadDisplayPort**: (INT) Cantidad de conectores DisplayPort.
    - **CantidadDVI**: (INT) Cantidad de conectores DVI.
    - **IdFormato** (FK, INT) Referencia a tipo_formato_gabinetes.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_socket**](#tipo_socket)
    - [**tipo_chipset**](#tipo_chipset)
    - [**tipo_formato_gabinetes**](#tipo_formato_gabinetes)
    - [**tipo_estandar**](#tipo_estandar)
    - [**tipo_onboard**](#tipo_onboard)
- **Relacionada con**:
    - [**tipo_onboard**](#tipo_onboard) (gráficos integrados)
- **Index**:
    - **IdSocket**: (BTREE) Para búsquedas por tipo de socket.
    - **IdChipset**: (BTREE) Para búsquedas por chipset.
    - **IdFormato**: (BTREE) Para búsquedas por formato de gabinete.

---

### **producto_fuente_de_poder**
- **Tipo Tabla y Entidad**: Subclase.
- **Descripción**: Fuentes de alimentación (PSU).
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **Potencia_Total**: (INT) Watts totales.
    - **Potencia_Combinada_W_3V**: (INT) Potencia en 3V.
    - **Potencia_Combinada_W_12V_POS**: (INT) Potencia en 12V+.
    - **Potencia_Combinada_W_5V**: (INT) Potencia en 5V.
    - **Potencia_Combinada_W_12V_NEG**: (INT) Potencia en 12V-.
    - **Amperaje_3V**: (INT) Amperaje en 3V.
    - **Amperaje_12V_POS**: (INT) Amperaje en 12V+.
    - **Amperaje_12V_NEG**: (REAL) Amperaje en 5V.
    - **Amperaje_5V**: (INT) Amperaje en 12V-.
    - **Dimensiones**: (VARCHAR) Dimensiones de la Fuente.
    - **Es_Modular**: (BOOL) Si es modular.
    - **Peso_KG**: (REAL) Peso en KG.
    - **Cantidad_Conectores_MotherBoard**: (INT) Cantidad de conectores 24+4.
    - **Cantidad_Conectores_CPU**: (INT) Cantidad de conectores para CPU.
    - **Cantidad_Conectores_SATA**: (INT) Cantidad de conectores SATA.
    - **Cantidad_Conectores_Molex**: (INT) Cantidad de conectores Molex.
    - **Cantidad_Conectores_Floppy**: (INT) Cantidad de conectores Floppy.
    - **Ventilador**: (VARCHAR) Tamaño del ventilador.
    - **Tiene_Certificacion**: (BOOL) Si tiene certificados.
    - **IdCertificacion** (FK, INT) Referencia a tipo_certificacion_80_plus.
    - **IdFormato**: (FK, INT) Tipo de formato de la fuente.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_certificacion_80_plus**](#tipo_certificacion_80_plus)
    - [**tipo_formato_gabinetes**](#tipo_formato_gabinetes)
- **Relacionada con**:
    - [**relacion_conjunto_producto**](#relacion_conjunto_producto) (gabinetes con fuente incluida).
- **Index**:
    - **Potencia_Total**: (BTREE) Para búsquedas por rango de potencia.
    - **IdCertificacion**: (BTREE) Para búsquedas por certificación.
    - **IdFormato**: (BTREE) Para búsquedas por formato.

---

### **producto_memoria**
- **Tipo Tabla y Entidad**: Subclase.
- **Descripción**: Memorias RAM, USB, o tarjetas SD.
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **IdTipoMemoria**: (FK, INT) Referencia a tipo_almacenamiento.
    - **IdEstandar**: (FK, INT) Referencia a tipo_estandar.
    - **Capacidad**: (VARCHAR) Capacidad del producto.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_estandar**](#tipo_estandar)
    - [**tipo_almacenamiento**](#tipo_almacenamiento)
- **Relacionada con**:
    - [**relacion_memoria_velocidad**](#relacion_memoria_velocidad)
- **Index**:
    - **IdTipoMemoria**: (BTREE) Para búsquedas por tipo de memoria.
    - **IdEstandar**: (BTREE) Para búsquedas por estándar.

---

### **producto_disco_duro**
- **Tipo Tabla y Entidad**: Subclase.
- **Descripción**: Discos duros (HDD/SSD).
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **IdTipoAlmacenamiento**: (FK, INT) Referencia a tipo_almacenamiento.
    - **Capacidad_GB**: (INT) Capacidad en gigabytes.
    - **IdEstandar**: (FK, INT) Referencia a tipo_estandar.
    - **Rotacion_Disco**: (INT) RPM del Disco (0 si es SSD).
    - **Velocidad_Escritura_MBs**: (INT) Velocidad de escritura.
    - **Velocidad_Lectura_MBs**: (INT) Velocidad de lectura.
    - **Formato_Pulgadas**: (REAL) Formato en pulgadas.
    - **Cache_MB**: (INT) Cache del disco duro en MB.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_estandar**](#tipo_estandar)
    - [**tipo_almacenamiento**](#tipo_almacenamiento)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **IdTipoAlmacenamiento**: (BTREE) Para búsquedas por tipo de almacenamiento.
    - **Capacidad_GB**: (BTREE) Para búsquedas por capacidad.
    - **Rotacion_Disco**: (BTREE) Para diferenciar HDD/SSD.

---

### **producto_lector_optico**
- **Tipo Tabla y Entidad**: Subclase.
- **Descripción**: Lectores/grabadores de CD/DVD/Blu-ray.
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **IdCaracteristicaLectora**: (FK, INT) Vinculado a tipo_grabacion_disco_optico.
    - **IdVelocidadEscritura**: (FK, INT) Referencia a tipo_velocidad_escritura_lector_optico.
    - **IdTipoInterfaz**: (FK, INT) Referencia a tipo_estandar.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_estandar**](#tipo_estandar)
    - [**tipo_velocidad_escritura_lector_optico**](#tipo_velocidad_escritura_lector_optico)
    - [**tipo_grabacion_disco_optico**](#tipo_grabacion_disco_optico)
- **Relacionada con**:
    - [**relacion_lector_optico_caracteristica_rw**](#relacion_lector_optico_caracteristica_rw) (explica que discos opt puede leer y escribir)
- **Index**:
    - **IdCaracteristicaLectora**: (BTREE) Para búsquedas por características de lectura.
    - **IdVelocidadEscritura**: (BTREE) Para búsquedas por velocidad de escritura.
    - **IdTipoInterfaz**: (BTREE) Para búsquedas por tipo de interfaz.

---

### **producto_impresoras**
- **Tipo Tabla y Entidad**: Subclase.
- **Descripción**: Impresoras (inyección, láser, etc.).
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **IdTipoImpresora**: (FK, INT) Referencia a tipo_impresoras.
    - **Fecha_Lanzamiento**: (DATE) Fecha de lanzamiento.
    - **Es_Color** (BOOLEAN) Soporte para color.
    - **Es_multifuncion**: (BOOL) Si es multifunción.
    - **Peso_KG**: (INT) Peso de la impresora.
    - **Dimensiones**: (VARCHAR) Dimensiones de la impresora.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_impresoras**](#tipo_impresoras)
- **Relacionada con**:
    - [**producto_impresora_insumos**](#producto_impresora_insumos) (Especifica los componentes que son para impresoras).
- **Index**:
    - **IdTipoImpresora**: (BTREE) Para búsquedas por tipo de impresora.
    - **Es_Color**: (BTREE) Para filtrar por impresoras color/blanco y negro.
    - **Es_multifuncion**: (BTREE) Para filtrar por multifunción.

---

### **producto_impresora_insumos**
- **Tipo Tabla y Entidad**: Subclase.
- **Descripción**: Cartuchos, tóners y otros insumos.
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **IdComponente**: (FK, INT) Referencia a componentes.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_componente**](#tipo_componente)
- **Relacionada con**:
    - [**producto_impresoras**](#producto_impresoras)
- **Index**:
    - **IdComponente**: (BTREE) Para búsquedas por tipo de componente.

---

### **producto_gabinete**
- **Tipo Tabla y Entidad**: Subclase.
- **Descripción**: Gabinetes para PC.
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **IdFormato**: (FK, INT) Referencia a tipo_formato_gabinetes.
    - **Con_Fuente**: (BOOLEAN) Si incluye fuente de poder.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_formato_gabinetes**](#tipo_formato_gabinetes)
- **Relacionada con**:
    - [**relacion_conjunto_producto**](#relacion_conjunto_producto)
- **Index**:
    - **IdFormato**: (BTREE) Para búsquedas por formato de gabinete.
    - **Con_Fuente**: (BTREE) Para filtrar por gabinetes con/sin fuente.

---

### **producto_transporte**
- **Tipo Tabla y Entidad**: Subclase.
- **Descripción**: Mochilas y accesorios de transporte.
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **IdTipoBolso**: (FK, INT) Referencia a tipo_bolsos.
    - **IdDispositivo**: (FK, INT) Referencia a tipo_dispositivo_informatico.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_dispositivo_informatico**](#tipo_dispositivo_informatico)
    - [**tipo_bolsos**](#tipo_bolsos)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **IdTipoBolso**: (BTREE) Para búsquedas por tipo de bolso.
    - **IdDispositivo**: (BTREE) Para búsquedas por dispositivo compatible.

---

### **producto_protector**
- **Tipo Tabla y Entidad**: Subclase.
- **Descripción**: Fundas y protectores para dispositivos.
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **IdDispositivo**: (FK, INT) Referencia a tipo_dispositivo_informatico.
    - **IdTipoProtector**: (FK, INT) Referencia a tipo_protector.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_dispositivo_informatico**](#tipo_dispositivo_informatico)
    - [**tipo_protector**](#tipo_protector)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **IdDispositivo**: (BTREE) Para búsquedas por dispositivo compatible.
    - **IdTipoProtector**: (BTREE) Para búsquedas por tipo de protector.

---

### **producto_apoya_muñeca**
- **Tipo Tabla y Entidad**: Subclase (Producto - Ergonomía).
- **Descripción**: Componentes ergonómicos para apoyo de muñecas (ej: almohadillas para teclado).
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **Con_Gel**: (BOOLEAN) Indica si incluye gel refrigerante.
    - **Largo**: (VARCHAR) Longitud del producto.
    - **Ancho**: (VARCHAR) Anchura del producto.
    - **Altura**: (VARCHAR) Altura del producto.
- **Dependencias**:
    - [**producto**](#producto)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **Con_Gel**: (BTREE) Para filtrar por productos con/sin gel.

---

### **producto_limpieza**
- **Tipo Tabla y Entidad**: Subclase (Producto - Mantenimiento).
- **Descripción**: Productos para limpieza de dispositivos electrónicos.
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **Cantidad**: (VARCHAR) Cantidad del producto.
    - **Para_Componentes**: (BOOLEAN) Si es apto para limpiar hardware interno.
    - **Para_LCD**: (BOOLEAN) Si es apto para pantallas.
- **Dependencias**:
    - [**producto**](#producto)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **Para_Componentes**: (BTREE) Para filtrar por productos para componentes.
    - **Para_LCD**: (BTREE) Para filtrar por productos para pantallas.

---

### **producto_pad**
- **Tipo Tabla y Entidad**: Subclase (Producto - Accesorio).
- **Descripción**: Alfombrillas para mouse (mouse pads).
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **Con_Gel**: (BOOLEAN) Indica si incluye gel ergonómico.
    - **Largo**: (VARCHAR) Longitud.
    - **Ancho**: (VARCHAR) Anchura.
    - **Altura**: (VARCHAR) Grosor.
- **Dependencias**:
    - [**producto**](#producto)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **Con_Gel**: (BTREE) Para filtrar por pads con/sin gel.

---

### **producto_parlante**
- **Tipo Tabla y Entidad**: Subclase (Producto - Audio).
- **Descripción**: Parlantes y altavoces.
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **IdTipoComponente**: (VARCHAR) Vinculado a tipo_componente.
    - **Bluetooth**: (BOOLEAN) Soporte para conexión inalámbrica.
    - **Jack**: (BOOLEAN) Soporte para conexión por cable (3.5mm).
    - **Resistencia_Agua**: (BOOLEAN) Si es resistente a salpicaduras.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_componente**](#tipo_componente)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **IdTipoComponente**: (BTREE) Para búsquedas por tipo de componente.
    - **Bluetooth**: (BTREE) Para filtrar por parlantes con Bluetooth.
    - **Resistencia_Agua**: (BTREE) Para filtrar por resistencia al agua.

---

### **producto_soporte**
- **Tipo Tabla y Entidad**: Subclase (Producto - Soporte).
- **Descripción**: Soportes para dispositivos (ej: para notebooks, tablets).
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **Caracteristica**: (VARCHAR) Descripción (ej: "4En1" para soportes multifunción).
    - **Largo**: (VARCHAR) Longitud. Valor "Desconocido" si no aplica.
    - **Ancho**: (VARCHAR) Anchura.
    - **Altura**: (VARCHAR) Altura.
- **Dependencias**:
    - [**producto**](#producto)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **Ninguno**

---

### **producto_generico**
- **Tipo Tabla y Entidad**: Subclase (Producto - Varios).
- **Descripción**: Productos misceláneos (candados, luces LED, precintos).
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Vinculado a producto.
    - **IdTipoComponente**: (FK, INT) Vinculado a tipo_componente.
    - **Caracteristica**: (VARCHAR) Detalle específico (ej: "Para Notebook", "USB").
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_componente**](#tipo_componente)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **IdTipoComponente**: (BTREE) Para búsquedas por tipo de componente.

---

### **producto_bases**
- **Tipo Tabla y Entidad**: Subclase de producto
- **Descripción**: Bases ajustables para notebooks, tablets u otros dispositivos.
- **Esquema**:
    - **IdProducto (PK/FK, INT)**: Referencia a producto.
    - **IdDispositivo (FK, INT)**: Referencia a tipo_dispositivo_informatico.
    - **Largo (VARCHAR)**: Longitud (ej: "30cm").
    - **Ancho (VARCHAR)**: Anchura.
    - **Altura (VARCHAR)**: Altura.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_dispositivo_informatico**](#tipo_dispositivo_informatico)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **IdDispositivo**: (BTREE) Para búsquedas por dispositivo compatible.

---

## **Catálogo**

---
### **tipo_componente**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Categorias que se desprenden de los tipos de productos.
- **Esquema**:
    - **IdComponente**:  (PK, INT) Identificador único.
    - **Componente**: (VARCHAR) Nombre del Componente.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**producto**](#producto)
    - [**producto_impresora_insumos**](#producto_impresora_insumos)
    - [**producto_parlante**](#producto_parlante)
    - [**producto_generico**](#producto_generico)
- **Index**:
    - **Ninguno**

---
### **tipo_provincia**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Divisiones administrativas de nivel intermedio entre provincia y municipio.
- **Esquema**:
    - **IdProvincia**:  (PK, INT) Identificador único.
    - **Provincia**: (VARCHAR) Nombre de la provincia.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**tipo_partido**](#tipo_partido)
    - [**tipo_localidad**](#tipo_localidad)
    - [**ubicacion_entidad**](#ubicacion_entidad)
- **Index**:
    - **Ninguno**

---

### **tipo_partido**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Divisiones administrativas de nivel intermedio entre provincia y municipio.
- **Esquema**:
    - **IdPartido**: (PK, INT) Identificador único.
    - **IdProvincia**: (PK, INT) Referencia a tipo_provincia.
    - **Partido**: (VARCHAR) Nombre del partido/departamento.
- **Dependencias**:
    - [**tipo_provincia**](#tipo_provincia)
- **Relacionada con**:
    - [**tipo_localidad**](#tipo_localidad)
    - [**ubicacion_entidad**](#ubicacion_entidad)
- **Index**:
    - **IdProvincia**: (BTREE) Para búsquedas por provincia.

---

### **tipo_municipio**
-  **Tipo Tabla y Entidad**: Catálogo.
-  **Descripción**: Unidades administrativas locales dentro de un partido/departamento.
- **Nota**: En CABA no existe municipio y se utiliza el ID número 2: "NO_TIENE_MUNICIPIO".
- **Esquema**:
    - **IdMunicipio**: (PK, INT) Identificador único.
    - **Municipio**: (VARCHAR) Nombre común.
-  **Dependencias**:
    - **Ninguna**
-  **Relacionada con**:
    - [**tipo_localidad**](#tipo_localidad)
    - [**ubicacion_entidad**](#ubicacion_entidad)
- **Index**:
    - **Ninguno**

---
### **tipo_municipio_indec**
-  **Tipo Tabla y Entidad**: Catálogo.
-  **Descripción**: Una categoría del INDEC para agrupar datos estadísticos, el objetivo es uniformizar criterios para censos y encuestas, especialmente en áreas urbanas extensas o con alta densidad poblacional.
- **Nota**: En CABA se trata como un solo "municipio INDEC" y en el conurbano agrupa varios partidos/municipios en un único "municipio INDEC" para simplificar análisis estadísticos.
- **Esquema**:
    - **IdMunicipioIndec**: (PK, INT) Identificador único.
    - **NombreMunicipioIndec**: (VARCHAR) Nombre estandarizado según INDEC.
-  **Dependencias**:
    - **Ninguna**
-  **Relacionada con**:
    - [**tipo_localidad**](#tipo_localidad)
    - [**ubicacion_entidad**](#ubicacion_entidad)
- **Index**:
    - **Ninguno**

###  **tipo_localidad**
- **Tipo Tabla y Entidad**: Catálogo
- **Descripción**: Unidades administrativas locales dentro de un municipio
- **Esquema**:
    - **IdLocalidad**: (PK, BIGINT) Identificador único.
    - **IdMunicipioIndec**: (FK, INT) Referencia a tipo_municipio_indec.
    - **IdMunicipio**: (FK, INT) Referencia a tipo_municipio.
    - **IdPartido**: (FK, INT) Referencia a tipo_partido.
    - **IdProvincia**: (FK, INT) Referencia a tipo_provincia.
    - **Localidad**: (VARCHAR) Nombre.
- **Dependencias**:
    - [**tipo_municipio_indec**](#tipo_municipio_indec)
    - [**tipo_municipio**](#tipo_municipio)
    - [**tipo_partido**](#tipo_partido)
    - [**tipo_provincia**](#tipo_provincia)
- **Relacionada con**:
    - [**ubicacion_entidad**](#ubicacion_entidad)
- **Index**:
    - **IdMunicipioIndec** (BTREE)
    - **IdMunicipio** (BTREE)
    - **IdPartido** (BTREE)
    - **IdProvincia** (BTREE)

---

### **tipo_producto**
-  **Tipo Tabla y Entidad**: Catálogo.
-  **Descripción**: Clasificación general de productos (electrónicos, accesorios, etc.).
-  **Esquema**:
    - **IdTipoProducto**: (PK, INT) Identificador único.
    - **TipoProducto**: (VARCHAR) Nombre de la categoría (ej: "Informática", "Impresión").
    - **Descartado**: (BOOLEAN) Indica si la categoría está obsoleta.
-  **Dependencias**:
    - **Ninguna**
-  **Relacionada con**:
    - [**producto**](#producto) (como FK).
- **Index**:
    - **Descartado**: (BTREE) Para filtrar categorías activas/inactivas.

---

### **tipo_marca**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Marcas de productos (ej: AMD, HP, Samsung).
- **Esquema**:
    - **IdMarca**: (PK, INT) Identificador único.
    - **Marca**: (VARCHAR) Nombre de la marca.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**relacion_producto_marca_modelo**](#relacion_producto_marca_modelo)
    - [**relacion_gpu_modelo_familia**](#relacion_gpu_modelo_familia)
- **Index**:
    - **Ninguno**

---

### **tipo_color**
-  **Tipo Tabla y Entidad**: Catálogo.
-  **Descripción**: Colores estandarizados para productos.
-  **Esquema**:
    - **IdColor**: (PK, INT) Identificador único.
    - **Color**: (VARCHAR) Nombre del color (ej: "Negro", "Grafito").
-  **Dependencias**:
    - **Ninguna**
-  **Relacionada con**:
    - [**relacion_producto_color**](#relacion_producto_color)
- **Index**:
    - **Ninguno**

---

### **tipo_almacenamiento**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Tipos de dispositivos de almacenamiento.
- **Esquema**:
    - **IdTipoMemoria**: (PK, INT) Identificador único.
    - **Nombre**: (VARCHAR) Tipo (ej: "HDD", "SSD", "USB").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**producto_memoria**](#producto_memoria)
    - [**producto_disco_duro**](#producto_disco_duro)
    - [**relacion_memoria_velocidad**](#relacion_memoria_velocidad)
- **Index**:
    - **Ninguno**

---

### **tipo_impresoras**
-  **Tipo Tabla y Entidad**: Catálogo.
-  **Descripción**: Tecnologías de impresión.
-  **Esquema**:
    - **IdTipoImpresora**: (PK, INT) Identificador único.
    - **TipoImpresora**: (VARCHAR) Tecnología (ej: "Láser", "Inyección de tinta").
-  **Dependencias**:
    - **Ninguna**.
-  **Relacionada con**:
    - [**producto_impresoras**](#producto_impresoras)
- **Index**:
    - **Ninguno**

---

### **tipo_formato_gabinetes**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Formatos físicos de gabinetes para PC.
- **Esquema**:
    - **IdFormato**: (PK, INT) Identificador único.
    - **Formato**: (VARCHAR) Estándar (ej: "ATX", "Micro ATX").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**producto_gabinete**](#producto_gabinete)
    - [**producto_motherboards**](#producto_motherboards)
    - [**producto_fuente_de_poder**](#producto_fuente_de_poder)
- **Index**:
    - **Ninguno**

---

### **tipo_socket**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Tipos de sockets para placas madre.
- **Esquema**:
    - **IdCPUSocket**: (PK, INT) Identificador único.
    - **CPU**: (VARCHAR) Modelo (ej: "LGA1151", "AM4").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**producto_motherboards**](#producto_motherboards)
- **Index**:
    - **Ninguno**

---

### **tipo_chipset**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Chipsets para placas madre.
- **Esquema**:
    - **IdMBChipset**: (PK, INT) Identificador único.
    - **Chipset**: (VARCHAR) Modelo (ej: "B550", "Z690").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**producto_motherboards**](#producto_motherboards)
- **Index**:
    - **Ninguno**

---

### **tipo_certificacion_80_plus**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Certificaciones de eficiencia para fuentes de poder.
- **Esquema**:
    - **IdCertificacion**: (PK, INT) Identificador único.
    - **Certificacion**: (VARCHAR) Nivel (ej: "80 Plus Gold", "80 Plus Titanium").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**producto_fuente_de_poder**](#producto_fuente_de_poder)
- **Index**:
    - **Ninguno**

---

### **tipo_velocidad_ram**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Velocidades estándar para memorias RAM.
- **Esquema**:
    - **IdVelocidad**: (PK, INT) Identificador único.
    - **Velocidad**: (VARCHAR) Frecuencia (ej: "3200MHz", "DDR4-2400").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**relacion_memoria_velocidad**](#relacion_memoria_velocidad)
- **Index**:
    - **Ninguno**

---

### **tipo_bolsos**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Clasifica tipos de bolsos/mochilas (ej: morral, valija).
- **Esquema**:
    - **IdTipoBolso**: (PK, INT) Identificador único.
    - **TipoBolso**: (VARCHAR) Nombre (ej: "Mochila", "Valija").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**producto_transporte**](#producto_transporte)
- **Index**:
    - **Ninguno**

---

### **tipo_protector**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Tipos de protectores/fundas (ej: para pantallas, teclados).
- **Esquema**:
    - **IdTipoProtector**: (PK, INT) Identificador único.
    - **Tipo**: (VARCHAR) Categoría (ej: "Funda", "Protector de pantalla").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**producto_protector**](#producto_protector)
- **Index**:
    - **Ninguno**

---

### **tipo_dispositivo_informatico**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Dispositivos compatibles con accesorios (ej: notebooks, tablets).
**Esquema**:
    - **IdDispositivo**: (PK, INT) Identificador único.
    -  **Dispositivo**: (VARCHAR) Nombre (ej: "Notebook", "Tablet").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**producto_transporte**](#producto_transporte)
    - [**producto_protector**](#producto_protector)
    - [**producto_bases**](#producto_bases)
- **Index**:
    - **Ninguno**

---

### **tipo_grabacion_disco_optico**
-  **Tipo Tabla y Entidad**: Catálogo.
-  **Descripción**: Formatos de grabación de discos ópticos (ej: +R, -RW).
-  **Esquema**:
    - **IdCaracteristica**: (PK, INT) Identificador único.
    - **Nombre**: (VARCHAR) Estándar (ej: "+RW", "-R").
-  **Dependencias**:
    - **Ninguna**
-  **Relacionada con**:
    - [**relacion_lector_optico_caracteristica_rw**](#relacion_lector_optico_caracteristica_rw)
    - [**producto_lector_optico**](#producto_lector_optico)
- **Index**:
    - **Ninguno**

---

### **tipo_sociedad_empresa**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Tipos jurídicos de empresas (ej: S.A., SRL).
- **Esquema**:
    - **IdSociedad**: (PK, INT) Identificador único.
    - **Sociedad**: (VARCHAR) Nombre completo (ej: "Sociedad Anónima").
    - **Sigla**: (VARCHAR) Abreviatura (ej: "SA").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**proveedor**](#proveedor)
- **Index**:
    - **Ninguno**

---

### **tipo_canal_venta**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Canales de venta (online, presencial, etc.).
- **Esquema**:
    - **IdCanal**: (PK, INT) Identificador único.
    - **Descripcion**: (VARCHAR) Define el canal (ej: "Telefónica", "Online").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**venta**](#venta)
- **Index**:
    - **Ninguno**

---

### **tipo_escritura_disco_optico**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Capacidad de grabación (sí/no) para discos ópticos.
- **Esquema**:
    - **IdCapacidadRW**: (PK, INT) Identificador único.
    - **Puede_Grabar**: (BOOLEAN) Indica si el dispositivo puede grabar.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**relacion_lector_optico_caracteristica_rw**](#relacion_lector_optico_caracteristica_rw)
- **Index**:
    - **Ninguno**

---

### **tipo_cargo_empleado**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Cargos laborales (ej: Vendedor, Técnico).
- **Esquema**:
    - **IdCargo**: (PK, INT) Identificador único.
    - **Cargo**: (VARCHAR) Nombre del puesto.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**empleado**](#empleado)
- **Index**:
    - **Ninguno**

---

### **tipo_estandar**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Estándares técnicos (ej: DDR4, USB 3.0).
- **Esquema**:
    - **IdEstandar**: (PK, INT) Identificador único.
    - **Estandar**: (VARCHAR) Nombre (ej: "SATA3", "DDR4").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**producto_memoria**](#producto_memoria)
    - [**producto_disco_duro**](#producto_disco_duro)
    - [**producto_motherboards**](#producto_motherboards)
    - [**producto_lector_optico**](#producto_lector_optico)
    - [**relacion_memoria_velocidad**](#relacion_memoria_velocidad)
- **Index**:
    - **Ninguno**

---

### **tipo_familia_graficos**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Familias de GPU (ej: Radeon, GeForce).
- **Esquema**:
    - **IdGPUFamilia**: (PK, INT) Identificador único.
    - **GPUFamilia**: (VARCHAR) Nombre (ej: "Radeon HD", "UHD Graphics").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**relacion_gpu_modelo_familia**](#relacion_gpu_modelo_familia)
- **Index**:
    - **Ninguno**

---

### **tipo_gasto**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Clasifica tipos de gastos operativos (ej: alquiler, servicios).
- **Esquema**:
    - **IdTipoGasto**: (PK, INT) Identificador único.
    - **Descripcion**: (VARCHAR) Tipo de gasto (ej: "Alquiler", "Sueldos").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**gasto**](#gasto)
- **Index**:
    - **Ninguno**

---

### **tipo_onboard**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Relaciona GPUs integradas en placas madre con sus modelos.
- **Esquema**:
    - **IdGraficoOnboard**: (PK, INT) Identificador único.
    - **IdModeloGPU**: (FK, INT) Referencia a tipo_modelos_gpu.
- **Dependencias**:
    - [**tipo_modelos_gpu**](#tipo_modelos_gpu)
- **Relacionada con**:
    - [**producto_motherboards**](#producto_motherboards)
- **Index**:
    - **IdModeloGPU**: (BTREE) Para búsquedas por modelo de GPU.

---

### **tipo_modelo_base**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Modelos base de productos (ej: "H110M", "Copyfax").
- **Esquema**:
    - **IdModeloBase**: (PK, INT) Identificador único.
    - **ModeloBase**: (VARCHAR) Nombre del modelo base.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**relacion_modelo_variante**](#relacion_modelo_variante)
- **Index**:
    - **Ninguno**

---

### **tipo_disco_optico**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Tipos de discos ópticos compatibles con los lectores/grabadores.
- **Esquema**:
    - **IdTipoDisco**: (PK, INT) Identificador único.
    - **Nombre**: (VARCHAR) Tipo de disco (ej: "DVD", "BR" para Blu-ray).
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**relacion_lector_optico_caracteristica_rw**](#relacion_lector_optico_caracteristica_rw) (para definir compatibilidad)
- **Index**:
    - **Ninguno**

---

### **tipo_variante_modelo**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Versiones o variantes de modelos base de productos (ej: "Pro", "Gaming").
- **Esquema**:
    - **IdVariante**: (PK, INT) Identificador único.
    - **Variante**: (VARCHAR) Nombre de la variante (ej: "Pro-VH", "Gaming Plus").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**relacion_modelo_variante**](#relacion_modelo_variante) (combina con modelos base)
- **Index**:
    - **Ninguno**

---

### **tipo_modelos_gpu**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Modelos específicos de tarjetas gráficas (ej: "RTX 2080", "HD 530").
- **Esquema**:
    - **IdModeloGPU**: (PK, INT) Identificador único.
    - **Modelo**: (VARCHAR) Nombre del modelo.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**tipo_onboard**](#tipo_onboard)
    - [**relacion_gpu_modelo_familia**](#relacion_gpu_modelo_familia)
- **Index**:
    - **Ninguno**

---

### **tipo_sector_empleado**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Áreas de trabajo en la empresa (ej: Ventas, Administración).
- **Esquema**:
    - **IdSector**: (PK, INT) Identificador único.
    - **Sector**: (VARCHAR) Nombre del área (ej: "Logística").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**empleado**](#empleado)
- **Index**:
    - **Ninguno**

---

### **tipo_velocidad_escritura_lector_optico**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Velocidades de grabación para lectores ópticos (ej: 8X, 24X).
- **Esquema**:
    - **IdVelocidad**: (PK, INT) Identificador único.
    - **Velocidad_X**: (VARCHAR) Velocidad (ej: "12X").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - [**producto_lector_optico**](#producto_lector_optico)
- **Index**:
    - **Ninguno**

---

### **tipo_fecha**
- **Tipo Tabla y Entidad**: Catálogo.
- **Descripción**: Fechas
- **Esquema**:
    - **IdFecha**: (PK, INT) Identificador único en formato AAAAMMDD (AMD).
    - **Fecha**: (DATE) Fecha.
    - **Anio**: (INT) Año en formato entero.
    - **Mes**: (INT) Mes en formato entero.
    - **Dia**: (INT) Dia en formato entero.
    - **Trimestre**: (INT) Trimestre correspondiente a la fecha.
    - **Es_Feriado**: (BOOLEAN) Define si es Feriado o no en Argentina.
- **Dependencias**:
    - **Ninguno**
- **Relacionada con**:
    - [**venta**](#venta)
    - [**compra**](#compra)
    - [**gasto**](#gasto)
- **Index**:
    - **Fecha**: (BTREE) Para búsquedas por fecha.
    - **Anio**: (BTREE) Para consultas por año.
    - **(Anio, Mes)**: (BTREE) Para consultas por año y mes.
    - **Es_Feriado**: (BTREE) Para filtrar días feriados.

---

## **Relación/Puente**

### **relacion_producto_color**
- **Tipo Tabla y Entidad**: Tabla Puente (M:N).
- **Descripción**: Relaciona productos con sus colores (soporta múltiples colores por producto).
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Referencia a producto.
    - **IdColor**: (PK/FK, INT) Referencia a tipo_color.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_color**](#tipo_color)
- **Relacionada con**:
    - **Ninguna**
- **Regla de negocio**: Si un producto tiene múltiples registros aquí, es de "color combinado".
- **Index**:
    - **Ninguno** (los índices ya están cubiertos por la PK compuesta)

---

### **relacion_producto_marca_modelo**
- **Tipo Tabla y Entidad**: Tabla Puente (1:N).
- **Descripción**: Relaciona marcas y modelos a productos.
- **Esquema**:
    - **IdProducto**: (PK, INT) Referencia a producto.
    - **IdMarca**: (PK, INT) Referencia a tipo_marca.
    - **IdModelo**: (PK, INT) Referencia a relacion_modelo_variante.
- **Dependencias**:
    - [**producto**](#producto)
    - [**tipo_marca**](#tipo_marca)
    - [**relacion_modelo_variante**](#relacion_modelo_variante)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **Ninguno** (los índices ya están cubiertos por la PK compuesta)

---

### **relacion_modelo_variante**
- **Tipo Tabla y Entidad**: Relación Compleja (Jerárquica).
- **Descripción**: Define modelos base y sus variantes (ej: "H110M" + "Pro-VH" = "H110M Pro-VH").
- **Esquema**:
    - **IdModelo**: (PK, INT) Identificador único del modelo compuesto.
    - **IdModeloBase**: (FK, INT) Referencia a tipo_modelo_base.
    - **IdVarianteModelo**: (FK, INT) Referencia a tipo_variante_modelo.
- **Dependencias**:
    - [**tipo_modelo_base**](#tipo_modelo_base)
    - [**tipo_variante_modelo**](#tipo_variante_modelo)
- **Relacionada con**:
    - [**relacion_producto_marca_modelo**](#relacion_producto_marca_modelo)
- **Index**:
    - **IdModeloBase**: (BTREE) Para búsquedas por modelo base.
    - **IdVarianteModelo**: (BTREE) Para búsquedas por variante.

---

### **relacion_lector_optico_caracteristica_rw**
- **Tipo Tabla y Entidad**: Tabla Puente (M:N)
- **Descripción**: Especifica qué tipos de discos ópticos puede leer/grabar un lector.
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Referencia a producto_lector_optico.
    - **IdTipoDisco**: (PK/FK, INT) Referencia a tipo_disco_optico.
    - **IdCapacidadRW**: (FK, INT) Referencia a tipo_escritura_disco_optico.
- **Dependencias**:
    - [**producto_lector_optico**](#producto_lector_optico)
    - [**tipo_disco_optico**](#tipo_disco_optico)
    - [**tipo_escritura_disco_optico**](#tipo_escritura_disco_optico)
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **IdCapacidadRW**: (BTREE) Para búsquedas por capacidad de grabación.

---

### **relacion_conjunto_producto**
- **Tipo Tabla y Entidad**: Tabla Puente (1:1).
- **Descripción**: Indica el conjunto de productos que vienen juntos.
- **Esquema**:
    - **IdProducto**: (PK/FK, INT) Referencia a producto.
    - **IdProductoIncluido**: (FK, INT) Referencia a producto.
- **Dependencias**:
    - [**producto**](#producto)
- **Relacionada con**:
    - **Ninguna**
- **Reglas**:
    - CONSTRAINT chk_no_auto_referencia CHECK (IdProducto <> IdProductoIncluido)
- **Index**:
    - **IdProductoIncluido**: (BTREE) Para búsquedas inversas.

---

### **relacion_memoria_velocidad**
- **Tipo Tabla y Entidad**: Tabla Puente (M:N).
- **Descripción**: Establece velocidades compatibles por tipo y estándar de memoria.
- **Esquema**:
    - **IdTipoMemoria**: (PK/FK, INT) Referencia a tipo_almacenamiento.
    - **IdEstandar**: (PK/FK, INT) Referencia a tipo_estandar.
    - **IdVelocidad**: (FK, INT) Referencia a tipo_velocidad_ram.
- **Dependencias**:
    - [**tipo_almacenamiento**](#tipo_almacenamiento)
    - [**tipo_estandar**](#tipo_estandar)
    - [**tipo_velocidad_ram**](#tipo_velocidad_ram)
- **Relacionada con**:
    - [**producto_memoria**](#producto_memoria)
- **Index**:
    - **Ninguno** (la PK compuesta ya cubre las búsquedas principales)

---

### **relacion_gpu_modelo_familia**
- **Tipo Tabla y Entidad**: Relación Compleja.
- **Descripción**: Vincula modelos de GPU con sus familias y marcas.
- **Esquema**:
    - **IdModeloGPU**: (PK/FK, INT) Referencia a tipo_modelos_gpu.
    - **IdMarca**: (FK, INT) Referencia a tipo_marca.
    - **IdGPUFamilia**: (FK, INT) Referencia a tipo_familia_graficos.
- **Dependencias**:
    - [**tipo_modelos_gpu**](#tipo_modelos_gpu)
    - [**tipo_marca**](#tipo_marca)
    - [**tipo_familia_graficos**](#tipo_familia_graficos)
- **Relacionada con**:
    - [**tipo_onboard**](#tipo_onboard)
- **Index**:
    - **IdMarca**: (BTREE) Para búsquedas por marca  .
    - **IdGPUFamilia**: (BTREE) Para búsquedas por familia de GPU  .

---

## **Auditoria**

### **auditoria_correccion_ids**
- **Tipo Tabla y Entidad**: Auditoría.
- **Descripción**: Rastrea cambios en IDs por duplicados o correcciones.
- **Esquema**:
    - **IdRegistro**: (PK, INT) Identificador único.
    - **IdOriginal**: (INT) ID original (erróneo/duplicado).
    - **IdCorrecto**: (INT) ID válido.
    - **Entidad**: (VARCHAR) Tabla afectada (ej: "Producto").
    - **Razon**: (VARCHAR) Motivo (ej: "DUP-ND").
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - **Todas las tablas con IDs corregibles**
- **Index**:
    - **IdOriginal**: (BTREE) Para búsquedas por ID original  .
    - **IdCorrecto**: (BTREE) Para búsquedas por ID corregido  .
    - **Entidad**: (BTREE) Para filtrar por tabla afectada  .

---

### **auditoria_relacion_correlaciones**
- **Tipo Tabla y Entidad**: Auditoría (Anomalía de Datos).
- **Descripción**:
Registro histórico de relaciones no estandarizadas o correlaciones detectadas durante procesos ETL o auditorías de calidad de datos.
Permite rastrear conexiones entre entidades que no están formalmente modeladas en el esquema relacional principal.
- **Esquema**:
    - **IdRelacion**: (PK, INT). Identificador único.
    - **TablaOrigen**: (VARCHAR) Tabla de origen.
    - **IdOrigen**: (INT)  Id de donde se generó el error.
    - **TablaDestino**: (VARCHAR) Tabla de destino.
    - **IdDestino**: (INT) Id del destino.
    - **TipoRelacion**: (VARCHAR) Explicación del tipo de relación.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - **Todas las tablas del EDW**
- **Index**:
    - **TablaOrigen**: (BTREE) Para búsquedas por tabla origen  .
    - **TablaDestino**: (BTREE) Para búsquedas por tabla destino  .
    - **(TablaOrigen, IdOrigen)**: (BTREE) Para consultas específicas  .

---

### **auditoria_control_calidad**
- **Tipo Tabla y Entidad**: Auditoría (Calidad de Datos)
- **Descripción**:
Registra eventos de calidad de datos durante procesos ETL, incluyendo errores detectados, correcciones aplicadas y datos rechazados.
Soporta trazabilidad completa y workflow de aprobación.
- **Esquema**:
    - **IdAuditoria**: (PK, INT) Identificador único.
    - **IdProceso**: (INT) Referencia al proceso ETL.
    - **TipoOperacion**: (VARCHAR) Tipo de operación.
    - **TablaAfectada**: (VARCHAR) Tabla destino afectada.
    - **IdRegistroAfectado**: (VARCHAR) ID(s) del registro.
    - **CampoAfectado**: (VARCHAR) Campo específico con problema.
    - **ValorOriginal**: (TEXT) Valor antes de la corrección.
    - **ValorCorregido**: (TEXT) Valor después de la corrección.
    - **ErrorDetectado**: (TEXT) Descripción técnica del error.
    - **Criticidad**: (VARCHAR) Nivel de impacto.
    - **AccionTomada**: (TEXT) Detalle de la acción correctiva.
    - **SistemaOrigen**: (VARCHAR) Sistema origen del dato.
    - **FechaDeteccion**: (TIMESTAMP) Cuando se detectó el problema.
    - **FechaCorreccion**: (TIMESTAMP) Cuando se resolvió.
    - **Estado**: (VARCHAR) Estado actual.
    - **Comentarios**: (TEXT) Notas adicionales.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - **Todas las tablas del EDW**.
- **Index**:
    - **TablaAfectada**: (BTREE) Para búsquedas por tabla  .
    - **Estado**: (BTREE) Para filtrar por estado (PENDIENTE/CORREGIDO)  .
    - **Criticidad**: (BTREE) Para filtrar por nivel de criticidad  .
    - **FechaDeteccion**: (BTREE) Para consultas por rango de fechas .
- **Reglas**:
    - **TipoOperacion**: Valores aceptados:
        - **LIMPEZA**: Corrección automática de formato.
                        En general: Normalización de campo, eliminación de caracteres inválidos, etc.
            ```sql
            INSERT INTO auditoria_control_calidad(TipoOperacion, TablaAfectada, IdRegistroAfectado, CampoAfectado,
                                                 ValorOriginal, ValorCorregido, ErrorDetectado, Criticidad, AccionTomada, Estado)
            VALUES ('LIMPIEZA', 'cliente', '47', 'Nombre_2',
                    'Ale jandro', 'Alejandro', 'Segundo nombre erróneo',
                    'BAJA', 'Eliminación de espacios erroneos.', 'CORREGIDO');
            ```

        - **CORRECCION**: Corrección de datos (Cambio manual/regla de negocio)
                        En general podría ser: Actualización de precios, categorización manual, fusión de registros duplicados.
                        Ejemplo (resumido):
            ```sql
            INSERT INTO auditoria_control_calidad(TipoOperacion, TablaAfectada, IdRegistroAfectado, CampoAfectado,
                                                 ValorOriginal, ValorCorregido, ErrorDetectado, Criticidad, AccionTomada, Estado)
            VALUES ('CORRECCION', 'producto', '47', 'Precio',
                    '347', '447', 'Error Precio',
                    'BAJA', 'Corrección de valor', 'CORREGIDO');
            ```


        - **REJECT**: Rechazo del registro. La operación no fue aprobada posiblemente por no cumplir con la lógica del dominio/negocio.
                      En general: Datos corruptos, violación de reglas de negocio críticas, falta de referencias.
                        Ejemplo (resumido):
            ```sql
            INSERT INTO auditoria_control_calidad(TipoOperacion, TablaAfectada,
                                                  IdRegistroAfectado, ErrorDetectado,
                                                Criticidad, AccionTomada, Estado)
            VALUES ('REJECT', 'venta', '474747', 'Fecha venta posterior a fecha entrega',
                    'ALTA', 'Registro descartado y notificado a área comercial', 'CORREGIDO')
            ```

        - **NOTIFICACION**: Se realiza un registro sin acción. En general: Caso donde hay detección de anomalías que requieren revisión humana.

        - **ROLLBACK**: Cuando una corrección introduce errores y debe revertirse.

    - **Criticidad**: Valores aceptados:
        - **BAJA**: Debe solucionarse eventualmente en estos días (máximo 7 días) pero no es prioridad. No debe permitirse su acumulación.
        - **MEDIA**: Debe solucionarse en unos pocos días. Máximo 48 horas.
        - **ALTA**: Debe solucionarse lo más pronto posible. Máximo 24 horas.
        - **CRITICA**: Prioridad más alta debe solucionarse lo más rápido posible. Máximo 4 horas. Estas podrian ser Transacciones duplicadas, violación de PK/FK, datos financieros inconsistentes
    - **Estado** : Valores aceptados:
        - **PENDIENTE**: Todavía no fue corregido.
        - **CORREGIDO**: Ya fue corregido.
        - **APROBADO**: Fue aprobado para solución.
        - **DESCARTADO**: Fue descartado como error.

    - **IdRegistroAfectado** : Puede ser:
        - **Atómico** : El valor por defecto.
        - **Compuesto**: Identificadores separados por un guión.
        Por ejemplo en una tabla de tipo relacion (asumamos relacion_producto_color) donde queremos mencionar que el fallo se genera en: **IdProducto**-**IdColor**.
        - **Lista**: Como el compuesto pero ahora separados por coma y tienden a ser varios IDs distintos afectan a distintas partes de una tabla.
        Por ejemplo: **4736, 3737, 1115, 11194, 999942** para la tabla venta.

        > [!NOTE]
        > Notar que dada las posibles formas de utilización es por lo que se utiliza un tipo de dato VARCHAR y no INT.

> [!TIP]
> Por si no queda claro cuando utilizar las tablas de auditoría la idea es la siguiente:
> Se usa **auditoria_control_calidad** para:
> - **Errores que requieren corrección inmediata**.
> - **Problemas de formato/validación**.
> - **Flujos de aprobación de cambios**.
>
> Se usa **relacion_auditoria_correlaciones** para:
> - **Detección de anomalías estadísticas**.
> - **Relaciones temporales/excepciones**.
> - **Documentación de decisiones de modelado**.
>
> Se usa **auditoria_correccion_ids** para:
> - **Detección de aquellos IDs errores/duplicados**.
> - **Obtención de su nuevo valor asignado**.


## Histórica

### **historico_cambios**
- **Tipo Tabla y Entidad**: Histórica.
- **Descripción**:  Permite la trazabilidad completa de cambios (campo/modificación).
- **Esquema**:
    - **IdCambio**: (PK, INT) Identificador único.
    - **TablaAfectada**: (VARCHAR) Tabla afectada.
    - **IdRegistro**: (VARCHAR) Identificador del registro.
    - **TipoCambio**: (VARCHAR) Tipo de cambio.
    - **EstadoAnterior**: (JSONB) versión JSON original del registro.
    - **EstadoNuevo**: (JSONB) versión JSON nueva del registro.
    - **FechaCambio**: (TIMESTAMP)  Fecha del cambio.
    - **Comentarios**: (TEXT) Comentarios sobre el cambio.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - Todas las tablas del EDW.
- **Index**:
    - **TablaAfectada**: (BTREE) Para búsquedas por tabla  .
    - **IdRegistro**: (BTREE) Para búsquedas por ID de registro  .
    - **TipoCambio**: (BTREE) Para filtrar por tipo de operación  .
    - **FechaCambio**: (BTREE) Para consultas por rango temporal  .
---

## **Soporte Cargas Incrementales**
---

### **control_cargas**
- **Tipo Tabla y Entidad**:
- **Descripción**: Permite controlar las cargas realizadas y así evitar reprocesar datos ya cargados, a su vez permite reanudar cargas fallidas y proporcionar métricas de rendimiento ETL.
- **Esquema**:
    - **IdCarga**: (PK, INT) Identificador único.
    - **NombreTabla**: (VARCHAR) Nombre de la tabla a cargar.
    - **UltimaFechaCarga**: (TIMESTAMP) Última fecha donde se cargó la tabla.
    - **RegistrosProcesados**: (INT) Cantidad de registros procesados.
    - **Estado**: (VARCHAR) Estado de la carga.
    - **SistemaFuente**: (VARCHAR) Sistema de origen de los datos.
    - **Duracion_Segundos**: (INT) Duración de la query.
    - **FechaEjecucion**: (TIMESTAMP) Fecha de Ejecución.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **NombreTabla**: (BTREE) Para búsquedas por tabla  .
    - **UltimaFechaCarga**: (BTREE) Para verificar la última carga  .
    - **Estado**: (BTREE) Para filtrar por estado (COMPLETADO/FALLIDO)  .
- **Reglas**:
    - **Estado**: Puede ser: 'COMPLETADO', 'FALLIDO', 'EN_PROCESO'.

---

### **dependencias_carga**
- **Tipo Tabla y Entidad**:
- **Descripción**: Garantiza el orden correcto de carga previniendo violaciones de integridad referencial.
- **Esquema**:
    - **IdDependencia**: (PK, INT) Identificador único.
    - **TablaPrincipal**: (VARCHAR) Tabla Dependiente.
    - **TablaDependiente**: (VARCHAR) Tabla requerida.
    - **Prioridad**: (INT) Valor de prioridad donde 1 es el más alto.
- **Dependencias**:
    - **Ninguna**
- **Relacionada con**:
    - **Ninguna**
- **Index**:
    - **TablaPrincipal**: (BTREE) Para consultar dependencias de una tabla  .
    - **Prioridad**: (BTREE) Para ordenar cargas por prioridad  .
- **Reglas**:
    - **Prioridad** : Debe utilizarse los valores:
        - **1**: para tablas de catálogo, ubicaciones y maestros fundamentales.
        - **2**: para tablas de entidades fuertes y hechos principales.
        - **3**: para tablas de subclases de producto.
        - **4**: para tablas de relación/puente.

    - **Al momento de cargas ETL**:
        - Cargar todas las tablas con prioridad 1, luego 2, 3 y por último 4.

---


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
    - **Schema**: public.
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

---

## **Funciones**

### **fn_generar_clave_hash**
- **Descripción**: Genera un hash de utilidad para aquellas tablas que soportan cargas incrementales.
- **Parámetros**:clave_negocio (TEXT),  nombre_tabla (TEXT)

---

## **Vistas**

# Documentación de Vistas Clave del EDW

### **Ventas Consolidadas**
- **Nombre**: vw_ventas_consolidadas
- **Tipo de Vista**: Analítica Transaccional.
- **Frecuencia de actualización**: Diaria.
- **Objetivo**: Proporcionar una visión unificada de todas las transacciones de venta con información completa de clientes, productos, sucursales y vendedores. Esta vista es fundamental para reportes operativos y análisis comerciales.
- **Esquema**:
    - **IdVenta**: (INTEGER) Identificador único de la venta.
    - **Fecha_Venta**: (DATE) Fecha en que se realizó la venta.
    - **Cliente**: (TEXT) Nombre completo del cliente (nombre + apellido).
    - **IdProducto**: (INTEGER) Identificador del producto vendido.
    - **TipoProducto**: (TEXT) Categoría del producto.
    - **Marca**: (TEXT) Marca del producto.
    - **IdModelo**: (INTEGER) Identificador del modelo del producto.
    - **Modelo_Variante**: (TEXT) Variante específica del modelo.
    - **Sucursal**: (TEXT) Nombre de la sucursal donde se realizó la venta.
    - **Vendedor**: (TEXT) Nombre completo del empleado que atendió.
    - **Canal_Venta**: (TEXT) Canal por el que se concretó la venta.
    - **Precio**: (DECIMAL) Precio unitario del producto.
    - **Cantidad**: (INTEGER) Cantidad de unidades vendidas.
    - **Total_Venta**: (DECIMAL) Total de la venta (precio X cantidad).
- **Tablas Involucradas**:
    - **venta**
    - **cliente**
    - **producto**
    - **tipo_producto**
    - **relacion_producto_marca_modelo**
    - **tipo_marca**
    - **relacion_modelo_variante**
    - **tipo_variante_modelo**
    - **sucursal**
    - **empleado**
    - **tipo_canal_venta**
    - **tipo_fecha**
- **Notas**
    - Se eliminan aquellas ventas que son outliers.

### **Renatibilidad Productos**
- **Nombre**: vw_rentabilidad_producto
- **Tipo de Vista**: Analítica de Rentabilidad.
- **Frecuencia de actualización**: Semanal.
- **Objetivo**: Calcular la rentabilidad de cada producto basado en el margen entre precios de venta y costos de compra. Se utilizaría para decisiones de precios y gestión de inventario.
- **Esquema**:
    - **IdProducto**: (INTEGER) Identificador único del producto.
    - **Marca**: (TEXT) Marca del producto.
    - **Unidades_Vendidas**: (BIGINT) Cantidad total vendida.
    - **Ingresos_Totales**: (DECIMAL) Suma de todos los ingresos por el producto.
    - **Costo_Promedio**: (DECIMAL) Costo promedio de compra del producto.
    - **Beneficio_Bruto**: (DECIMAL) Ingresos totales - (costo promedio X unidades).
    - **Margen_Porcentual**: (DECIMAL) Porcentaje de beneficio sobre ingresos.
- **Tablas Involucradas**:
    - **producto**
    - **venta**
    - **compra**
    - **relacion_producto_marca_modelo**
    - **tipo_marca**
- **Notas**
    - Los productos sin compras registradas muestran margen 0%

### **Clientes Históricos**
- **Nombre**: vw_clientes_historicos
- **Tipo de Vista**: Inteligencia de Clientes.
- **Frecuencia de actualización**: Diaria.
- **Objetivo**:  Perfilar el comportamiento de compra de los clientes, incluyendo frecuencia, gasto total y categorías preferidas. Útil para segmentación y marketing dirigido.
- **Esquema**: 
    - **IdCliente**: (INTEGER) Identificador único del cliente.
    - **Cliente**: (TEXT) Nombre completo (nombre + apellido).
    - **Edad_Estimada**: (INTEGER) Edad calculada basada en año aproximado de nacimiento.
    - **Total_Compras**: (BIGINT) Cantidad de transacciones realizadas.
    - **Gasto_Total**: (DECIMAL) Suma acumulada de todas sus compras.
    - **Ultima_Compra**: (DATE) Fecha de su última compra.
    - **Años_Comprando**: (BIGINT) Cantidad de años distintos con compras.
    - **Categorias_Compradas**: (TEXT) Lista de categorías de productos compradas.
- **Tablas Involucradas**: 
    - **cliente**
    - **venta**
    - **tipo_fecha**
    - **producto**
    - **tipo_producto**
- **Notas** 
    - No filtra outliers para mantener el historial completo.
    - "Años comprando" cuenta años calendario distintos con compras.

### **Analisis de Provedores**
- **Nombre**:vw_analisis_proveedores
- **Objetivo**: Evaluar el desempeño y relación comercial con proveedores, incluyendo volumen de compras, antigüedad y variedad de productos suministrados.
- **Tipo de Vista**: Analítica de compras.
- **Frecuencia de actualización**: Semanal.
- **Esquema**:
    - **IdProveedor**: (INTEGER) Identificador único del proveedor.
    - **Proveedor**: (TEXT) Nombre del proveedor.
    - **Tipo_Sociedad**: (TEXT) Forma jurídica (SA, SRL, etc.).
    - **Ordenes_Compra**: (BIGINT) Cantidad de órdenes de compra.
    - **Unidades_Compradas**: (BIGINT) Total de unidades adquiridas.
    - **Total_Comprado**: (DECIMAL) Valor total comprado al proveedor.
    - **Precio_promedio**: (DECIMAL) Precio promedio por unidad.
    - **Primera_Compra**: (DATE) Fecha de la primera compra.
    - **Ultima_Compra**: (DATE) Fecha de la última compra.
    - **Dias_Desde_Ultima_Compra**: (INTEGER) Días transcurridos desde la última compra.
    - **Productos_Distintos**: (BIGINT) Cantidad de productos diferentes suministrados.
    - **Categorias_Compradas**: (TEXT) Lista de categorías de productos compradas.
- **Tablas Involucradas**:
    - **proveedor**
    - **compra**
    - **tipo_fecha**
    - **producto**
    - **tipo_producto**
    - **tipo_sociedad_empresa**
- **Notas**
    - Se ignora las compras marcadas como outliers.
### Descripción
**Objetivo**: 

## **Consultar Datos Desnormalizados**
Las siguientes líneas especifican cómo interactuar con las distintas tablas para obtener todos o algunos de sus datos en un formato desnormalizado.  
De esta forma solo tiene que venir a esta sección si por ejemplo deseara obtener toda la información de algún producto (por ejemplo una placa madre).  
En una vista rápida podrá saber cómo interactuar con todas las tablas necesarias para lograr esa meta.

> [!TIP]   
> Recuerde que siempre que sea posible debe utilizar aquellas columnas que fueron indexadas (consulte la documentación de cada tabla o el DDL en el script de creación).

### **Hechos**

#### **Ventas**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **venta** | Principal | Transacción | IdVenta, Precio, Cantidad |
| **tipo_fecha** | Catálogo | Fecha venta | Fecha, Anio, Mes |
| **cliente** | 1:1 | Datos cliente | Nombre_1, Apellido_1 |
| **producto** | 1:1 | Producto vendido | Precio (original) |
| **sucursal** | 1:1 | Sucursal | Sucursal |
| **empleado** | 1:1 | Vendedor | Nombre, Apellido |
| **tipo_canal_venta** | Catálogo | Canal de venta | Descripcion |

#### **Compras a Proveedores**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **compra** | Principal | Transacción | IdCompra, Precio, Cantidad |
| **tipo_fecha** | Catálogo | Fecha compra | Fecha |
| **producto** | 1:1 | Producto comprado | Precio (original) |
| **proveedor** | 1:1 | Proveedor | Nombre |
| **tipo_sociedad_empresa** | Catálogo | Tipo jurídico | Sociedad |


#### **Gastos**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **gasto** | Principal | Registro de gasto | IdGasto, Monto |
| **tipo_fecha** | Catálogo | Fecha del gasto | Fecha |
| **sucursal** | 1:1 | Sucursal | Sucursal |
| **tipo_gasto** | Catálogo | Tipo de gasto | Descripcion |

### Entidades Fuertes

#### **Proveedor**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **proveedor** | Principal | Datos básicos | IdProveedor, Nombre |
| **tipo_sociedad_empresa** | Catálogo | Tipo jurídico | Sociedad |
| **ubicacion_entidad** | 1:1 | Dirección legal | Direccion, Localidad |

#### **Sucursal**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **sucursal** | Principal | Datos básicos | IdSucursal, Sucursal |
| **ubicacion_entidad** | 1:1 | Dirección física | Direccion, Numero |
| **tipo_partido** | Catálogo | Partido/Departamento | Partido |
| **tipo_municipio** | Catálogo | Municipio | Municipio |

#### **Empleados**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **empleado** | Principal | Datos empleado | Nombre, Apellido, Salario |
| **sucursal** | 1:1 | Sucursal asignada | Sucursal |
| **tipo_cargo_empleado** | Catálogo | Cargo | Cargo |
| **tipo_sector_empleado** | Catálogo | Sector | Sector |


#### **Productos**

#### **Placas Madre**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica del producto | IdProducto, Precio, Descartado |
| **producto_motherboards** | 1:1 | Especificaciones técnicas | IdSocket, IdChipset, MemoriaMaxGB, etc. |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **relacion_modelo_variante** | Jerárquica | Modelo base y variante | IdModeloBase, IdVarianteModelo |
| **tipo_modelo_base** | Catálogo | Modelo base | ModeloBase |
| **tipo_variante_modelo** | Catálogo | Variante del modelo | Variante |
| **tipo_socket** | Catálogo | Tipo de socket | CPU |
| **tipo_chipset** | Catálogo | Chipset de la placa | Chipset |
| **tipo_formato_gabinetes** | Catálogo | Formato de gabinete | Formato |
| **tipo_estandar** | Catálogo | Estándares soportados | Estandar |
| **tipo_onboard** | Catálogo | Gráficos integrados | IdModeloGPU |
| **tipo_modelos_gpu** | Catálogo | Modelos de GPU | Modelo |

#### **Fuentes de Poder**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_fuente_de_poder** | 1:1 | Especificaciones técnicas | Potencia_Total, Es_Modular |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **tipo_certificacion_80_plus** | Catálogo | Certificación de eficiencia | Certificacion |
| **tipo_formato_gabinetes** | Catálogo | Formato compatible | Formato |

#### **Memorias RAM**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_memoria** | 1:1 | Tipo y capacidad | IdTipoMemoria, Capacidad |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **relacion_memoria_velocidad** | M:N | Velocidades compatibles | IdVelocidad |
| **tipo_velocidad_ram** | Catálogo | Velocidades | Velocidad |
| **tipo_almacenamiento** | Catálogo | Tipo de memoria | Nombre |
| **tipo_estandar** | Catálogo | Estándar (DDR3, DDR4, etc.) | Estandar |

#### **Discos Duros**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_disco_duro** | 1:1 | Especificaciones | Capacidad_GB, Rotacion_Disco |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **tipo_almacenamiento** | Catálogo | Tipo (HDD/SSD) | Nombre |
| **tipo_estandar** | Catálogo | Estándar (SATA, NVMe) | Estandar |

#### **Lectores Ópticos**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_lector_optico** | 1:1 | Características | IdCaracteristicaLectora |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **relacion_lector_optico_caracteristica_rw** | M:N | Formatos soportados | IdTipoDisco, IdCapacidadRW |
| **tipo_disco_optico** | Catálogo | Tipos de disco | Nombre |
| **tipo_grabacion_disco_optico** | Catálogo | Formatos grabación | Nombre |
| **tipo_escritura_disco_optico** | Catálogo | Capacidad grabación | Puede_Grabar |
| **tipo_velocidad_escritura_lector_optico** | Catálogo | Velocidades | Velocidad_X |
| **tipo_estandar** | Catálogo | Interfaz | Estandar |


#### **Gabinetes**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_gabinete** | 1:1 | Características | IdFormato, Con_Fuente |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **tipo_formato_gabinetes** | Catálogo | Formato | Formato |

#### **Genéricos**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_generico** | 1:1 | Características | IdTipoComponente |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **tipo_componente** | Catálogo | Tipo de componente | Componente |


#### **Impresoras**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_impresoras** | 1:1 | Características técnicas | IdTipoImpresora, Es_Color, Es_multifuncion |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **tipo_impresoras** | Catálogo | Tecnología de impresión | TipoImpresora |

#### **Insumos para Impresoras**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_impresora_insumos** | 1:1 | Tipo de insumo | IdComponente |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **tipo_componente** | Catálogo | Tipo de componente | Componente |

#### **De Transporte**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_transporte** | 1:1 | Características | IdTipoBolso, IdDispositivo |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **tipo_bolsos** | Catálogo | Tipo de bolso/mochila | TipoBolso |
| **tipo_dispositivo_informatico** | Catálogo | Dispositivo compatible | Dispositivo |

#### **Protectores**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_protector** | 1:1 | Características | IdDispositivo, IdTipoProtector |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **tipo_dispositivo_informatico** | Catálogo | Dispositivo compatible | Dispositivo |
| **tipo_protector** | Catálogo | Tipo de protector | Tipo |

#### **Apoya Muñecas**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_apoya_muñeca** | 1:1 | Características | Con_Gel, Largo, Ancho, Altura |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |

#### **De Limpieza**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_limpieza** | 1:1 | Características | Cantidad, Para_Componentes, Para_LCD |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |

#### Mouse Pads
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_pad** | 1:1 | Características | Con_Gel, Largo, Ancho, Altura |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |

#### Parlantes
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_parlante** | 1:1 | Características | IdTipoComponente, Bluetooth, Jack |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **tipo_componente** | Catálogo | Tipo de componente | Componente |

#### **Soportes**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_soporte** | 1:1 | Características | Caracteristica, Largo, Ancho, Altura |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |

#### **Bases Ajustables**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **producto** | Principal | Información básica | IdProducto, Precio |
| **producto_bases** | 1:1 | Características | IdDispositivo, Largo, Ancho, Altura |
| **relacion_producto_color** | M:N | Colores disponibles | IdColor |
| **tipo_color** | Catálogo | Nombres de colores | Color |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |
| **relacion_producto_marca_modelo** | 1:1 | Marca y modelo | IdMarca, IdModelo |
| **tipo_marca** | Catálogo | Nombre de marca | Marca |
| **tipo_dispositivo_informatico** | Catálogo | Dispositivo compatible | Dispositivo |

#### **GPU y Gráficos**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **relacion_gpu_modelo_familia** | Principal | Relación GPU | IdModeloGPU, IdMarca, IdGPUFamilia |
| **tipo_modelos_gpu** | Catálogo | Modelo GPU | Modelo |
| **tipo_marca** | Catálogo | Marca GPU | Marca |
| **tipo_familia_graficos** | Catálogo | Familia gráfica | GPUFamilia |
| **relacion_conjunto_producto** | 1:N | Productos incluidos | IdProductoIncluido |

### **Entidades Débiles**

#### **Ubicaciones de Entidades**

| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **ubicacion_entidad** | Principal | Ubicación | IdPrincipalEntidad, Nombre_Entidad, Latitud, Longitud |
| **tipo_provincia** | Catálogo | Provincia | Provincia |
| **tipo_partido** | Catálogo | Partido/Departamento | Partido |
| **tipo_municipio** | Catálogo | Municipio | Municipio |
| **tipo_municipio_indec** | Catálogo | Municipio INDEC | NombreMunicipioIndec |
| **tipo_localidad** | Catálogo | Localidad | Localidad |

### **Auditoría y Control**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **auditoria_control_calidad** | Principal | Registro auditoría | TipoOperacion, TablaAfectada, Estado |
| **auditoria_correccion_ids** | Principal | Corrección IDs | IdOriginal, IdCorrecto, Entidad |
| **auditoria_relacion_correlaciones** | Principal | Correlaciones | TablaOrigen, TablaDestino, TipoRelacion |
| **historico_cambios** | Principal | Histórico cambios | TablaAfectada, TipoCambio, EstadoAnterior |

### **Cargas Incrementales**
| Tabla | Relación | Descripción | Campos Clave |
|-------|----------|-------------|-------------|
| **control_cargas** | Principal | Control ETL | NombreTabla, UltimaFechaCarga, Estado |
| **dependencias_carga** | Principal | Dependencias | TablaPrincipal, TablaDependiente, Prioridad |























<!-- Matías Alvarez -->
