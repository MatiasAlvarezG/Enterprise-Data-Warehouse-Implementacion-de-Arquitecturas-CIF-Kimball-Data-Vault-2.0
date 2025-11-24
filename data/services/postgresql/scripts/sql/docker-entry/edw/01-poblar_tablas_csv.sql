-- Se desactiva los chequeos y reglas
SET session_replication_role = replica;


-- Catalogos
COPY tipo_provincia (idprovincia, provincia) FROM '/home/DATA/Catalogos/tipo_provincia.csv' DELIMITER ',' CSV HEADER;
COPY tipo_partido (idpartido, idprovincia, partido) FROM '/home/DATA/Catalogos/tipo_partido.csv' DELIMITER ',' CSV HEADER;
COPY tipo_municipio_indec (idmunicipioindec, municipioindec) FROM '/home/DATA/Catalogos/tipo_municipio_indec.csv' DELIMITER ',' CSV HEADER;
COPY tipo_municipio (idmunicipio, municipio) FROM '/home/DATA/Catalogos/tipo_municipio.csv' DELIMITER ',' CSV HEADER;
COPY tipo_localidad (idlocalidad, idmunicipioindec, idmunicipio, idpartido, idprovincia, localidad) FROM '/home/DATA/Catalogos/tipo_localidad.csv' DELIMITER ',' CSV HEADER;
COPY tipo_producto (idtipoproducto, tipoproducto, descartado) FROM '/home/DATA/Catalogos/tipo_producto.csv' DELIMITER ',' CSV HEADER;
COPY tipo_marca (idmarca, marca) FROM '/home/DATA/Catalogos/tipo_marca.csv' DELIMITER ',' CSV HEADER;
COPY tipo_color (idcolor, color) FROM '/home/DATA/Catalogos/tipo_color.csv' DELIMITER ',' CSV HEADER;
COPY tipo_almacenamiento (idtipomemoria, nombre) FROM '/home/DATA/Catalogos/tipo_almacenamiento.csv' DELIMITER ',' CSV HEADER;
COPY tipo_impresoras (idtipoimpresora, tipoimpresora) FROM '/home/DATA/Catalogos/tipo_impresoras.csv' DELIMITER ',' CSV HEADER;
COPY tipo_formato_gabinete (idformato, formato) FROM '/home/DATA/Catalogos/tipo_formato_gabinete.csv' DELIMITER ',' CSV HEADER;
COPY tipo_socket (idcpusocket, cpu) FROM '/home/DATA/Catalogos/tipo_socket.csv' DELIMITER ',' CSV HEADER;
COPY tipo_chipset (idmbchipset, chipset) FROM '/home/DATA/Catalogos/tipo_chipset.csv' DELIMITER ',' CSV HEADER;
COPY tipo_certificacion_80_plus (idcertificacion, certificacion) FROM '/home/DATA/Catalogos/tipo_certificacion_80_plus.csv' DELIMITER ',' CSV HEADER;
COPY tipo_velocidad_ram (idvelocidad, velocidad) FROM '/home/DATA/Catalogos/tipo_velocidad_ram.csv' DELIMITER ',' CSV HEADER;
COPY tipo_bolsos (idtipobolso, tipobolso) FROM '/home/DATA/Catalogos/tipo_bolsos.csv' DELIMITER ',' CSV HEADER;
COPY tipo_protector (idtipoprotector, tipo) FROM '/home/DATA/Catalogos/tipo_protector.csv' DELIMITER ',' CSV HEADER;
COPY tipo_dispositivo_informatico (iddispositivo, dispositivo) FROM '/home/DATA/Catalogos/tipo_dispositivo_informatico.csv' DELIMITER ',' CSV HEADER;
COPY tipo_grabacion_disco_optico (idcaracteristica, nombre) FROM '/home/DATA/Catalogos/tipo_grabacion_disco_optico.csv' DELIMITER ',' CSV HEADER;
COPY tipo_sociedad_empresa (idsociedad, sociedad, sigla) FROM '/home/DATA/Catalogos/tipo_sociedad_empresa.csv' DELIMITER ',' CSV HEADER;
COPY tipo_canal_venta (idcanal, descripcion) FROM '/home/DATA/Catalogos/tipo_canal_venta.csv' DELIMITER ',' CSV HEADER;
COPY tipo_escritura_disco_optico (idcapacidadrw, puede_grabar) FROM '/home/DATA/Catalogos/tipo_escritura_disco_optico.csv' DELIMITER ',' CSV HEADER;
COPY tipo_cargo_empleado (idcargo, cargo) FROM '/home/DATA/Catalogos/tipo_cargo_empleado.csv' DELIMITER ',' CSV HEADER;
COPY tipo_estandar (idestandar, estandar) FROM '/home/DATA/Catalogos/tipo_estandar.csv' DELIMITER ',' CSV HEADER;
COPY tipo_familia_graficos (idgpufamilia, gpufamilia) FROM '/home/DATA/Catalogos/tipo_familia_graficos.csv' DELIMITER ',' CSV HEADER;
COPY tipo_gasto (idtipogasto, descripcion) FROM '/home/DATA/Catalogos/tipo_gasto.csv' DELIMITER ',' CSV HEADER;
COPY tipo_modelo_base (idmodelobase, modelobase) FROM '/home/DATA/Catalogos/tipo_modelo_base.csv' DELIMITER ',' CSV HEADER;
COPY tipo_disco_optico (idtipodisco, nombre) FROM '/home/DATA/Catalogos/tipo_disco_optico.csv' DELIMITER ',' CSV HEADER;
COPY tipo_variante_modelo (idvariante, variante) FROM '/home/DATA/Catalogos/tipo_variante_modelo.csv' DELIMITER ',' CSV HEADER;
COPY tipo_modelo_gpu (idmodelogpu, modelo) FROM '/home/DATA/Catalogos/tipo_modelo_gpu.csv' DELIMITER ',' CSV HEADER;
COPY tipo_onboard (idgraficoonboard, idmodelogpu) FROM '/home/DATA/Catalogos/tipo_onboard.csv' DELIMITER ',' CSV HEADER;
COPY tipo_sector_empleado (idsector, sector) FROM '/home/DATA/Catalogos/tipo_sector_empleado.csv' DELIMITER ',' CSV HEADER;
COPY tipo_velocidad_escritura_lector_optico (idvelocidad, velocidad_x) FROM '/home/DATA/Catalogos/tipo_velocidad_escritura_lector_optico.csv' DELIMITER ',' CSV HEADER;
COPY tipo_fecha (idfecha, fecha, anio, mes, dia, trimestre, es_feriado) FROM '/home/DATA/Catalogos/tipo_fecha.csv' DELIMITER ',' CSV HEADER;
COPY tipo_componente (idcomponente, componente) FROM '/home/DATA/Catalogos/tipo_componente.csv' DELIMITER ',' CSV HEADER;

-- Entidades Fuertes
COPY cliente (idcliente, nombre_1, nombre_2, apellido_1, apellido_2, año_aprox_nacimiento, descartado, hashval) FROM '/home/DATA/Entidades_Fuertes/cliente.csv' DELIMITER ',' CSV HEADER;
COPY producto (idproducto, idtipoproducto, idcomponente, precio, descartado, hashval) FROM '/home/DATA/Entidades_Fuertes/producto.csv' DELIMITER ',' CSV HEADER;
COPY sucursal (idsucursal, sucursal, numero_sucursal, descartado, hashval) FROM '/home/DATA/Entidades_Fuertes/sucursal.csv' DELIMITER ',' CSV HEADER;
COPY empleado (idempleado, apellido, nombre, idsucursal, idsector, idcargo, salario, descartado, activo, hashval) FROM '/home/DATA/Entidades_Fuertes/empleado.csv' DELIMITER ',' CSV HEADER;
COPY proveedor (idproveedor, idsociedad, nombre, descartado, hashval) FROM '/home/DATA/Entidades_Fuertes/proveedor.csv' DELIMITER ',' CSV HEADER;

-- Entidades Debiles
COPY ubicacion_entidad (idprincipalentidad, nombre_entidad, idprovincia, idpartido, idmunicipio, idmunicipioindec, idlocalidad, latitud, longitud, direccion, numero, hashval) FROM '/home/DATA/Entidades_Debiles/ubicacion_entidad.csv' DELIMITER ',' CSV HEADER;

-- Hechos
COPY venta (idventa, idfecha_venta, idfecha_entrega, idcanal, idcliente, idsucursal, idempleado, idproducto, precio, cantidad, outlier, hashval) FROM '/home/DATA/Hechos/venta.csv' DELIMITER ',' CSV HEADER;
COPY compra (idcompra, idfecha, idproducto, idproveedor, cantidad, precio, outlier, hashval) FROM '/home/DATA/Hechos/compra.csv' DELIMITER ',' CSV HEADER;
COPY gasto (idgasto, idfecha, idsucursal, idtipogasto, monto, outlier, hashval) FROM '/home/DATA/Hechos/gasto.csv' DELIMITER ',' CSV HEADER;

-- Subclases
COPY producto_motherboards (idproducto, idsocket, idchipset, idestandarmemoriaram, memoriamaxgb, memoriavelocidadmaxmhz, memoria_oc, idgraficoonboard, idestandarcanalaudio, cantidadpuertoslan, soportabluetooth, idestandaralmacenamiento, cantidadpuertosalmacenamiento, cantidadusb_2_0, cantidadusb_3_0, cantidadusb_3_1, cantidadhdmi, cantidadvga, cantidaddisplayport, cantidaddvi, idformato) FROM '/home/DATA/SubClases/producto_motherboards.csv' DELIMITER ',' CSV HEADER;
COPY producto_fuente_de_poder (idproducto, potencia_total, potencia_combinada_w_3v, potencia_combinada_w_12v_pos, potencia_combinada_w_5v, potencia_combinada_w_12v_neg, amperaje_3v, amperaje_12v_pos, amperaje_12v_neg, amperaje_5v, dimensiones, es_modular, peso_kg, cantidad_conectores_motherboard, cantidad_conectores_cpu, cantidad_conectores_sata, cantidad_conectores_molex, cantidad_conectores_floppy, ventilador, tiene_certificacion, idcertificacion, idformato) FROM '/home/DATA/SubClases/producto_fuente_de_poder.csv' DELIMITER ',' CSV HEADER;
COPY producto_memoria (idproducto, idtipomemoria, idestandar, capacidad) FROM '/home/DATA/SubClases/producto_memoria.csv' DELIMITER ',' CSV HEADER;
COPY producto_disco_duro (idproducto, idtipoalmacenamiento, capacidad_gb, idestandar, rotacion_disco, velocidad_escritura_mbs, velocidad_lectura_mbs, formato_pulgadas, cache_mb) FROM '/home/DATA/SubClases/producto_disco_duro.csv' DELIMITER ',' CSV HEADER;
COPY producto_lector_optico (idproducto, idcaracteristicalectora, idvelocidadescritura, idtipointerfaz) FROM '/home/DATA/SubClases/producto_lector_optico.csv' DELIMITER ',' CSV HEADER;
COPY producto_impresoras (idproducto, idtipoimpresora, fecha_lanzamiento, es_color, es_multifuncion, peso_kg, dimensiones) FROM '/home/DATA/SubClases/producto_impresora.csv' DELIMITER ',' CSV HEADER;
COPY producto_impresora_insumos (idproducto, idcomponente) FROM '/home/DATA/SubClases/producto_impresora_insumos.csv' DELIMITER ',' CSV HEADER;
COPY producto_gabinete (idproducto, con_fuente, idformato) FROM '/home/DATA/SubClases/producto_gabinete.csv' DELIMITER ',' CSV HEADER;
COPY producto_transporte (idproducto, idtipobolso, iddispositivo) FROM '/home/DATA/SubClases/producto_transporte.csv' DELIMITER ',' CSV HEADER;
COPY producto_protector (idproducto, iddispositivo, idtipoprotector) FROM '/home/DATA/SubClases/producto_protector.csv' DELIMITER ',' CSV HEADER;
COPY producto_apoya_muñeca (idproducto, con_gel, largo, ancho, altura) FROM '/home/DATA/SubClases/producto_apoya_muñeca.csv' DELIMITER ',' CSV HEADER;
COPY producto_limpieza (idproducto, cantidad, para_componentes, para_lcd) FROM '/home/DATA/SubClases/producto_limpieza.csv' DELIMITER ',' CSV HEADER;
COPY producto_pad (idproducto, con_gel, largo, ancho, altura) FROM '/home/DATA/SubClases/producto_pad.csv' DELIMITER ',' CSV HEADER;
COPY producto_parlante (idproducto, idtipocomponente, bluetooth, jack, resistencia_agua) FROM '/home/DATA/SubClases/producto_parlante.csv' DELIMITER ',' CSV HEADER;
COPY producto_soporte (idproducto, caracteristica, largo, ancho, altura) FROM '/home/DATA/SubClases/producto_soporte.csv' DELIMITER ',' CSV HEADER;
COPY producto_generico (idproducto, idtipocomponente, caracteristica) FROM '/home/DATA/SubClases/producto_generico.csv' DELIMITER ',' CSV HEADER;
COPY producto_bases (idproducto, iddispositivo, largo, ancho, altura) FROM '/home/DATA/SubClases/producto_bases.csv' DELIMITER ',' CSV HEADER;

-- Relaciones/Puente
COPY relacion_producto_color (idproducto, idcolor) FROM '/home/DATA/Relaciones/relacion_producto_color.csv' DELIMITER ',' CSV HEADER;
COPY relacion_modelo_variante (idmodelo, idmodelobase, idvariantemodelo) FROM '/home/DATA/Relaciones/relacion_modelo_variante.csv' DELIMITER ',' CSV HEADER;
COPY relacion_producto_marca_modelo (idproducto, idmarca, idmodelo) FROM '/home/DATA/Relaciones/relacion_producto_marca_modelo.csv' DELIMITER ',' CSV HEADER;
COPY relacion_lector_optico_caracteristica_rw (idproducto, idtipodisco, idcapacidadrw) FROM '/home/DATA/Relaciones/relacion_lector_optico_caracteristica_rw.csv' DELIMITER ',' CSV HEADER;
COPY relacion_conjunto_producto (idproducto, idproductoincluido) FROM '/home/DATA/Relaciones/relacion_conjunto_producto.csv' DELIMITER ',' CSV HEADER;
COPY relacion_memoria_velocidad (idtipomemoria, idestandar, idvelocidad) FROM '/home/DATA/Relaciones/relacion_memoria_velocidad.csv' DELIMITER ',' CSV HEADER;
COPY relacion_gpu_modelo_familia (idmodelogpu, idmarca, idgpufamilia) FROM '/home/DATA/Relaciones/relacion_gpu_modelo_familia.csv' DELIMITER ',' CSV HEADER;

-- Auditoria
COPY auditoria_correccion_ids (idregistro, idoriginal, idcorrecto, entidad, razon) FROM '/home/DATA/Auditoria/auditoria_correccion_ids.csv' DELIMITER ',' CSV HEADER;
-- COPY auditoria_relacion_correlaciones (idrelacion, tablaorigen, idorigen, tabladestino, iddestino, tiporelacion) FROM '/home/DATA/Auditoria/auditoria_relacion_correlaciones.csv' DELIMITER ',' CSV HEADER;
-- COPY auditoria_control_calidad (idauditoria, idproceso, tipooperacion, tablaafectada, idregistroafectado, campoafectado, valororiginal, valorcorregido, errordetectado, criticidad, acciontomada, sistema_fuente, fechadeteccion, fechacorreccion, estado, comentarios) FROM '/home/DATA/Auditoria/auditoria_control_calidad.csv' DELIMITER ',' CSV HEADER;

-- Historica
-- COPY historico_cambios (idcambio, tablaafectada, idregistro, tipocambio, estadoanterior, estadonuevo, fechacambio, comentarios) FROM '/home/DATA/Historica/historico_cambios.csv' DELIMITER ',' CSV HEADER;

-- Soporte Cargas Incrementales
-- COPY control_cargas (idcarga, nombretabla, ultimafechacarga, registrosprocesados, estado, sistema_fuente, duracion_segundos, fechaejecucion) FROM '/home/DATA/Cargas_Incrementales/control_cargas.csv' DELIMITER ',' CSV HEADER;
COPY dependencias_carga (iddependencia, tablaprincipal, tabladependiente, prioridad) FROM '/home/DATA/Cargas_Incrementales/dependencias_carga.csv' DELIMITER ',' CSV HEADER;

-- Se estaura la configuración de FK después de carga
SET session_replication_role = DEFAULT;