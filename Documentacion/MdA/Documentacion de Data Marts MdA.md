# Documentación de Data Marts

## Tabla De Contenido
- [**Diseño De La Documentación**](#diseño-de-la-documentación)
    - [**Nomenclatura**](#nomenclatura-utilizada)
        - [**Tablas**](#tablas)
        - [**Otros**](#otros)
    - [**Esquema**](#esquema)
        - [**Para Tablas**](#para-tablas)
- [**Tablas**](#tablas-1)
    - [**Hechos**](#hechos)
        - [**fact_venta_region**](#fact_venta_region)
        - [**fact_compra_provincia**](#fact_compra_provincia)
        - [**fact_gasto_localidad**](#fact_gasto_localidad)
    - [**Dimensiones**](#dimensiones)
        - [**dim_fecha_region**](#dim_fecha_region)
        - [**dim_sucursal_region**](#dim_sucursal_region)
        - [**dim_producto_categoria**](#dim_producto_categoria)
        - [**dim_fecha_compras**](#dim_fecha_compras)
        - [**dim_proveedor_provincia**](#dim_proveedor_provincia)
        - [**dim_producto_compras**](#dim_producto_compras)
        - [**dim_fecha_gasto**](#dim_fecha_gasto)
        - [**dim_sucursal_gasto**](#dim_sucursal_gasto)
        - [**dim_tipo_gasto**](#dim_tipo_gasto)
- [**Data Marts**](#data-marts)
    - [**Ventas por Región y Categoría de Producto**](#ventas-por-región-y-categoría-de-producto)
    - [**Compras por Provincia de Proveedor**](#compras-por-provincia-de-proveedor)
    - [**Gastos Operativos por Tipo y Localidad**](#gastos-operativos-por-tipo-y-localidad)
- [**Enterprise Bus Matrix**](#enterprise-bus-matrix)
- [**Enterprise Bus Matrix Architecture**](#enterprise-bus-matrix-architecture)
- [**Usuarios**](#usuarios)
    - [**nifi**](#nifi)
    - [**visualizacion**](#visualizacion)
- [**Funciones**](#funciones)
    - [**fn_generar_hash_dinamico**](#fn_generar_hash_dinamico)
    
## Nomenclatura Utilizada

#### Tablas

- **Hechos**: Prefijo "fact_"{nombre} (por ejemplo: fact_venta).
- **Dimensiones**: Prefijo "dim"_{nombre} (por ejemplo: dim_producto). 
    - **Dimensiones Especificas**: Se utilizará "dim_{nombre}_{especificaion}", por ejemplo: "dim_producto_motherboards".

#### Otros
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
- **"Index"**: Especifica los indices que contiene la tabla.

> [!NOTE]     
> (1) Los nombres de aquellas tablas que llevan tilde/acento no serán incluidas en la misma. Se hace la aclaración para evitar malentendidos.     
> (2)  Para evitar redundancias hay cierto tipo de columnas en las tablas que voy a ignorar al momento de explicar su esquema:      
> - **Todas las Dimensiones que usen SCD tipo 2**:    
>   - **Control de cambio: SCD**   
>       - **FechaCreacion**: (DATE) Describe cuando se creó el registro.     
>       - **FechaModificacion**: (DATE) Describe si fue modificado. NULL significa que no.  
>       - **Vigente**: (BIT) Describe si es la versión actual/última.  
>
> (3) Si se hacen mención del uso claves fornaeas (FK) tener en cuenta que son del tipo lógico y no físico, es decir, las reglas solo estan definidas en el esquema fisico si no que se entiende que existe una integridad referencial teorica generando mayór velocidad en cargas masivas y flexibilidad si algún momento se deseara migrar a un entorno cloud tener en cuenta que esto genera que haya validación manual (en ETL o BI).  


## **Tablas**

### **Hechos**

#### **fact_venta_region**
- **Tipo**: Transaccional.
- **Granularidad**: Por venta.
- **Descripción**: Tabla de hechos optimizada para análisis regionales, con métricas clave de ventas y detección de outliers.
- **Esquema**: 
    - **FechaSk**: (INT32) FK a dim_fecha_region (fecha de venta). 
    - **SucursalSk**: (INT32) FK a dim_sucursal_region.
    - **ProductoSk**: (INT32) FK a dim_producto_categoria.
    - **Cantidad**: (INT32) Unidades vendidas.
    - **Compra_Total**: (DECIMAL) Precio * Cantidad. 
    - **Outlier**: (UINT8) Determina si se detectó outlier.

#### **fact_compra_provincia**
- **Tipo**: Transaccional.
- **Granularidad**: Por ítem comprado.
- **Esquema**: 
    - **FechaSk**: (INT32) FK a dim_fecha_compras.
    - **ProveedorSk**: (INT32) FK a dim_proveedor_provincia.
    - **ProductoSk**: (INT32) FK a dim_producto_compras.
    - **Cantidad**: (INT32) Unidades compradas.
    - **Precio**: (DECIMAL) Precio del producto.
    - **Compra_Total**: (DECIMAL) Precio * Cantidad.
    - **Outlier**: (UINT8) Indicador de valor atípico.

#### **fact_gasto_localidad**
- **Tipo**: Transaccional
- **Granularidad**: Por registro de gasto
- **Esquema**: 
    - **FechaSk**: (INT32) FK a dim_fecha_gasto.
    - **SucursalSk**: (INT32) FK a dim_sucursal_gasto.
    - **TipoGastoSk**: (INT32) FK a dim_tipo_gasto.
    - **Monto**: (DECIMAL) Monto del gasto.
    - **VariacionMensual**: (DECIMAL) Variación versus el mes anterior.
    - **Outlier**: (UINT8) Determina si se detectó valor outlier.

### **Dimensiones**

#### **dim_fecha_region**
- **Tipo**: Dimensión Conformada.
- **Descripción**: Dimensión de fecha optimizada para análisis regionales, contiene atributos temporales clave como período (AAAAMM) y feriados.
- **SCD**: Tipo 0.
- **Esquema**: 
    - **FechaSk**: (INT32, PK) Clave sustituta.
    - **FechaNk**: (INT32) Clave natural que se mantiene en el DW.
    - **Anio**: (UINT16) Año completo.
    - **Periodo**: (STRING) Formato AAAAMM (ej: 202405).
    - **Trimestre**: (INT8)  Número de trimestre (1-4).
    - **Feriado**: (UINT8)  1 = Feriado, 0 = No feriado.

#### **dim_sucursal_region**
- **Tipo**: Dimensión Conformada.
- **Descripción**: Dimensión geográfica enriquecida con clasificación regional (Cuyo/Pampa/Patagonia) y tipo de sucursal.
- **SCD**: Tipo 2.
- **Esquema**: 
    - **SucursalSk**: (INT32, PK) Clave sustituta.
    - **SucursalNk**: (INT32) Clave natural que se mantiene en el DW.
    - **Sucursal**: (String) Nombre Completo de la Sucursal.
    - **Tipo_Sucursal**: (STRING) Tipo de Sucursal (urbana, industrial, etc).
    - **Region**: (STRING) Región comercial (ej: Cuyo, Pampa, Patagonia).
    - **Provincia**: (STRING) Provincia.
    - **Partido**: (STRING) Partido.
    - **Municipio**: (STRING) Municipio.
    - **MunicipioIndec**: (STRING) Nombre INDEC del municipio.
    - **Localidad**: (STRING) Localidad.
    - **Latitud**: (DECIMAL) Coordenada geográfica.
    - **Longitud**: (DECIMAL) Coordenada geográfica.

#### **dim_producto_categoria**
- **Tipo**: Dimensión Conformada.
- **Descripción**: Dimensión de productos con categorización jerárquica (Categoría > Subcategoría > Componente) para análisis de ventas. Permite Drill Down-
- **SCD**: Tipo 2.
- **Esquema**: 
    - **ProductoSk**: (INT32, PK) Clave sustituta.  
    - **ProductoNk**: (INT32) Clave natural que se mantiene en el DW.
    - **Producto**: (String) Nombre del producto.
    - **Orientacion**: (String) Describe el target del producto, es TipoProducto pero cambiado de nombre.
    - **Categoria**: (STRING) La categoría del producto (Hardware/Periféricos/Accesorios).
    - **SubCategoria**: (STRING) El área especifica de la categoria del producto (Almacenamiento/Memoria/Fuentes). 
    - **Componente**: (STRING) El tipo de componente especifico (Memoria RAM, HDD, SSD, Memoria USB, etc). 
    - **Marca** : (STRING) Marca del producto.
    - **Modelo** : (STRING) Modelo del producto.
    - **Color** : (STRING) Color del producto.
    - **Precio** : (DECIMAL) Marca del producto.

#### **dim_fecha_compras**
- **Tipo**: Conformada.
- **Descripción**: Dimensión temporal para análisis de compras.
- **SCD**: Tipo 0.
- **Esquema**: 
    - **FechaSk**: (INT32, PK) Clave sustituta.
    - **FechaNk**: (INT32) Formato AAAAMMDD.
    - **Semestre**: (INT8) Semestre del año (0: Desconocido, 1: Primer semestre, 2: Segundo semestre).
    - **Trimestre**: (INT8) Número de trimestr.
    - **Anio**: (UINT16) Numero del año.
    - **Mes**: (INT8) Número del mes.
    - **Nombre_Mes**: (STRING) Nombre del mes.

#### **dim_proveedor_provincia**
- **Tipo**: Conformada.
- **Descripción**: Dimensión de proveedores con foco en ubicación geográfica.
- **SCD**: Tipo 2.
- **Esquema**: 
    - **ProveedorSk**: (INT32, PK) Clave sustituta.
    - **ProveedorNk**: (INT32) Clave Natural.
    - **Nombre**: (STRING) Nombre del proveedor.
    - **Tipo_Sociedad**: (STRING) Tipo de sociedad comercial del proveedor.
    - **Provincia**: (STRING) Provincia.
    - **Distancia_Km**: (INT32) Distancia en KM a centro de distribución.

#### **dim_producto_compras**
- **Tipo**: Conformada.
- **Descripción**: Vista simplificada de productos para análisis de compras.
- **SCD**: Tipo 2.
- **Esquema**: 
    - **ProductoSk**: (INT32, PK) Clave sustituta.
    - **ProductoNk**: (INT32) Clave Natural.
    - **Producto**: (STRING) Nombre del producto.
    - **Categoria_Compra**: (STRING) Hardware/Consumibles/Embalaje.
    - **Marca**: (STRING) Marca del producto.
    - **Dias_Pasado_Hasta_Recibir**: (INT32) Días que tarda en recibirse el producto.

#### **dim_fecha_gasto**
- **Tipo**: Conformada.
- **Descripción**: Dimensión temporal para análisis de gastos.
- **SCD**: Tipo 0.
- **Esquema**: 
    - **FechaSk**: (INT32, PK) Clave sustituta.
    - **FechaNk**: (INT32) Clave Natural.
    - **Dia**: (UINT8) Número del dia (1 al 31)
    - **Nombre_Dia**: (STRING) Lunes, Martes, etc.
    - **Mes**: (UINT8) Número del mes (1 as 12).
    - **Nombre_Mes**: (STRING) Enero/Febrero/etc.
    - **Anio**: (UINT16) Determina el año.
    - **Bimestre**: (INT8) Determina el número de bimestre (1 a 6).

#### **dim_sucursal_gasto**
- **Tipo**: Conformada.
- **Descripción**: Dimensión geográfica para análisis de costos.
- **SCD**: Tipo 2.
- **Esquema**: 
    - **SucursalSk**: (INT32, PK) Clave sustituta.
    - **SucursalNk**: (INT32) Clave Natural.
    - **MunicipioIndec**: (STRING) Nombre INDEC del municipio.
    - **CodigoPostal**: (UINT16) Codigo postal.
    - **CategoriaCosto**: (STRING) Alta/Media/Baja (según costos históricos) o Desconocido.

#### **dim_tipo_gasto**
- **Tipo**: Conformada.
- **Descripción**: Clasificación de gastos operativos.
- **SCD**: Tipo 0.
- **Esquema**: 
    - **TipoGastoSk**: (INT32, PK) Clave sustituta.
    - **TipoGastoNk**: (INT32) Clave Natural.
    - **Descripcion**: (STRING) Descripción del gasto.
    - **TipoGasto**: (STRING) Tipo de gasto: Fijo/Variable/Desconocido.
    - **AreaResponsable**: (STRING) Logística/Administración/Comercial.

## Data Marts

### **Ventas por Región y Categoría de Producto**
- **Proceso Empresarial**: Análisis de ventas por región geográfica y categoría de producto.
- **Descripción**:  
Enfocado en identificar patrones de ventas según ubicación geográfica (provincia, municipio) y componentes específicos de productos (Impresora, motherboard, etc).  
Permite optimizar stock regional y estrategias comerciales localizadas.
- **Esquema**: Estrella
    - Hechos:
        - [**fact_venta_region**](#fact_venta_region)
    - Dimensiones:
        - [**dim_fecha_region**](#dim_fecha_region)
        - [**dim_sucursal_region**](#dim_sucursal_region) 
        - [**dim_producto_categoria**](#dim_producto_categoria) 

### **Compras por Provincia de Proveedor**
- **Proceso Empresarial**: Optimización de compras según origen geográfico de proveedores.
- **Descripción**:  
Analiza costos, plazos de entrega y calidad de productos agrupados por provincias clave. Permite identificar oportunidades de reducción de costos logísticos.
- **Esquema**: Estrella
    - Hechos:
        - [**fact_compra_provincia**](#fact_compra_provincia)
    - Dimensiones:
        - [**dim_fecha_compras**](#dim_fecha_compras)
        - [**dim_proveedor_provincia**](#dim_proveedor_provincia) 
        - [**dim_producto_compras**](#dim_producto_compras)

### **Gastos Operativos por Tipo y Localidad**
- **Proceso Empresarial**: Control de gastos operativos
- **Descripción**:  
Identifica gastos recurrentes por tipo y localidad, permitiendo optimización de costos y comparativas regionales.
- **Esquema**: Estrella
    - Hechos:
        - [**fact_gasto_localidad**](#fact_gasto_localidad)
    - Dimensiones:
        - [**dim_fecha_gasto**](#dim_fecha_gasto)
        - [**dim_sucursal_gasto**](#dim_sucursal_gasto) 
        - [**dim_tipo_gasto**](#dim_tipo_gasto)


## Enterprise Bus Matrix

| Proceso de Negocio          | dim_fecha_region | dim_sucursal_region | dim_producto_categoria | dim_fecha_compras | dim_proveedor_provincia | dim_producto_compras | dim_fecha_gasto | dim_sucursal_gasto | dim_tipo_gasto |
|-----------------------------|------------------|---------------------|------------------------|-------------------|-------------------------|----------------------|-----------------|--------------------|----------------|
| **Ventas por Región**       | ✓                | ✓                   | ✓                      |                   |                         |                      |                 |                    |                |
| **Compras por Provincia**   |                  |                     |                        | ✓                 | ✓                       | ✓                    |                 |                    |                |
| **Gastos Operativos**       |                  |                     |                        |                   |                         |                      | ✓               | ✓                  | ✓              |

## Enterprise Bus Matrix Architecture

### Ventas Region
<!-- <p align="center">   <img src="./.images/data_mart_enterprise_bus_architecture_fact_venta_region.png" width="auto" height="auto"></p> -->
<p align="center">   <img src="https://i.ibb.co/jP1Yy9gb/data-mart-enterprise-bus-architecture-fact-venta-region.png" width="auto" height="auto"></p>

[Link Imagen](https://i.ibb.co/jP1Yy9gb/data-mart-enterprise-bus-architecture-fact-venta-region.png)

### Compras Provincia
<!-- <p align="center">   <img src="./.images/data_mart_enterprise_bus_architecture_fact_compra_provincia.png" width="auto" height="auto"></p> -->
<p align="center">   <img src="https://i.ibb.co/vvQ40tLL/data-mart-enterprise-bus-architecture-fact-compra-provincia.png" width="auto" height="auto"></p>

[Link Imagen](https://i.ibb.co/vvQ40tLL/data-mart-enterprise-bus-architecture-fact-compra-provincia.png)

### Gastos Localidad
<!-- <p align="center">   <img src="./.images/data_mart_enterprise_bus_architecture_fact_gasto_localidad.png" width="auto" height="auto"></p> -->
<p align="center">   <img src="https://i.ibb.co/bMK2zzD8/data-mart-enterprise-bus-architecture-fact-gasto-localidad.png" width="auto" height="auto"></p>

[Link Imagen](https://i.ibb.co/bMK2zzD8/data-mart-enterprise-bus-architecture-fact-gasto-localidad.png)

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
    - **Conexión BD**: datamart_mda.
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
    - **Conexión BD**: datamart_mda.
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


