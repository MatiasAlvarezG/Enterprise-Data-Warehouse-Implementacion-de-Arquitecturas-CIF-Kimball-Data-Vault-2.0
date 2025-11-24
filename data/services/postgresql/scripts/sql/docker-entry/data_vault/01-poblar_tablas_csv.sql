-- #########################################################
-- # Capa RAW                                              #
-- #########################################################

-- ##############################
-- # Hubs                       #
-- ##############################

COPY hub_raw_data_empleado(EmpleadoHk, ID_empleado) FROM '/home/DATA/Hubs/hub_raw_data_empleado.csv' DELIMITER ',' CSV HEADER;
COPY hub_raw_data_ventas(VentaHk, IdVenta) FROM '/home/DATA/Hubs/hub_raw_data_ventas.csv' DELIMITER ',' CSV HEADER;
COPY hub_raw_data_gasto(GastoHk, IdGasto) FROM '/home/DATA/Hubs/hub_raw_data_gasto.csv' DELIMITER ',' CSV HEADER;
COPY hub_raw_data_sucursales(SucursalHk, ID) FROM '/home/DATA/Hubs/hub_raw_data_sucursales.csv' DELIMITER ',' CSV HEADER;
COPY hub_raw_data_canalventas(CanalVentaHk, CODIGO) FROM '/home/DATA/Hubs/hub_raw_data_canalventas.csv' DELIMITER ',' CSV HEADER;
COPY hub_raw_data_tipo_producto(TipoProductoHk, IdTipoProducto) FROM '/home/DATA/Hubs/hub_raw_data_tipo_producto.csv' DELIMITER ',' CSV HEADER;
COPY hub_raw_data_clientes(ClienteHk, ID) FROM '/home/DATA/Hubs/hub_raw_data_clientes.csv' DELIMITER ',' CSV HEADER;
COPY hub_raw_data_tipogasto(TipoGastoHk, IdTipoGasto) FROM '/home/DATA/Hubs/hub_raw_data_tipogasto.csv' DELIMITER ',' CSV HEADER;
COPY hub_raw_data_producto(ProductoHk, IdProducto) FROM '/home/DATA/Hubs/hub_raw_data_producto.csv' DELIMITER ',' CSV HEADER;
COPY hub_raw_data_compra(CompraHk, IdCompra) FROM '/home/DATA/Hubs/hub_raw_data_compra.csv' DELIMITER ',' CSV HEADER;
COPY hub_raw_data_proveedores(ProveedorHk, IDProveedor) FROM '/home/DATA/Hubs/hub_raw_data_proveedores.csv' DELIMITER ',' CSV HEADER;
COPY hub_raw_data_fecha(FechaHk, IdFecha) FROM '/home/DATA/Hubs/hub_raw_data_fecha.csv' DELIMITER ',' CSV HEADER;

-- ##############################
-- # Links                      #
-- ##############################

COPY link_raw_data_venta_empleado(VentaHk, EmpleadoHk) FROM '/home/DATA/Links/link_raw_data_venta_empleado.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_venta_producto(VentaHk, ProductoHk) FROM '/home/DATA/Links/link_raw_data_venta_producto.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_venta_fecha(VentaHk, FechaHk) FROM '/home/DATA/Links/link_raw_data_venta_fecha.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_venta_entrega(VentaHk, FechaHk) FROM '/home/DATA/Links/link_raw_data_venta_entrega.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_venta_canal(VentaHk, CanalVentaHk) FROM '/home/DATA/Links/link_raw_data_venta_canal.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_venta_cliente(VentaHk, ClienteHk) FROM '/home/DATA/Links/link_raw_data_venta_cliente.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_compra_producto(CompraHk, ProductoHk) FROM '/home/DATA/Links/link_raw_data_compra_producto.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_compra_proveedor(CompraHk, ProveedorHk) FROM '/home/DATA/Links/link_raw_data_compra_proveedor.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_compra_fecha(CompraHk, FechaHk) FROM '/home/DATA/Links/link_raw_data_compra_fecha.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_gasto_tipogasto(GastoHk, TipoGastoHk) FROM '/home/DATA/Links/link_raw_data_gasto_tipogasto.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_gasto_sucursal(GastoHk, SucursalHk) FROM '/home/DATA/Links/link_raw_data_gasto_sucursal.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_gasto_fecha(GastoHk, FechaHk) FROM '/home/DATA/Links/link_raw_data_gasto_fecha.csv' DELIMITER ',' CSV HEADER;
COPY link_raw_data_tipoproducto(ProductoHk, TipoProductoHk) FROM '/home/DATA/Links/link_raw_data_tipoproducto.csv' DELIMITER ',' CSV HEADER;

-- ##############################
-- # Satellites                 #
-- ##############################

COPY sat_raw_data_gasto_detalle(GastoHk, Monto, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_gasto_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_raw_data_tipo_producto_detalle(TipoProductoHk, TipoProducto, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_tipo_producto_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_raw_data_producto_detalle(ProductoHk, Producto, Precio, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_producto_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_raw_data_empleado_detalle(EmpleadoHk, Apellido, Nombre, Sucursal, Sector, Cargo, Salario, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_empleado_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_raw_data_sucursal_detalle(SucursalHk, Sucursal, Direccion, Localidad, Provincia, Latitud, Longitud, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_sucursal_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_raw_data_cliente_detalle(ClienteHk, Provincia, Nombre_y_Apellido, Domicilio, Edad, Localidad, X, Y, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_cliente_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_raw_data_canal_venta_detalle(CanalVentaHk, DESCRIPCION, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_canal_venta_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_raw_data_tipo_gasto_detalle(TipoGastoHk, Descripcion, Monto_Aproximado, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_tipo_gasto_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_raw_data_proveedor_detalle(ProveedorHk, Nombre, Address, City, State, Country, departamen, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_proveedor_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_raw_data_compra_detalle(CompraHk, Cantidad, Precio, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_compra_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_raw_data_sat_venta_detalle(VentaHk, Precio, Cantidad, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_sat_venta_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_raw_data_fecha_detalle(FechaHk, Fecha, Dia, Mes, Anio, Nombre_Dia, Numero_Dia_Semana, Nombre_Mes, Num_Semana_Anio, Periodo, Trimestre, Feriado, HashDiff) FROM '/home/DATA/Satellite/sat_raw_data_fecha_detalle.csv' DELIMITER ',' CSV HEADER;

-- #########################################################
-- # Capa de Negocio                                       #
-- #########################################################

-- ##############################
-- # Hubs                       #
-- ##############################

COPY hub_proveedor(ProveedorHk, IdProveedor) FROM '/home/DATA/Hubs/hub_proveedor.csv' DELIMITER ',' CSV HEADER;
COPY hub_sucursal(SucursalHk, IdSucursal) FROM '/home/DATA/Hubs/hub_sucursal.csv' DELIMITER ',' CSV HEADER;
COPY hub_compra(CompraHk, IdCompra) FROM '/home/DATA/Hubs/hub_compra.csv' DELIMITER ',' CSV HEADER;
COPY hub_empleado(EmpleadoHk, IdEmpleado) FROM '/home/DATA/Hubs/hub_empleado.csv' DELIMITER ',' CSV HEADER;
COPY hub_venta(VentaHk, IdVenta) FROM '/home/DATA/Hubs/hub_venta.csv' DELIMITER ',' CSV HEADER;
COPY hub_tipo_cargo_empleado(CargoHk, IdCargo) FROM '/home/DATA/Hubs/hub_tipo_cargo_empleado.csv' DELIMITER ',' CSV HEADER;
COPY hub_tipo_canal_venta(CanalHk, IdCanal) FROM '/home/DATA/Hubs/hub_tipo_canal_venta.csv' DELIMITER ',' CSV HEADER;
COPY hub_tipo_gasto(TipoGastoHk, IdTipoGasto) FROM '/home/DATA/Hubs/hub_tipo_gasto.csv' DELIMITER ',' CSV HEADER;
COPY hub_fecha(FechaHk, IdFecha) FROM '/home/DATA/Hubs/hub_fecha.csv' DELIMITER ',' CSV HEADER;
COPY hub_gasto(GastoHk, IdGasto) FROM '/home/DATA/Hubs/hub_gasto.csv' DELIMITER ',' CSV HEADER;
COPY hub_cliente(ClienteHk, IdCliente) FROM '/home/DATA/Hubs/hub_cliente.csv' DELIMITER ',' CSV HEADER;
COPY hub_tipo_sector_empleado(SectorHk, IdSector) FROM '/home/DATA/Hubs/hub_tipo_sector_empleado.csv' DELIMITER ',' CSV HEADER;
COPY hub_producto(ProductoHk, IdProducto) FROM '/home/DATA/Hubs/hub_producto.csv' DELIMITER ',' CSV HEADER;

-- ##############################
-- # Links                      #
-- ##############################

COPY link_venta_empleado(VentaHk, EmpleadoHk) FROM '/home/DATA/Links/link_venta_empleado.csv' DELIMITER ',' CSV HEADER;
COPY link_venta_producto(VentaHk, ProductoHk) FROM '/home/DATA/Links/link_venta_producto.csv' DELIMITER ',' CSV HEADER;
COPY link_venta_fecha(VentaHk, FechaHk) FROM '/home/DATA/Links/link_venta_fecha.csv' DELIMITER ',' CSV HEADER;
COPY link_compra_producto(CompraHk, ProductoHk) FROM '/home/DATA/Links/link_compra_producto.csv' DELIMITER ',' CSV HEADER;
COPY link_gasto_tipogasto(GastoHk, TipoGastoHk) FROM '/home/DATA/Links/link_gasto_tipogasto.csv' DELIMITER ',' CSV HEADER;
COPY link_venta_entrega(VentaHk, FechaHk) FROM '/home/DATA/Links/link_venta_entrega.csv' DELIMITER ',' CSV HEADER;
COPY link_gasto_sucursal(GastoHk, SucursalHk) FROM '/home/DATA/Links/link_gasto_sucursal.csv' DELIMITER ',' CSV HEADER;
COPY link_venta_canal(VentaHk, CanalHk) FROM '/home/DATA/Links/link_venta_canal.csv' DELIMITER ',' CSV HEADER;
COPY link_venta_cliente(VentaHk, ClienteHk) FROM '/home/DATA/Links/link_venta_cliente.csv' DELIMITER ',' CSV HEADER;
COPY link_compra_proveedor(CompraHk, ProveedorHk) FROM '/home/DATA/Links/link_compra_proveedor.csv' DELIMITER ',' CSV HEADER;
COPY link_empleado_trabajo(EmpleadoSectorCargoHk, EmpleadoHk, SectorHk, CargoHk) FROM '/home/DATA/Links/link_empleado_trabajo.csv' DELIMITER ',' CSV HEADER;
COPY link_compra_fecha(CompraHk, FechaHk) FROM '/home/DATA/Links/link_compra_fecha.csv' DELIMITER ',' CSV HEADER;
COPY link_gasto_fecha(GastoHk, FechaHk) FROM '/home/DATA/Links/link_gasto_fecha.csv' DELIMITER ',' CSV HEADER;
COPY link_empleado_sucursal(LinkEmpSucHk, EmpleadoHk, SucursalHk) FROM '/home/DATA/Links/link_empleado_sucursal.csv' DELIMITER ',' CSV HEADER;

-- ##############################
-- # Satellites                 #
-- ##############################

COPY sat_proveedor_direccion_detalle(ProveedorHk, Direccion, Localidad, Provincia, Pais, Partido, Municipio, MunicipioIndec, Latitud, Longitud, HashDiff) FROM '/home/DATA/Satellite/sat_proveedor_direccion_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_gasto_detalle(GastoHk, Monto, Outlier, HashDiff) FROM '/home/DATA/Satellite/sat_gasto_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle_fuente_poder(ProductoHk, Potencia_Total, Potencia_Combinada_W_3V, Potencia_Combinada_W_12V_POS, Potencia_Combinada_W_5V, Potencia_Combinada_W_12V_NEG, Amperaje_3V, Amperaje_12V_POS, Amperaje_12V_NEG, Amperaje_5V, Es_Modular, Peso_KG, Cantidad_Conectores_MotherBoard, Cantidad_Conectores_CPU, Cantidad_Conectores_SATA, Cantidad_Conectores_Molex, Cantidad_Conectores_Floppy, Ventilador, Tiene_Certificacion, Certificacion, Formato, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle_fuente_poder.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle_motherboard(ProductoHk, Socket, Chipset, TipoMemoriaRAM, MemoriaMaxGB, MemoriaVelocidadMAXMHz, Memoria_OC, GraficoIntegrado, TipoAlmacenamiento, TipoCanalAudio, Formato, CantidadPuertosLAN, SoportaBlueTooth, CantidadPuertosAlmacenamiento, CantidadUSB_2_0, CantidadUSB_3_0, CantidadUSB_3_1, CantidadHDMI, CantidadVGA, CantidadDisplayPort, CantidadDVI, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle_motherboard.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle_protector(ProductoHk, Es_Para, Tipo, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle_protector.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle(ProductoHk, Producto, Componente, Marca, Modelo, Color, TipoProducto, Precio, Producto_Descartado, TipoProducto_Descartado, Largo, Ancho, Alto, Unidad_Dimension, Caracteristica, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle_memoria(ProductoHk, TipoMemoria, Estandar, Capacidad, Velocidad, Unidad_Velocidad, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle_memoria.csv' DELIMITER ',' CSV HEADER;
COPY sat_empleado_detalle(EmpleadoHk, Apellido, Nombre, Descartado, Activo, HashDiff) FROM '/home/DATA/Satellite/sat_empleado_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_sucursal_direccion_detalle(SucursalHk, Direccion_Completa, Direccion, Numero_Direccion, Municipio, MunicipioIndec, Provincia, Localidad, Partido, Latitud, Longitud, HashDiff) FROM '/home/DATA/Satellite/sat_sucursal_direccion_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_sucursal_detalle(SucursalHk, Sucursal, Numero_Sucursal, Sucursal_Completa, Descartado, HashDiff) FROM '/home/DATA/Satellite/sat_sucursal_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_cliente_detalle(ClienteHk, Nombre_1, Nombre_2, Apellido_1, Apellido_2, Año_Aprox_Nacimiento, Descartado, HashDiff) FROM '/home/DATA/Satellite/sat_cliente_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_fecha_detalle(FechaHk, Fecha, Dia, Mes, Anio, Nombre_Dia, Numero_Dia_Semana, Nombre_Mes, Num_Semana_Anio, Periodo, Trimestre, Feriado, HashDiff) FROM '/home/DATA/Satellite/sat_fecha_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_compra_detalle(CompraHk, Precio, Cantidad, Compra_Total, Outlier, HashDiff) FROM '/home/DATA/Satellite/sat_compra_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle_lector_optico(ProductoHk, TipoLectora, Es_Externo, Estandar, Velocidad_X, Lee_CD, Graba_CD, Lee_DVD, Graba_DVD, Lee_BR, Graba_BR, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle_lector_optico.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle_gabinete(ProductoHk, Con_Fuente, Formato, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle_gabinete.csv' DELIMITER ',' CSV HEADER;
COPY sat_canal_venta_detalle(CanalHk, Descripcion, HashDiff) FROM '/home/DATA/Satellite/sat_canal_venta_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle_impresora(ProductoHk, TipoImpresora, Fecha_Lanzamiento, Es_Color, Es_multifuncion, Peso_KG, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle_impresora.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle_parlante(ProductoHk, Bluetooth, Jack, Resistencia_Agua, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle_parlante.csv' DELIMITER ',' CSV HEADER;
COPY sat_cliente_direccion_detalle(ClienteHk, Municipio, MunicipioIndec, Provincia, Localidad, Partido, Latitud, Longitud, HashDiff) FROM '/home/DATA/Satellite/sat_cliente_direccion_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_sector_empleado_detalle(SectorHk, Sector, HashDiff) FROM '/home/DATA/Satellite/sat_sector_empleado_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_venta_detalle(VentaHk, Precio, Cantidad, Compra_Total, Cant_Dias_Entrega, Outlier, HashDiff) FROM '/home/DATA/Satellite/sat_venta_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle_limpieza(ProductoHk, Cantidad, Unidad_Medida, Para_Componentes, Para_LCD, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle_limpieza.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle_disco_duro(ProductoHk, TipoAlmacenamiento, Capacidad, Unidad_Capacidad, Estandar, Rotacion_Disco, Velocidad_Escritura_MBs, Velocidad_Lectura_MBs, Formato_Pulgadas, Cache_MB, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle_disco_duro.csv' DELIMITER ',' CSV HEADER;
COPY sat_proveedor_detalle(ProveedorHk, Nombre, Tipo_Sociedad, Descartado, HashDiff) FROM '/home/DATA/Satellite/sat_proveedor_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_tipo_gasto_detalle(TipoGastoHk, Descripcion, HashDiff) FROM '/home/DATA/Satellite/sat_tipo_gasto_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_cargo_empleado_detalle(CargoHk, Cargo, HashDiff) FROM '/home/DATA/Satellite/sat_cargo_empleado_detalle.csv' DELIMITER ',' CSV HEADER;
COPY sat_producto_detalle_transporte(ProductoHk, TipoBolso, Es_Para, HashDiff) FROM '/home/DATA/Satellite/sat_producto_detalle_transporte.csv' DELIMITER ',' CSV HEADER;
COPY sat_empleado_sucursal_detalle_link(LinkEmpSucHk, Salario, Moneda, Tipo_Contrato, HashDiff) FROM '/home/DATA/Satellite/sat_empleado_sucursal_detalle_link.csv' DELIMITER ',' CSV HEADER;