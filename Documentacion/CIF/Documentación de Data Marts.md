# **Documentación de Data Marts**

## **Tabla De Contenido**
- [**Diseño De La Documentación**](#diseño-de-la-documentación)
    - [**Nomenclatura**](#nomenclatura-utilizada)
        - [**Tablas**](#tablas)
        - [**Otros**](#otros)
    - [**Esquema**](#esquema)
        - [**Para Tablas**](#para-tablas)
- [**Tablas**](#tablas)
    - [**Hechos**](#hechos)
        - [**fact_venta**](#fact_venta)
        - [**fact_compra**](#fact_compra)
        - [**fact_gasto**](#fact_gasto)
        - [**fact_rendimiento_empleado**](#fact_rendimiento_empleado)
    - [**Dimensiones**](#dimensiones)
        - [**dim_fecha**](#dim_fecha)
        - [**dim_cliente**](#dim_cliente)
        - [**dim_sucursal**](#dim_sucursal)
        - [**dim_empleado**](#dim_empleado)
        - [**dim_canal_venta**](#dim_canal_venta)
        - [**dim_proveedor**](#dim_proveedor)
        - [**dim_tipo_gasto**](#dim_tipo_gasto)
        - [**dim_producto**](#dim_producto)
        - [**dim_producto_motherboard**](#dim_producto_motherboard)
        - [**dim_producto_protector**](#dim_producto_protector)
        - [**dim_producto_memoria**](#dim_producto_memoria)
        - [**dim_producto_lector_optico**](#dim_producto_lector_optico)
        - [**dim_producto_gabinete**](#dim_producto_gabinete)
        - [**dim_producto_fuente_poder**](#dim_producto_fuente_poder)
        - [**dim_producto_transporte**](#dim_producto_transporte)
        - [**dim_producto_disco_duro**](#dim_producto_disco_duro)
        - [**dim_producto_parlante**](#dim_producto_parlante)
        - [**dim_producto_impresora**](#dim_producto_impresora)

- [**Data Marts**](#data-marts)
    - [**Ventas**](#ventas)
    - [**Compras**](#compras)
    - [**Gastos**](#gastos)
    - [**Rendimientos Empleados**](#rendimientos-empleados)

- [**Enterprise Bus Matrix**](#enterprise-bus-matrix)
- [**Enterprise Bus Matrix Architecture**](#enterprise-bus-matrix-architecture)
    - [**Ventas**](#ventas-1)
    - [**Compras**](#compras-1)
    - [**Gastos**](#gastos-1)
    - [**Rendimientos Empleados**](#rendimientos-empleados-1)

- [**Usuarios**](#usuarios)
    - [**nifi**](#nifi)
    - [**visualizacion**](#visualizacion)
- [**Funciones**](#funciones)
    - [**fn_generar_hash_dinamico**](#fn_generar_hash_dinamico)

## **Diseño De La Documentación**
### **Nomenclatura Utilizada**

#### **Tablas**

- **Hechos**: Prefijo "fact_"{nombre} (por ejemplo: fact_venta).
- **Dimensiones**: Prefijo "dim"_{nombre} (por ejemplo: dim_producto). 
    - **Dimensiones Especificas**: Se utilizará "dim_{nombre}_{especificaion}", por ejemplo: "dim_producto_motherboards".

#### **Otros**
Se utilizará para los siguientes objetos: 
- **Triggers**: Prefijo "trg_{nombre}".
- **Vistas**: Prefijo "vw_{nombre}".
- **Funciones**: Prefijo "fn_{nombre}".
- **Procedimientos Almacenados**: Prefijo "sp_{nombre}".
- **Índices**: Prefijo "idx_{nombre}".

Para las claves:
- **Naturales**: Prefijo "{NombreColumna}Nk".
- **Subrogadas**: Prefijo "{NombreColumna}Sk".

### **Esquema**

#### **Para Tablas**
Para documentar cada tabla se especificarán las siguiente columnas de información:
- **"Tipo"**: Especifica el tipo de Hecho o dimensiones.
- **"Esquema"**: Describe las columnas de forma ordenada junto a su tipo de datos y referencias en caso de existir.
- **"Reglas"**: En algunos casos se especifican ciertas reglas de algunos de los campos de las tablas.
- **"Index"**: Especifica los índices que contiene la tabla.

> [!NOTE]     
> (1) Los nombres de aquellas tablas que llevan tilde/acento no serán incluidas en la misma. Se hace la aclaración para evitar malentendidos.     
> (2)  Para evitar redundancias hay cierto tipo de columnas en las tablas que voy a ignorar al momento de explicar su esquema:      
> - **Todas las Dimensiones que usen SCD tipo 2**:    
>   - **Control de cambio: SCD**   
>       - **FechaCreacion**: (DATE) Describe cuando se creó el registro.     
>       - **FechaModificacion**: (DATE) Describe si fue modificado. NULL significa que no.  
>       - **Vigente**: (BIT) Describe si es la versión actual/última.  
>
> (3) Si se hacen mención del uso claves foráneas (FK) tener en cuenta que son del tipo lógico y no físico, es decir, las reglas solo están definidas en el esquema físico si no que se entiende que existe una integridad referencial teórica generando mayór velocidad en cargas masivas y flexibilidad si algún momento se deseara migrar a un entorno cloud tener en cuenta que esto genera que haya validación manual (en ETL o BI).  
> (4) Si un tipo de dato es UInt8 debe entenderse como un campo booleano (en la mayoría de los casos). En caso que sea Int8 entonces acepta valores negativos y utilizará el valor -1 como indicador de "Desconocido".  


## **Tablas**

### **Hechos**

#### **fact_venta**
- **Tipo**: Transaccional.
- **Granularidad**: Por ítem de venta
- **Esquema**:
    - **FechaSk_Venta**: (INT32) FK a dimensión fecha (venta).
    - **FechaSk_Entrega**: (INT32) FK a dimensión fecha (entrega).
    - **Cant_Dias_Entrega**: (INT32) Días entre venta y entrega.
    - **CanalSk**: (INT32) FK a canal de venta.
    - **ClienteSk**: (INT32) FK a cliente.
    - **SucursalSk**: (INT32) FK a sucursal.
    - **EmpleadoSk**: (INT32) FK a empleado (vendedor).
    - **ProductoSk**: (INT32) FK a producto.
    - **Precio**: (DECIMAL) Precio unitario de venta.
    - **Cantidad**: (INT32) Unidades vendidas.
    - **Compra_Total**: (DECIMAL) Precio * Cantidad.
    - **Outlier**: (UINT8) Indicador de valor atípico (0/1).
    - **Index**:
        - **FechaSk_Venta**:  Consultas por rangos de fecha.
            - **Nombre**: idx_fact_venta_fecha
        - **ProductoSk INCLUDE (Cantidad)**: Análisis por producto.
            - **Nombre**: idx_fact_venta_producto
        - **ClienteSk**:   Comportamiento de clientes.
            - **Nombre**: idx_fact_venta_cliente
        - **EmpleadoSk**, FechaSk_Venta:  Rendimiento por vendedor.
            - **Nombre**: idx_fact_venta_empleado
            
#### **fact_compra**
- **Tipo**: Transaccional.
- **Granularidad**: Por ítem comprado.
- **Esquema**:
    - **FechaSk**: (INT32) FK a dimensión fecha.
    - **ProveedorSk**: (INT32) FK a proveedor.
    - **ProductoSk**: (INT32) FK a producto.
    - **Cantidad**: (INT32) Unidades compradas.
    - **Precio**: (DECIMAL) Precio unitario.
    - **Compra_Total**: (DECIMAL) Total (precio * cantidad).
    - **Outlier**: (UINT8) Indicador de valor atípico (0/1).
- **Index**:
    - **ProveedorSk**:  Evaluación de proveedores.
        - **Nombre**: idx_fact_compra_proveedor.
    - **ProductoSk**, FechaSk: Evolución de precios.
        - **Nombre**: idx_fact_compra_producto.
    - **FechaSk INCLUDE (Precio)**: Análisis temporales.
        - **Nombre**: idx_fact_compra_fecha.
    - **Outlier WHERE Outlier = 1**: Detección de anomalías.
        - **Nombre**: idx_fact_compra_outlier.
        
#### **fact_gasto**
- **Tipo**: Transaccional.
- **Granularidad**: Por registro de gasto.
- **Esquema**:
    - **FechaSk**: (INT32) FK a dimensión fecha.
    - **SucursalSk**: (INT32) FK a sucursal.
    - **TipoGastoSk**: (INT32) FK a tipo de gasto.
    - **Monto**: (DECIMAL) Valor del gasto.
    - **Outlier**: (UINT8) Indicador de valor atípico (0/1).
- **Index**:
    - **(SucursalSk, TipoGastoSk)**: Control por sucursal.
        - **Nombre**: idx_fact_gasto_sucursal.
    - **FechaSk**: Flujo de caja temporal.
        - **Nombre**: idx_fact_gasto_fecha.
    - **TipoGastoSk**: Análisis por categoría.
        - **Nombre**: idx_fact_gasto_tipo.
    - **Monto WHERE Monto > 10000**:  Grandes gastos.
        - **Nombre**: idx_fact_gasto_monto.
  
#### **fact_rendimiento_empleado**
- **Tipo**: Transaccional.
- **Granularidad**: Diaria por empleado.
- **Esquema**:
    - **FechaSk_Venta**: (INT32) FK a dim_fecha.
    - **EmpleadoSk**: (INT32) FK a dim_empleado.
    - **SucursalSk**: (INT32) FK a dim_sucursal.
    - **ValorVenta**: (DECIMAL) Total vendido.
    - **CantTransacciones**: (INT32) Número de transacciones.
    - **AvgTransaccion**: (DECIMAL) Promedio de la transacción.
- **Index**:
    - **(FechaSk, EmpleadoSk)**: Búsquedas por periodo y vendedor.
        - **Nombre**: idx_rendimiento_fecha_empleado.
    - **SucursalSk**: Análisis por ubicación.
        - **Nombre**: idx_rendimiento_sucursal.
    - **FechaSk INCLUDE (monto_ventas)**: Reportes temporales.
        - **Nombre**: idx_rendimiento_fecha.
### **Dimensiones**

#### **dim_fecha**
- **Tipo**: Conformada.
- **SCD**: Tipo 0.
- **Esquema**:
    - **FechaSk**: (PK, INT32) ID alternativo.
    - **FechaNk**: (INT32) formato AAAAMMDD.
    - **Fecha**: (Date) Fecha completa.
    - **Dia**: (INT8) Día del mes.
    - **Mes**: (INT8) Mes numérico.
    - **Anio**: (UInt16) Año completo.
    - **Nombre_Dia**: (STRING) Nombre día semana.
    - **Numero_Dia_Semana**: (INT8) Número día (1-7).
    - **Nombre_Mes**: (STRING) Nombre mes.
    - **Num_Semana_Anio**: (INT8) Semana del año.
    - **Periodo**: (UINT32) Año Mes (AAAAMM).
    - **Trimestre**: (INT8) Trimestre (1-4).
    - **Feriado**: (UINT8) Indicador de feriado (0/1).

#### **dim_producto**
- **Tipo**: Conformada.
- **SCD**: Tipo 2.
- **Esquema**:
    - **ProductoSk**: (PK, INT32) ID alternativo.
    - **ProductoNk**: (INT32) NK (del EDW).
    - **Producto**: (STRING) Nombre producto.
    - **Componente**: (STRING) Tipo componente.
    - **Marca**: (STRING) Marca producto.
    - **Modelo**: (STRING) Modelo específico.
    - **Color**: (STRING) Color principal.
    - **TipoProducto**: (STRING) Categoría producto.
    - **Precio**: (DECIMAL) Precio actual.
    - **Producto_Descartado**: (UINT8) Flag descartado.
    - **Largo**: (INT32) Dimensión largo.
    - **Ancho**: (INT32) Dimensión ancho.
    - **Alto**: (INT32) Dimensión alto.
    - **Unidad_Dimension**: (STRING) Unidad medidas.
    - **Caracteristica**: (STRING) Característica destacada.

#### **dim_cliente**
- **Tipo**: Conformada.
- **SCD**: Tipo 2.
- **Esquema**:
    - **ClienteSk**: (PK, INT32) ID alternativo.
    - **ClienteNk**: (INT32) NK (del EDW).
    - **Nombre_1**: (STRING) Primer nombre.
    - **Nombre_2**: (STRING) Segundo nombre.
    - **Apellido_1**: (STRING) Primer apellido.
    - **Apellido_2**: (STRING) Segundo apellido.
    - **Anio_Aprox_Nacimiento**: (INT32) Año nacimiento.
    - **Grupo_Etario**: (STRING) Segmentación edad.
    - **Mayor_Edad**: (INT8) Indicador de mayoría edad. -1 si es Desconocido.
    - **Municipio**: (STRING) Municipio residencia.
    - **MunicipioIndec**: (STRING) Municipio (INDEC).
    - **Provincia**: (STRING) Provincia residencia.
    - **Localidad**: (STRING) Localidad exacta.
    - **Partido**: (STRING) Partido/Distrito.
    - **Latitud**: (DECIMAL) Coordenada geográfica.
    - **Longitud**: (DECIMAL) Coordenada geográfica.
    - **Descartado**: (UINT8) Cliente inactivo.

#### **dim_sucursal**
- **Tipo**: Conformada.
- **SCD**: Tipo 2.
- **Esquema**:
    - **SucursalSk**: (PK, INT32) ID alternativo.
    - **SucursalNk**: (INT32) NK (del EDW).
    - **Sucursal_Completa**: (STRING) Nombre completo sucursal.
    - **Sucursal**: (STRING) Nombre corto.
    - **Numero_Sucursal**: (INT32) Número identificador.
    - **Direccion_Completa**: (STRING) Dirección completa.
    - **Direccion**: (STRING) Calle principal.
    - **Numero_Direccion**: (INT32) Número dirección.
    - **Municipio**: (STRING) Municipio ubicación.
    - **MunicipioIndec**: (STRING) Municipio (INDEC).
    - **Provincia**: (STRING) Provincia ubicación.
    - **Localidad**: (STRING) Localidad exacta.
    - **Partido**: (STRING) Partido/Distrito.
    - **Latitud**: (DECIMAL) Coordenada geográfica.
    - **Longitud**: (DECIMAL) Coordenada geográfica.

#### **dim_empleado**
- **Tipo**: Conformada. 
- **SCD**: Tipo 2.
- **Esquema**:
    - **EmpleadoSk**: (PK, INT32) ID alternativo.
    - **EmpleadoNk**: (INT32) NK (del EDW).
    - **Nombre_y_Apellido**: (STRING) Nombre completo.
    - **Apellido**: (STRING) Apellido.
    - **Nombre**: (STRING) Nombre.
    - **Sucursal**: (STRING) Sucursal asignada.
    - **Numero_Sucursal**: (INT32) Número sucursal.
    - **Sucursal_Completa**: (STRING) Nombre completo sucursal.
    - **Sector**: (STRING) Área/departamento.
    - **Cargo**: (STRING) Puesto laboral.
    - **Salario**: (DECIMAL) Salario mensual.
    - **Sigue_Trabajando**: (UINT8) Indicador de activo.

#### **dim_canal_venta**
- **Tipo**: Mini.
- **SCD**: Tipo 0.
- **Esquema**:
    - **CanalSk**: (PK, INT32) ID alternativo.
    - **CanalNk**: (INT32) NK (del EDW).
    - **Descripcion**: (STRING) Descripción canal.

#### **dim_proveedor**
- **Tipo**: Conformada.
- **SCD**: Tipo 2.
- **Esquema**:
    - **ProveedorSk**: (PK, INT32) ID alternativo.
    - **ProveedorNk**: (INT32) NK (del EDW).
    - **Nombre**: (STRING) Nombre proveedor.
    - **Tipo_Sociedad**: (STRING) Forma jurídica.
    - **Direccion**: (STRING) Dirección completa.
    - **Localidad**: (STRING) Localidad.
    - **Provincia**: (STRING) Provincia.
    - **Pais**: (STRING) País.

#### **dim_tipo_gasto**
- **Tipo**: Mini.
- **SCD**: Tipo 0.
- **Esquema**:
    - **TipoGastoSk**: (PK, INT32) ID alternativo.
    - **TipoGastoNk**: (INT32) NK (del EDW).
    - **Descripcion**: (STRING) Descripción tipo gasto.

#### **dim_producto_motherboard**
- **Tipo**: Especifica.
- **SCD**: Tipo 2.
- **Esquema**:
  - **ProductoSk**: (PK, INT32) FK a dim_producto.
  - **ProductoNk**: (INT32) NK del EDW.
  - **Socket**: (STRING) Tipo de socket (ej: LGA1200).
  - **Chipset**: (STRING) Modelo chipset (ej: B550).
  - **TipoMemoriaRAM**: (STRING) Estándar (DDR4/DDR5).
  - **MemoriaMaxGB**: (INT8) Máximo soportado.
  - **MemoriaVelocidadMAXMHz**: (UInt16) Velocidad máxima.
  - **Memoria_OC**: (UINT8) Determina si la memoria acepta OC.
  - **GraficoIntegrado**: (STRING) GPU integrado.
  - **TipoAlmacenamiento**: (STRING) Tipo de estándar almacenamiento para el HDD (SATA, SATA3, etc.).
  - **TipoCanalAudio**: (STRING) Tipo de canal de audio aceptado.
  - **Formato**: (STRING) Factor forma (ATX/Micro-ATX).
  - **CantidadPuertosLAN**: (UINT8) Cantidad de puertos LAN.
  - **SoportaBlueTooth**: (UINT8) Establece si soporta bluetooth.
  - **CantidadPuertosAlmacenamiento**: (INT8) .
  - **CantidadUSB_2_0**: (INT8) Cantidad de USB 2.0.
  - **CantidadUSB_3_0**: (INT8) Cantidad de USB 3.0.
  - **CantidadUSB_3_1**: (INT8) Cantidad de USB 3.1.
  - **CantidadHDMI**: (INT8) Cantidad de Puertos HDMI.
  - **CantidadVGA**: (INT8) Cantidad de Puertos VGA.
  - **CantidadDisplayPort**: (INT8) Cantidad de Puertos DisplayPort.
  - **CantidadDVI**: (INT8) Cantidad de Puertos DVI.
- **Index**:
  - **idx_motherboard_socket**: (Socket) - Búsqueda por compatibilidad CPU.
  - **idx_motherboard_chipset**: (Chipset) - Análisis por plataforma.


#### **dim_producto_protector**
- **Tipo**: Especifica.
- **SCD**: Tipo 1. 
- **Esquema**:
  - **ProductoSk**: (PK, INT32) FK a dim_producto.
  - **ProductoNk**: (INT32) NK del EDW.
  - **Es_Para**: (STRING) Dispositivo compatible.
  - **Tipo**: (STRING) Funda/Protector pantalla/etc.
- **Index**:
  - **idx_protector_dispositivo**: (Es_Para) - Búsqueda por dispositivo.
  - **idx_protector_tipo**: (Tipo) - Filtrado por categoría.


#### **dim_producto_memoria**
- **Tipo**: Especifica.
- **SCD**: Tipo 2.
- **Esquema**:
  - **ProductoSk**: (PK, INT32) FK a dim_producto.
  - **ProductoNk**: (INT32) NK del EDW.
  - **TipoMemoria**: (STRING) RAM/USB/SD.
  - **Estandar**: (STRING) DDR4/USB3.1/etc.
  - **Capacidad**: (STRING) 8GB/256GB/etc.
  - **Velocidad**: (INT32) MHz (solo RAM).
  - **Unidad_Velocidad**: (STRING): Unidad de Velocidad (Mhz).
- **Index**:
  - **idx_memoria_tipo**: (TipoMemoria) - Filtrado rápido por tipo.
  - **idx_memoria_estandar**: (Estandar, Capacidad) - Análisis combinado.


#### **dim_producto_lector_optico**
- **Tipo**: Especifica.
- **SCD**: Tipo 1.
- **Esquema**:
  - **ProductoSk**: (PK, INT32) FK a dim_producto.
  - **ProductoNk**: (INT32) NK del EDW.
  - **TipoLectora**: (STRING) DVD/Blu-Ray.
  - **Es_Externo**: (UINT8) Determina si es lector de uso externo,
  - **Estandar**: (STRING) Establece el tipo de estándar de conexión (Sata, USB, etc), 
  - **Velocidad_X**: (INT32) Velocidad grabación.
  - **Lee_CD**: (UINT8) Puede leer CD.
  - **Graba_CD**: (UINT8) Puede grabar CD.
  - **Lee_DVD**: (UINT8) Puede leer DVD.
  - **Graba_DVD**: (UINT8) Puede grabar DVD.
  - **Lee_BD**: (UINT8) Puede leer BR.
  - **Graba_BD**: (UINT8) Puede grabar BR.
- **Index**:
  - **idx_lector_tipo**: (TipoLectora) - Segmentación por tecnología
  - **idx_lector_velocidad**: (Velocidad_X) WHERE Velocidad_X > 16 - High-end

#### **dim_producto_gabinete**
- **Tipo**: Especifica.
- **SCD**: Tipo 1.  
- **Esquema**:
  - **ProductoSk**: (PK, INT32) FK a dim_producto.
  - **ProductoNk**: (INT32) NK del EDW.
  - **Con_Fuente**: (UINT8) Incluye fuente.
  - **Formato**: (STRING) ATX/Mini-ITX.
- **Index**:
  - **idx_gabinete_formato**: (Formato) - Búsqueda por factor forma
  - **idx_gabinete_fuente**: (Con_Fuente) WHERE Con_Fuente = TRUE - Kits completos


#### **dim_producto_fuente_poder**
- **Tipo**: Especifica.
- **SCD**: Tipo 2.  
- **Esquema**:
    - **ProductoSk**: (INT32) Fk a dim_producto.
    - **ProductoNk**: (INT32) NK del EDW
    - **Potencia_Total**: (Int16) Watts totales de la Fuente.
    - **Potencia_Combinada_W_3V**: (Int16) Watts a V. 
    - **Potencia_Combinada_W_12V_POS**: (Int16) Watts a V.
    - **Potencia_Combinada_W_5V**: (Int16) Watts a V.
    - **Potencia_Combinada_W_12V_NEG**: (Int16) Watts a V.
    - **Amperaje_3V**:  (Float32) Amperaje a V.
    - **Amperaje_12V_POS**:  (Float32) Amperaje a V.
    - **Amperaje_12V_NEG**:  (Float32) Amperaje a V.
    - **Amperaje_5V**:  (Float32) Amperaje a V.
    - **Es_Modular**: (UINT8) Es fuente modular.
    - **Peso_KG**:  (Float32) Peso.
    - **Cantidad_Conectores_MotherBoard**: (INT8) Cantidad de conectores para la placa madre de 24 pines. 
    - **Cantidad_Conectores_CPU**: (INT8) Cantidad de Conectores CPU. 
    - **Cantidad_Conectores_SATA**: (INT8) Cantidad de Conectores SATA. 
    - **Cantidad_Conectores_Molex**: (INT8) Cantidad de Conectores Molex. 
    - **Cantidad_Conectores_Floppy**: (INT8) Cantidad de Conectores_ loppy. 
    - **Ventilador**: (STRING) Tamaño del ventilador en mm.
    - **Tiene_Certificacion**: (INT8) Determina si tiene certificación. 
    - **Certificacion**: (STRING) Tipo de certificación.
    - **Formato**: (STRING) Tipo de formato (ATX, etc).
- **Index**:
  - **idx_fuente_potencia**: (Potencia_Total) - Rango 500-750W
  - **idx_fuente_certificacion**: (Certificacion) - Análisis eficiencia


#### **dim_producto_transporte**
- **Tipo**: Especifica.
- **SCD**: Tipo 1.  
- **Esquema**:
  - **ProductoSk**: (PK, INT32) FK a dim_producto.
  - **ProductoNk**: (INT32) NK del EDW.
  - **TipoBolso**: (STRING) Mochila/Maletín.
  - **Es_Para**: (STRING) Notebook/Tablet.
- **Index**:
  - **idx_transporte_tipo**: (TipoBolso, Es_Para) - Búsqueda combinada
  - **idx_transporte_capacidad**: (Capacidad) - Filtrado por tamaño

#### **dim_producto_disco_duro**
- **Tipo**: Dimensión específica.
- **SCD**: Tipo 2.
- **Relación**: 1:1 con dim_producto.
- **Esquema**:
    - **ProductoSk**: (PK, INT32) FK a dim_producto.
    - **ProductoNk**: (INT32) NK del EDW.
    - **TipoAlmacenamiento**: (STRING) HDD/SSD/NVMe.
    - **Capacidad**: (INT32) Capacidad almacenamiento.
    - **Unidad_Capacidad**: (STRING) GB/TB.
    - **Estandar**: (STRING) SATA/PCIe/etc.
    - **Rotacion_Disco**: (INT32) RPM (0 para SSD).
    - **Velocidad_Escritura_MBs**: (INT32) Velocidad escritura en MB/s.
    - **Velocidad_Lectura_MBs**: (INT32) Velocidad lectura en MB/s.
    - **Formato_Pulgadas**: (DECIMAL) Factor form.
    - **Cache_MB**: (INT32) Tamaño caché.

#### **dim_producto_parlante**
- **Tipo**: Dimensión específica.
- **SCD**: Tipo 2.
- **Esquema**:
    - **ProductoSk**: (PK, INT32) PK y FK.
    - **ProductoNk**: (INT32) NK del EDW.
    - **Bluetooth**: (UINT8) Soporte Bluetooth.
    - **Jack**: (UINT8) Conexión 3.5mm.
    - **Resistencia_Agua**: (UINT8) Resistencia al agua.

#### **dim_producto_limpieza**
- **Tipo**: Dimensión específica.
- **SCD**: Tipo 2.
- **Esquema**:
    - **ProductoSk**: (PK, INT32) PK y FK.
    - **ProductoNk**: (INT32) NK del EDW.
    - **Cantidad**: (INT32) Cantidad del producto.
    - **Unidad_Medida**: (STRING) Gr/ml/etc.
    - **Para_Componentes**: (UINT8) Para uso en hardware.
    - **Para_LCD**: (UINT8) Para uso en pantallas.

#### **dim_producto_impresora**
- **Tipo**: Dimensión específica.
- **SCD**: Tipo 2.
- **Esquema**:
    - **ProductoSk**: (PK, INT32) PK y FK.
    - **ProductoNk**: (INT32) NK del EDW.
    - **TipoImpresora**: (STRING) Inyección/Láser/etc.
    - **Fecha_Lanzamiento**: (Date) Fecha de lanzamiento.
    - **Es_Color**: (UINT8) Soporte color.
    - **Es_multifuncion**: (UINT8) Multifunción.
    - **Peso_KG**: (DECIMAL) Peso en kilogramo.

## Data Marts

### Ventas
- **Proceso Empresarial**: Ventas de productos en tiendas físicas y virtuales.
- **Descripción**: Modela todas las transacciones de ventas con análisis de clientes, productos, canales y rendimiento de sucursales, permitiendo análisis de:
   - Rentabilidad por producto/sucursal
   - Desempeño de vendedores
   - Comportamiento de clientes
   - Efectividad de canales de venta
- **Esquema**: Copo de Nieve.
    - **Hechos**:
        - [**fact_venta**](#fact_venta)
    - **Dimensiones**:
        - [**dim_fecha**](#dim_fecha)
        - [**dim_cliente**](#dim_cliente)
        - [**dim_sucursal**](#dim_sucursal)
        - [**dim_empleado**](#dim_empleado)
        - [**dim_canal_venta**](#dim_canal_venta)
        - [**dim_producto**](#dim_producto)
        - [**dim_producto_motherboard**](#dim_producto_motherboard)
        - [**dim_producto_protector**](#dim_producto_protector)
        - [**dim_producto_memoria**](#dim_producto_memoria)
        - [**dim_producto_lector_optico**](#dim_producto_lector_optico)
        - [**dim_producto_gabinete**](#dim_producto_gabinete)
        - [**dim_producto_fuente_poder**](#dim_producto_fuente_poder)
        - [**dim_producto_transporte**](#dim_producto_transporte)
        - [**dim_producto_disco_duro**](#dim_producto_disco_duro)
        - [**dim_producto_parlante**](#dim_producto_parlante)
        - [**dim_producto_limpieza**](#dim_producto_limpieza)
        - [**dim_producto_impresora**](#dim_producto_impresora)



## Compras
- **Proceso Empresarial**: Gestión del ciclo completo de compras a proveedores, optimización de costos y análisis de rendimiento de proveedores.
- **Descripción**: Permite el análisis de compras por producto, proveedor y tiempo, facilitando la identificación de tendencias, evaluación de proveedores y optimización de costos.
- **Esquema**: Estrella.  
    - **Hechos**:
        - [**fact_compra**](#fact_compra)
    - **Dimensiones**:
        - [**dim_fecha**](#dim_fecha)
        - [**dim_proveedor**](#dim_proveedor)
        - [**dim_producto**](#dim_producto)


## Gastos
- **Proceso Empresarial**: Control y análisis de gastos operativos por sucursal y tipo de gasto.
- **Descripción**: Facilita el monitoreo y análisis de gastos operativos, permitiendo identificar patrones, optimizar costos y comparar desempeño entre sucursales.
- **Esquema**: Estrella.
    - **Hechos**:
        - [**fact_gasto**](#fact_gasto)

    - **Dimensiones**:
        - [**dim_fecha**](#dim_fecha)
        - [**dim_sucursal**](#dim_sucursal)
        - [**dim_tipo_gasto**](#dim_tipo_gasto)


## Rendimientos Empleados

- **Proceso Empresarial**: Monitoreo y análisis del desempeño diario de empleados.
- **Granularidad**: Diaria por empleado.
- **Descripción**: Permite evaluar métricas clave de desempeño como volumen de ventas, eficiencia transaccional y (futuramente) satisfacción del cliente.

- **Hechos**:
    - [**fact_rendimiento_empleado**](#fact_rendimiento_empleado)
- **Dimensiones**:
    - [**dim_fecha**](#dim_fecha)
    - [**dim_sucursal**](#dim_sucursal)
    - [**dim_empleado**](#dim_empleado)



## Enterprise Bus Matrix

| Proceso de Negocio          | dim_fecha | dim_producto | dim_cliente | dim_sucursal | dim_empleado | dim_proveedor | dim_tipo_gasto | dim_canal_venta |
|-----------------------------|-----------|--------------|-------------|--------------|--------------|---------------|----------------|-----------------|
| **Ventas**                  | ✓         | ✓            | ✓           | ✓            | ✓            |               |                | ✓               |
| **Compras**                 | ✓         | ✓            |             |              |              | ✓             |                |                 |
| **Gastos**                  | ✓         |              |             | ✓            |              |               | ✓              |                 |
| **Rendimiento Empleados**   | ✓         |              |             | ✓            | ✓            |               |                |                 |


## Enterprise Bus Matrix Architecture

### Ventas
<!-- <p align="center">   <img src="./.images/enterprise_data_warehouse_bus_architecture_ventas.png" width="auto" height="auto"></p> -->
<p align="center">   <img src="https://i.ibb.co/84Qkp3N9/enterprise-data-warehouse-bus-architecture-ventas.png" width="auto" height="auto"></p>

[Link Imagen](https://i.ibb.co/84Qkp3N9/enterprise-data-warehouse-bus-architecture-ventas.png)

### Compras
<!-- <p align="center">   <img src="./.images/enterprise_data_warehouse_bus_architecture_compras.png" width="auto" height="auto"></p> -->
<p align="center">   <img src="https://i.ibb.co/8g4qpxcQ/enterprise-data-warehouse-bus-architecture-compras.png" width="auto" height="auto"></p>

[Link Imagen](https://i.ibb.co/8g4qpxcQ/enterprise-data-warehouse-bus-architecture-compras.png)

### Gastos
<!-- <p align="center">   <img src="./.images/enterprise_data_warehouse_bus_architecture_gastos.png" width="auto" height="auto"></p> -->
<p align="center">   <img src="https://i.ibb.co/kFjp4mc/enterprise-data-warehouse-bus-architecture-gastos.png" width="auto" height="auto"></p>

[Link Imagen](https://i.ibb.co/kFjp4mc/enterprise-data-warehouse-bus-architecture-gastos.png)

### Rendimientos Empleados
<!-- <p align="center">   <img src="./.images/enterprise_data_warehouse_bus_architecture_rendimientos_empleados.png" width="auto" height="auto"></p> -->
<p align="center">   <img src="https://i.ibb.co/TfbWQVQ/enterprise-data-warehouse-bus-architecture-rendimientos-empleados.png" width="auto" height="auto"></p>

[Link Imagen](https://i.ibb.co/TfbWQVQ/enterprise-data-warehouse-bus-architecture-rendimientos-empleados.png)

## **Usuarios**

> [!WARNING]
> Dado que estamos en un proyecto las credenciales estarán visibles para facilitar la documentación.    
> En un entorno real esto NO SE REALIZARÍA de esta forma.

### **nifi**
- **Credenciales**:
    - **rol**: "nifi".
    - **contraseña**: "Clickhouse_p4ssw0rd_n1f1!".
- **Objetivo**: Usuario encargado de permitir la canalización de datos desde Apache NiFi al EDW.
- **Privilegios**:
    - **Conexión BD**: datamart_cif.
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
    - **Conexión BD**: datamart_cif.
    - **Schema**: public
    - **Acciones**: SELECT
    - **Tablas**: ALL.
- **Estado**: Activo.

## **Funciones**

### **fn_generar_hash_dinamico**
- **Descripción**: Genera un hash SHA256 basado en los atributos o clave de negocio.
- **Parámetros**: 
    - **nombre_tabla**: Nombre de la tabla.
    - **clave_negocio**: Cadena utilizada para calcular el hash. Puede ser simple (un ID, por ejemplo) o si se utiliza para calcular el HashVal para carga incremental debe pasarse los atributos concatenados de la siguiente forma: "val_atr_1|val_atr_2|val_atr_n".   
> [!IMPORTANT]  
> Es importante que si va a usarse para calcular el HashVal los atributos concatenados no tengan los atributos de metadata (FechaCreacion, FechaModificacion, Vigente, FechaCreacion, FechaModificacion, Vigente y HashVal).



