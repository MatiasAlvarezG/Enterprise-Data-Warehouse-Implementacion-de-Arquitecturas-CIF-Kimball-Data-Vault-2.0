-- #########################################################
-- # Tablas Catálogo                                       #
-- #########################################################

CREATE TABLE IF NOT EXISTS tipo_sociedad_empresa (
    IdSociedad SERIAL PRIMARY KEY,
    Sociedad VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sigla VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_producto (
    IdTipoProducto SERIAL PRIMARY KEY,
    TipoProducto VARCHAR NOT NULL DEFAULT 'Desconocido',
    Descartado BOOLEAN NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_tipoproducto_descartado ON tipo_producto("descartado");

CREATE TABLE IF NOT EXISTS tipo_marca (
    IdMarca SERIAL PRIMARY KEY,
    Marca VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_color (
    IdColor SERIAL PRIMARY KEY,
    Color VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_canal_venta (
    IdCanal SERIAL PRIMARY KEY,
    Descripcion VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_cargo_empleado (
    IdCargo SERIAL PRIMARY KEY,
    Cargo VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_sector_empleado (
    IdSector SERIAL PRIMARY KEY,
    Sector VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_gasto (
    IdTipoGasto SERIAL PRIMARY KEY,
    Descripcion VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_provincia (
    IdProvincia INT PRIMARY KEY,
    Provincia VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_partido (
    IdPartido INT NOT NULL,
    IdProvincia INT NOT NULL REFERENCES tipo_provincia(IdProvincia),
    Partido VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (IdPartido, IdProvincia)
);

CREATE TABLE IF NOT EXISTS tipo_municipio (
    IdMunicipio INT PRIMARY KEY,
    Municipio VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_municipio_indec (
    IdMunicipioIndec INT PRIMARY KEY,
    MunicipioIndec VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_localidad (
    IdLocalidad BIGINT NOT NULL,
    IdMunicipioIndec INT NOT NULL,
    IdMunicipio INT NOT NULL,
    IdPartido INT NOT NULL,
    IdProvincia INT NOT NULL,
    Localidad VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (IdLocalidad, IdMunicipioIndec, IdMunicipio, IdPartido, IdProvincia),
    FOREIGN KEY (IdMunicipioIndec) REFERENCES tipo_municipio_indec(IdMunicipioIndec),
    FOREIGN KEY (IdMunicipio) REFERENCES tipo_municipio(IdMunicipio),
    FOREIGN KEY (IdPartido, IdProvincia) REFERENCES tipo_partido(IdPartido, IdProvincia)
);

CREATE INDEX idx_localidad_municipio_indec ON tipo_localidad("idmunicipioindec");
CREATE INDEX idx_localidad_municipio ON tipo_localidad("idmunicipio");
CREATE INDEX idx_localidad_partido ON tipo_localidad("idpartido");
CREATE INDEX idx_localidad_provincia ON tipo_localidad("idprovincia");

CREATE TABLE IF NOT EXISTS tipo_componente (
    IdComponente SERIAL PRIMARY KEY,
    Componente VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_almacenamiento (
    IdTipoMemoria SERIAL PRIMARY KEY,
    Nombre VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_impresoras (
    IdTipoImpresora SERIAL PRIMARY KEY,
    TipoImpresora VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_formato_gabinete ( 
    IdFormato SERIAL PRIMARY KEY,
    Formato VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_socket (
    IdCPUSocket SERIAL PRIMARY KEY,
    CPU VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_chipset (
    IdMBChipset SERIAL PRIMARY KEY,
    Chipset VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_certificacion_80_plus (
    IdCertificacion SERIAL PRIMARY KEY,
    Certificacion VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_velocidad_ram (
    IdVelocidad SERIAL PRIMARY KEY,
    Velocidad VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_bolsos (
    IdTipoBolso SERIAL PRIMARY KEY,
    TipoBolso VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_protector (
    IdTipoProtector SERIAL PRIMARY KEY,
    Tipo VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_dispositivo_informatico (
    IdDispositivo SERIAL PRIMARY KEY,
    Dispositivo VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_grabacion_disco_optico (
    IdCaracteristica SERIAL PRIMARY KEY,
    Nombre VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_escritura_disco_optico (
    IdCapacidadRW SERIAL PRIMARY KEY,
    Puede_Grabar BOOLEAN NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_estandar (
    IdEstandar SERIAL PRIMARY KEY,
    Estandar VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_familia_graficos (
    IdGPUFamilia SERIAL PRIMARY KEY,
    GPUFamilia VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_modelo_base (
    IdModeloBase SERIAL PRIMARY KEY,
    ModeloBase VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_variante_modelo (
    IdVariante SERIAL PRIMARY KEY,
    Variante VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_disco_optico (
    IdTipoDisco SERIAL PRIMARY KEY,
    Nombre VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_modelo_gpu (
    IdModeloGPU SERIAL PRIMARY KEY,
    Modelo VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_velocidad_escritura_lector_optico (
    IdVelocidad SERIAL PRIMARY KEY,
    Velocidad_X VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS tipo_onboard (
    IdGraficoOnboard SERIAL PRIMARY KEY,
    IdModeloGPU INT NOT NULL REFERENCES tipo_modelo_gpu(IdModeloGPU),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_onboard_modelo ON tipo_onboard("idmodelogpu");


CREATE TABLE IF NOT EXISTS tipo_fecha (
    IdFecha SERIAL PRIMARY KEY,
    Fecha  DATE NOT NULL, 
    Anio INT NOT NULL,
    Mes INT NOT NULL CHECK (Mes BETWEEN 1 AND 12),
    Dia INT NOT NULL CHECK (Dia BETWEEN 1 AND 31),
    Trimestre INT NOT NULL CHECK (Trimestre BETWEEN 1 AND 4),
    Es_Feriado BOOLEAN NOT NULL,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_fecha_fecha ON tipo_fecha(fecha);
CREATE INDEX idx_fecha_anio ON tipo_fecha("anio");
CREATE INDEX idx_fecha_anio_mes ON tipo_fecha("anio", "mes");
CREATE INDEX idx_fecha_feriado ON tipo_fecha("es_feriado");

-- #########################################################
-- # Entidades Fuertes                                     #
-- #########################################################

CREATE TABLE IF NOT EXISTS cliente (
    IdCliente SERIAL PRIMARY KEY,
    Nombre_1 VARCHAR NOT NULL DEFAULT 'Desconocido',
    Nombre_2 VARCHAR NOT NULL DEFAULT 'Desconocido',
    Apellido_1 VARCHAR NOT NULL DEFAULT 'Desconocido',
    Apellido_2 VARCHAR NOT NULL DEFAULT 'Desconocido',
    Año_Aprox_Nacimiento INT NOT NULL CHECK ("año_aprox_nacimiento" >= 1900), 
    Descartado BOOLEAN NOT NULL DEFAULT FALSE,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    FechaModificacion DATE DEFAULT NULL,
    Vigente BIT(1) DEFAULT B'1',
    HashVal VARCHAR(64) DEFAULT NULL
);

CREATE INDEX idx_cliente_anio_nacimiento ON cliente("año_aprox_nacimiento");
CREATE INDEX idx_cliente_descartado ON cliente("descartado");

CREATE TABLE IF NOT EXISTS producto (
    IdProducto SERIAL PRIMARY KEY,
    IdTipoProducto INT NOT NULL REFERENCES tipo_producto(IdTipoProducto),
    IdComponente INT NOT NULL REFERENCES tipo_componente(IdComponente),
    Precio DECIMAL(12,2) NOT NULL CHECK (Precio >= -1),
    Descartado BOOLEAN NOT NULL DEFAULT FALSE,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    FechaModificacion DATE DEFAULT NULL,
    Vigente BIT(1) DEFAULT B'1',
    HashVal VARCHAR(64) DEFAULT NULL
);

CREATE INDEX idx_producto_tipo ON producto("idtipoproducto");
CREATE INDEX idx_producto_componente ON producto("idcomponente");
CREATE INDEX idx_producto_precio ON producto("precio");
CREATE INDEX idx_producto_descartado ON producto("descartado");

CREATE TABLE IF NOT EXISTS sucursal (
    IdSucursal SERIAL PRIMARY KEY,
    Sucursal VARCHAR NOT NULL DEFAULT 'Desconocido',
    Numero_Sucursal INT NOT NULL CHECK (Numero_Sucursal > 0),
    Descartado BOOLEAN NOT NULL DEFAULT FALSE,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    FechaModificacion DATE DEFAULT NULL,
    Vigente BIT(1) DEFAULT B'1',
    HashVal VARCHAR(64) DEFAULT NULL
);

CREATE INDEX idx_sucursal_numero ON sucursal("numero_sucursal");
CREATE INDEX idx_sucursal_descartado ON sucursal("descartado");

CREATE TABLE IF NOT EXISTS empleado (
    IdEmpleado SERIAL PRIMARY KEY,
    Apellido VARCHAR NOT NULL DEFAULT 'Desconocido',
    Nombre VARCHAR NOT NULL DEFAULT 'Desconocido',
    IdSucursal INT NOT NULL REFERENCES sucursal(IdSucursal),
    IdSector INT NOT NULL REFERENCES tipo_sector_empleado(IdSector),
    IdCargo INT NOT NULL REFERENCES tipo_cargo_empleado(IdCargo),
    Salario DECIMAL(12,2) NOT NULL CHECK (Salario >= 0),
    Descartado BOOLEAN NOT NULL DEFAULT FALSE,
    Activo BOOLEAN NOT NULL DEFAULT TRUE,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    FechaModificacion DATE DEFAULT NULL,
    Vigente BIT(1) DEFAULT B'1',
    HashVal VARCHAR(64) DEFAULT NULL
);

CREATE INDEX idx_empleado_sucursal ON empleado("idsucursal");
CREATE INDEX idx_empleado_sector ON empleado("idsector");
CREATE INDEX idx_empleado_cargo ON empleado("idcargo");
CREATE INDEX idx_empleado_activo ON empleado("activo");
CREATE INDEX idx_empleado_descartado ON empleado("descartado");

CREATE TABLE IF NOT EXISTS proveedor (
    IdProveedor SERIAL PRIMARY KEY,
    Nombre VARCHAR NOT NULL DEFAULT 'Desconocido',
    IdSociedad INT NOT NULL REFERENCES tipo_sociedad_empresa(IdSociedad),
    Descartado BOOLEAN NOT NULL DEFAULT FALSE,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    FechaModificacion DATE DEFAULT NULL,
    Vigente BIT(1) DEFAULT B'1',
    HashVal VARCHAR(64) DEFAULT NULL
);

CREATE INDEX idx_proveedor_sociedad ON proveedor("idsociedad");
CREATE INDEX idx_proveedor_descartado ON proveedor("descartado");

-- #########################################################
-- # Entidades Debiles                                     #
-- #########################################################

CREATE TABLE IF NOT EXISTS ubicacion_entidad (
    IdPrincipalEntidad INT NOT NULL,
    Nombre_Entidad VARCHAR NOT NULL CHECK (Nombre_Entidad IN ('Cliente', 'Proveedor', 'Sucursal')),
    IdProvincia INT NOT NULL,
    IdPartido INT NOT NULL,
    IdMunicipio INT NOT NULL,
    IdMunicipioIndec INT NOT NULL,
    IdLocalidad BIGINT NOT NULL,
    Latitud VARCHAR(13) NOT NULL DEFAULT '90.00000000',
    Longitud VARCHAR(13) NOT NULL DEFAULT '-180.00000000',
    Direccion VARCHAR NOT NULL DEFAULT 'Desconocido',
    Numero INT NOT NULL CHECK (Numero >= -1),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    FechaModificacion DATE DEFAULT NULL,
    Vigente BIT(1) DEFAULT B'1',
    HashVal VARCHAR(64) DEFAULT NULL,
    PRIMARY KEY (IdPrincipalEntidad, Nombre_Entidad),
    FOREIGN KEY (IdProvincia) REFERENCES tipo_provincia(IdProvincia),
    FOREIGN KEY (IdPartido, IdProvincia) REFERENCES tipo_partido(IdPartido, IdProvincia),
    FOREIGN KEY (IdMunicipio) REFERENCES tipo_municipio(IdMunicipio),
    FOREIGN KEY (IdMunicipioIndec) REFERENCES tipo_municipio_indec(IdMunicipioIndec),
    FOREIGN KEY (IdLocalidad, IdMunicipioIndec, IdMunicipio, IdPartido, IdProvincia) 
        REFERENCES tipo_localidad(IdLocalidad, IdMunicipioIndec, IdMunicipio, IdPartido, IdProvincia)
);

CREATE INDEX idx_ubicacion_entidad_nombre ON ubicacion_entidad("nombre_entidad");
CREATE INDEX idx_ubicacion_entidad_provincia ON ubicacion_entidad("idprovincia");
CREATE INDEX idx_ubicacion_entidad_partido ON ubicacion_entidad("idpartido");
CREATE INDEX idx_ubicacion_entidad_municipio ON ubicacion_entidad("idmunicipio");
CREATE INDEX idx_ubicacion_entidad_municipio_indec ON ubicacion_entidad("idmunicipioindec");
CREATE INDEX idx_ubicacion_entidad_localidad ON ubicacion_entidad("idlocalidad");
CREATE INDEX idx_ubicacion_geografica ON ubicacion_entidad("latitud", "longitud");

-- #########################################################
-- # Hechos                                                #
-- #########################################################
CREATE TABLE IF NOT EXISTS venta (
    IdVenta SERIAL PRIMARY KEY,
    IdFecha_Venta INT NOT NULL REFERENCES tipo_fecha(IdFecha),
    IdFecha_Entrega INT NOT NULL REFERENCES tipo_fecha(IdFecha),
    IdCanal INT NOT NULL REFERENCES tipo_canal_venta(IdCanal),
    IdCliente INT NOT NULL REFERENCES cliente(IdCliente),
    IdSucursal INT NOT NULL REFERENCES sucursal(IdSucursal),
    IdEmpleado INT NOT NULL REFERENCES empleado(IdEmpleado),
    IdProducto INT NOT NULL REFERENCES producto(IdProducto),
    Precio DECIMAL(12,2) NOT NULL CHECK (Precio >= -1),
    Cantidad INT NOT NULL CHECK (Cantidad >= 1),
    Outlier BOOLEAN NOT NULL DEFAULT FALSE,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    HashVal VARCHAR(64) DEFAULT NULL
);

CREATE INDEX idx_venta_fecha ON venta("idfecha_venta");
CREATE INDEX idx_venta_cliente ON venta("idcliente");
CREATE INDEX idx_venta_sucursal ON venta("idsucursal");
CREATE INDEX idx_venta_empleado ON venta("idempleado");
CREATE INDEX idx_venta_producto ON venta("idproducto");
CREATE INDEX idx_venta_outlier ON venta(outlier);

CREATE TABLE IF NOT EXISTS compra (
    IdCompra SERIAL PRIMARY KEY,
    IdFecha INT NOT NULL REFERENCES tipo_fecha(IdFecha),
    IdProducto INT NOT NULL REFERENCES producto(IdProducto),
    IdProveedor INT NOT NULL REFERENCES proveedor(IdProveedor),
    Cantidad INT NOT NULL CHECK (Cantidad >= 1),
    Precio DECIMAL(12,2) NOT NULL CHECK (Precio >= -1),
    Outlier BOOLEAN NOT NULL DEFAULT FALSE,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    HashVal VARCHAR(64) DEFAULT NULL
);

CREATE INDEX idx_compra_fecha ON compra("idfecha");
CREATE INDEX idx_compra_producto ON compra("idproducto");
CREATE INDEX idx_compra_proveedor ON compra("idproveedor");
CREATE INDEX idx_compra_outlier ON compra(outlier);

CREATE TABLE IF NOT EXISTS gasto (
    IdGasto SERIAL PRIMARY KEY,
    IdFecha INT NOT NULL REFERENCES tipo_fecha(IdFecha),
    IdSucursal INT NOT NULL REFERENCES sucursal(IdSucursal),
    IdTipoGasto INT NOT NULL REFERENCES tipo_gasto(IdTipoGasto),
    Monto DECIMAL(12,2) NOT NULL CHECK (Monto >= -1),
    Outlier BOOLEAN NOT NULL DEFAULT FALSE,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    HashVal VARCHAR(64) DEFAULT NULL
);

CREATE INDEX idx_gasto_fecha ON gasto("idfecha");
CREATE INDEX idx_gasto_sucursal ON gasto("idsucursal");
CREATE INDEX idx_gasto_tipo ON gasto("idtipogasto");
CREATE INDEX idx_gasto_outlier ON gasto("outlier");

-- #########################################################
-- # SubClases / Jerarquía                                 #
-- #########################################################
CREATE TABLE IF NOT EXISTS producto_motherboards (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdSocket INT NOT NULL REFERENCES tipo_socket(IdCPUSocket),
    IdChipset INT NOT NULL REFERENCES tipo_chipset(IdMBChipset),
    IdEstandarMemoriaRAM INT NOT NULL REFERENCES tipo_estandar(IdEstandar),
    MemoriaMaxGB INT NOT NULL CHECK (MemoriaMaxGB >= 1),
    MemoriaVelocidadMAXMHz INT NOT NULL CHECK (MemoriaVelocidadMAXMHz >= 1),
    Memoria_OC BOOLEAN NOT NULL,
    IdGraficoOnboard INT NOT NULL REFERENCES tipo_onboard(IdGraficoOnboard),
    IdEstandarCanalAudio INT NOT NULL REFERENCES tipo_estandar(IdEstandar),
    CantidadPuertosLAN INT NOT NULL CHECK (CantidadPuertosLAN >= 0),
    SoportaBlueTooth BOOLEAN NOT NULL,
    IdEstandarAlmacenamiento INT NOT NULL REFERENCES tipo_estandar(IdEstandar),
    CantidadPuertosAlmacenamiento INT NOT NULL CHECK (CantidadPuertosAlmacenamiento >= 0),
    CantidadUSB_2_0 INT NOT NULL CHECK (CantidadUSB_2_0 >= 0),
    CantidadUSB_3_0 INT NOT NULL CHECK (CantidadUSB_3_0 >= 0),
    CantidadUSB_3_1 INT NOT NULL CHECK (CantidadUSB_3_1 >= 0),
    CantidadHDMI INT NOT NULL CHECK (CantidadHDMI >= 0),
    CantidadVGA INT NOT NULL CHECK (CantidadVGA >= 0),
    CantidadDisplayPort INT NOT NULL CHECK (CantidadDisplayPort >= 0),
    CantidadDVI INT NOT NULL CHECK (CantidadDVI >= 0),
    IdFormato INT NOT NULL REFERENCES tipo_formato_gabinete(IdFormato),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_motherboard_socket ON producto_motherboards("idsocket");
CREATE INDEX idx_motherboard_chipset ON producto_motherboards("idchipset");
CREATE INDEX idx_motherboard_formato ON producto_motherboards("idformato");

CREATE TABLE IF NOT EXISTS producto_fuente_de_poder (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    Potencia_Total INT NOT NULL CHECK (Potencia_Total > 0),
    Potencia_Combinada_W_3V INT NOT NULL CHECK (Potencia_Combinada_W_3V >= 0),
    Potencia_Combinada_W_12V_POS INT NOT NULL CHECK (Potencia_Combinada_W_12V_POS >= 0),
    Potencia_Combinada_W_5V INT NOT NULL CHECK (Potencia_Combinada_W_5V >= 0),
    Potencia_Combinada_W_12V_NEG INT NOT NULL CHECK (Potencia_Combinada_W_12V_NEG >= 0),
    Amperaje_3V INT NOT NULL CHECK (Amperaje_3V >= 0),
    Amperaje_12V_POS INT NOT NULL CHECK (Amperaje_12V_POS >= 0),
    Amperaje_12V_NEG DECIMAL(5,2) NOT NULL CHECK (Amperaje_12V_NEG >= 0),
    Amperaje_5V INT NOT NULL CHECK (Amperaje_5V >= 0),
    Dimensiones VARCHAR NOT NULL DEFAULT 'Desconocido',
    Es_Modular BOOLEAN NOT NULL DEFAULT FALSE,
    Peso_KG DECIMAL(5,2) NOT NULL CHECK (Peso_KG > 0),
    Cantidad_Conectores_MotherBoard INT NOT NULL CHECK (Cantidad_Conectores_MotherBoard >= 0),
    Cantidad_Conectores_CPU INT NOT NULL CHECK (Cantidad_Conectores_CPU >= 0),
    Cantidad_Conectores_SATA INT NOT NULL CHECK (Cantidad_Conectores_SATA >= 0),
    Cantidad_Conectores_Molex INT NOT NULL CHECK (Cantidad_Conectores_Molex >= 0),
    Cantidad_Conectores_Floppy INT NOT NULL CHECK (Cantidad_Conectores_Floppy >= 0),
    Ventilador VARCHAR NOT NULL DEFAULT 'Desconocido',
    Tiene_Certificacion BOOLEAN NOT NULL DEFAULT FALSE,
    IdCertificacion INT REFERENCES tipo_certificacion_80_plus(IdCertificacion),
    IdFormato INT NOT NULL REFERENCES tipo_formato_gabinete(IdFormato), 
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_fuente_potencia ON producto_fuente_de_poder("potencia_total");
CREATE INDEX idx_fuente_certificacion ON producto_fuente_de_poder("idcertificacion");
CREATE INDEX idx_fuente_formato ON producto_fuente_de_poder("idformato");

CREATE TABLE IF NOT EXISTS producto_memoria (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdTipoMemoria INT NOT NULL REFERENCES tipo_almacenamiento(IdTipoMemoria),
    IdEstandar INT NOT NULL REFERENCES tipo_estandar(IdEstandar),
    Capacidad VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_memoria_tipo ON producto_memoria("idtipomemoria");
CREATE INDEX idx_memoria_estandar ON producto_memoria("idestandar");

CREATE TABLE IF NOT EXISTS producto_disco_duro (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdTipoAlmacenamiento INT NOT NULL REFERENCES tipo_almacenamiento(IdTipoMemoria),
    Capacidad_GB INT NOT NULL CHECK (Capacidad_GB >= -1),
    IdEstandar INT NOT NULL REFERENCES tipo_estandar(IdEstandar),
    Rotacion_Disco INT NOT NULL CHECK (Rotacion_Disco >= 0),
    Velocidad_Escritura_MBs INT NOT NULL CHECK (Velocidad_Escritura_MBs >= -1),
    Velocidad_Lectura_MBs INT NOT NULL CHECK (Velocidad_Lectura_MBs >= -1),
    Formato_Pulgadas DECIMAL(3,1) NOT NULL CHECK (Formato_Pulgadas >= -1),
    Cache_MB INT NOT NULL CHECK (Cache_MB >= -1),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_disco_tipo ON producto_disco_duro("idtipoalmacenamiento");
CREATE INDEX idx_disco_capacidad ON producto_disco_duro("capacidad_gb");
CREATE INDEX idx_disco_rotacion ON producto_disco_duro("rotacion_disco");

CREATE TABLE IF NOT EXISTS producto_lector_optico (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdCaracteristicaLectora INT NOT NULL REFERENCES tipo_grabacion_disco_optico(IdCaracteristica),
    IdVelocidadEscritura INT NOT NULL REFERENCES tipo_velocidad_escritura_lector_optico(IdVelocidad),
    IdTipoInterfaz INT NOT NULL REFERENCES tipo_estandar(IdEstandar),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_lector_caracteristica ON producto_lector_optico("idcaracteristicalectora");
CREATE INDEX idx_lector_velocidad ON producto_lector_optico("idvelocidadescritura");
CREATE INDEX idx_lector_interfaz ON producto_lector_optico("idtipointerfaz");

CREATE TABLE IF NOT EXISTS producto_impresoras (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdTipoImpresora INT NOT NULL REFERENCES tipo_impresoras(IdTipoImpresora),
    Fecha_Lanzamiento DATE,
    Es_Color BOOLEAN NOT NULL DEFAULT FALSE,
    Es_multifuncion BOOLEAN NOT NULL DEFAULT FALSE,
    Peso_KG DECIMAL(5,2) NOT NULL CHECK (Peso_KG > 0),
    Dimensiones VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_impresora_tipo ON producto_impresoras("idtipoimpresora");
CREATE INDEX idx_impresora_color ON producto_impresoras("es_color");
CREATE INDEX idx_impresora_multifuncion ON producto_impresoras("es_multifuncion");

CREATE TABLE IF NOT EXISTS producto_impresora_insumos (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdComponente INT NOT NULL REFERENCES tipo_componente(IdComponente),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_insumo_componente ON producto_impresora_insumos("idcomponente");

CREATE TABLE IF NOT EXISTS producto_gabinete (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdFormato INT NOT NULL REFERENCES tipo_formato_gabinete(IdFormato), 
    Con_Fuente BOOLEAN NOT NULL DEFAULT FALSE,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_gabinete_formato ON producto_gabinete("idformato");
CREATE INDEX idx_gabinete_fuente ON producto_gabinete("con_fuente");

CREATE TABLE IF NOT EXISTS producto_transporte (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdTipoBolso INT NOT NULL REFERENCES tipo_bolsos(IdTipoBolso),
    IdDispositivo INT NOT NULL REFERENCES tipo_dispositivo_informatico(IdDispositivo),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_transporte_tipo ON producto_transporte("idtipobolso");
CREATE INDEX idx_transporte_dispositivo ON producto_transporte("iddispositivo");

CREATE TABLE IF NOT EXISTS producto_protector (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdDispositivo INT NOT NULL REFERENCES tipo_dispositivo_informatico(IdDispositivo),
    IdTipoProtector INT NOT NULL REFERENCES tipo_protector(IdTipoProtector),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_protector_dispositivo ON producto_protector("iddispositivo");
CREATE INDEX idx_protector_tipo ON producto_protector("idtipoprotector");

CREATE TABLE IF NOT EXISTS producto_apoya_muñeca (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    Con_Gel BOOLEAN NOT NULL DEFAULT FALSE,
    Largo VARCHAR NOT NULL DEFAULT 'Desconocido',
    Ancho VARCHAR NOT NULL DEFAULT 'Desconocido',
    Altura VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_apoya_gel ON producto_apoya_muñeca("con_gel");


CREATE TABLE IF NOT EXISTS producto_limpieza (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    Cantidad VARCHAR NOT NULL DEFAULT 'Desconocido',
    Para_Componentes BOOLEAN NOT NULL DEFAULT FALSE,
    Para_LCD BOOLEAN NOT NULL DEFAULT FALSE,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_limpieza_componentes ON producto_limpieza("para_componentes");
CREATE INDEX idx_limpieza_lcd ON producto_limpieza("para_lcd");

CREATE TABLE IF NOT EXISTS producto_pad (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    Con_Gel BOOLEAN NOT NULL DEFAULT FALSE,
    Largo VARCHAR NOT NULL DEFAULT 'Desconocido',
    Ancho VARCHAR NOT NULL DEFAULT 'Desconocido',
    Altura VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_pad_gel ON producto_pad("con_gel");


CREATE TABLE IF NOT EXISTS producto_parlante (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdTipoComponente INT NOT NULL REFERENCES tipo_componente(IdComponente), 
    Bluetooth BOOLEAN NOT NULL DEFAULT FALSE,
    Jack BOOLEAN NOT NULL DEFAULT FALSE,
    Resistencia_Agua BOOLEAN NOT NULL DEFAULT FALSE,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_parlante_tipo ON producto_parlante("idtipocomponente");
CREATE INDEX idx_parlante_bluetooth ON producto_parlante(bluetooth);
CREATE INDEX idx_parlante_resistencia ON producto_parlante("resistencia_agua");

CREATE TABLE IF NOT EXISTS producto_soporte (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    Caracteristica VARCHAR NOT NULL DEFAULT 'Desconocido',
    Largo VARCHAR NOT NULL DEFAULT 'Desconocido',
    Ancho VARCHAR NOT NULL DEFAULT 'Desconocido',
    Altura VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS producto_generico (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdTipoComponente INT NOT NULL REFERENCES tipo_componente(IdComponente), 
    Caracteristica VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_generico_tipo ON producto_generico("idtipocomponente");

CREATE TABLE IF NOT EXISTS producto_bases (
    IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
    IdDispositivo INT NOT NULL REFERENCES tipo_dispositivo_informatico(IdDispositivo),
    Largo VARCHAR NOT NULL DEFAULT 'Desconocido',
    Ancho VARCHAR NOT NULL DEFAULT 'Desconocido',
    Altura VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_bases_dispositivo ON producto_bases("iddispositivo");


-- #########################################################
-- # Relación/Puente                                       #
-- #########################################################

CREATE TABLE IF NOT EXISTS relacion_producto_color (
    IdProducto INT NOT NULL REFERENCES producto(IdProducto),
    IdColor INT NOT NULL REFERENCES tipo_color(IdColor),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (IdProducto, IdColor)
);

CREATE TABLE IF NOT EXISTS relacion_modelo_variante (
    IdModelo SERIAL PRIMARY KEY,
    IdModeloBase INT NOT NULL REFERENCES tipo_modelo_base(IdModeloBase),
    IdVarianteModelo INT NOT NULL REFERENCES tipo_variante_modelo(IdVariante),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_modelovariante_base ON relacion_modelo_variante("idmodelobase");
CREATE INDEX idx_modelovariante_variante ON relacion_modelo_variante("idvariantemodelo");

CREATE TABLE IF NOT EXISTS relacion_producto_marca_modelo (
    IdProducto INT REFERENCES producto(IdProducto),
    IdMarca INT NOT NULL REFERENCES tipo_marca(IdMarca),
    IdModelo INT NOT NULL REFERENCES relacion_modelo_variante(IdModelo),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (IdProducto, IdMarca, IdModelo)
);

CREATE TABLE IF NOT EXISTS relacion_lector_optico_caracteristica_rw (
    IdProducto INT NOT NULL REFERENCES producto_lector_optico(IdProducto),
    IdTipoDisco INT NOT NULL REFERENCES tipo_disco_optico(IdTipoDisco),
    IdCapacidadRW INT NOT NULL REFERENCES tipo_escritura_disco_optico(IdCapacidadRW),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (IdProducto, IdTipoDisco)
);

CREATE INDEX idx_lector_capacidad ON relacion_lector_optico_caracteristica_rw("idcapacidadrw");

CREATE TABLE IF NOT EXISTS relacion_conjunto_producto (
    IdProducto INT NOT NULL REFERENCES producto(IdProducto),
    IdProductoIncluido INT NOT NULL REFERENCES producto(IdProducto),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (IdProducto, IdProductoIncluido),
    CONSTRAINT chk_no_auto_referencia CHECK (IdProducto <> IdProductoIncluido)
);

CREATE INDEX idx_conjunto_producto_incluido ON relacion_conjunto_producto("idproductoincluido");

CREATE TABLE IF NOT EXISTS relacion_memoria_velocidad (
    IdTipoMemoria INT NOT NULL REFERENCES tipo_almacenamiento(IdTipoMemoria),
    IdEstandar INT NOT NULL REFERENCES tipo_estandar(IdEstandar),
    IdVelocidad INT NOT NULL REFERENCES tipo_velocidad_ram(IdVelocidad),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (IdTipoMemoria, IdEstandar, IdVelocidad)
);

CREATE TABLE IF NOT EXISTS relacion_gpu_modelo_familia (
    IdModeloGPU INT NOT NULL REFERENCES tipo_modelo_gpu(IdModeloGPU), 
    IdMarca INT NOT NULL REFERENCES tipo_marca(IdMarca),
    IdGPUFamilia INT NOT NULL REFERENCES tipo_familia_graficos(IdGPUFamilia),
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (IdModeloGPU, IdMarca, IdGPUFamilia)
);

CREATE INDEX idx_gpumodelo_marca ON relacion_gpu_modelo_familia("idmarca");
CREATE INDEX idx_gpumodelo_familia ON relacion_gpu_modelo_familia("idgpufamilia");


-- #########################################################
-- # Auditoría                                             #
-- #########################################################
CREATE TABLE IF NOT EXISTS auditoria_correccion_ids (
    IdRegistro SERIAL PRIMARY KEY,
    IdOriginal INT NOT NULL,
    IdCorrecto INT NOT NULL,
    Entidad VARCHAR NOT NULL DEFAULT 'Desconocido',
    Razon VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_auditoria_idoriginal ON auditoria_correccion_ids("idoriginal");
CREATE INDEX idx_auditoria_idcorrecto ON auditoria_correccion_ids("idcorrecto");
CREATE INDEX idx_auditoria_entidad ON auditoria_correccion_ids(entidad);

CREATE TABLE IF NOT EXISTS auditoria_relacion_correlaciones (
    IdRelacion SERIAL PRIMARY KEY,
    TablaOrigen VARCHAR NOT NULL DEFAULT 'Desconocido',
    IdOrigen INT NOT NULL,
    TablaDestino VARCHAR NOT NULL DEFAULT 'Desconocido',
    IdDestino INT NOT NULL,
    TipoRelacion VARCHAR NOT NULL DEFAULT 'Desconocido',
    Sistema_Fuente VARCHAR DEFAULT 'MySQL',
    FechaCreacion timestamp NOT NULL DEFAULT CURRENT_DATE
);

CREATE INDEX idx_correlacion_tablaorigen ON auditoria_relacion_correlaciones("tablaorigen");
CREATE INDEX idx_correlacion_tabladestino ON auditoria_relacion_correlaciones("tabladestino");
CREATE INDEX idx_correlacion_origen ON auditoria_relacion_correlaciones("tablaorigen", "idorigen");

CREATE TABLE IF NOT EXISTS auditoria_control_calidad (
    IdAuditoria SERIAL PRIMARY KEY,
    IdProceso INT NOT NULL,                          
    TipoOperacion VARCHAR(20) NOT NULL,              
    TablaAfectada VARCHAR(50) NOT NULL,
    IdRegistroAfectado VARCHAR(100),                 -- Puede ser compuesto, en lista o atómico (Vea la explicación en la documentacion del EDW)
    CampoAfectado VARCHAR(50),
    ValorOriginal TEXT,
    ValorCorregido TEXT,
    ErrorDetectado TEXT NOT NULL,
    Criticidad VARCHAR(10) CHECK (Criticidad IN ('BAJA', 'MEDIA', 'ALTA', 'CRITICA')),
    AccionTomada TEXT NOT NULL,
    SistemaOrigen VARCHAR(50) DEFAULT 'Desconocido',
    FechaDeteccion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FechaCorreccion TIMESTAMP,
    Estado VARCHAR(15) DEFAULT 'PENDIENTE' CHECK (Estado IN ('PENDIENTE', 'CORREGIDO', 'APROBADO', 'DESCARTADO')),
    Comentarios TEXT,
    Sistema_Fuente VARCHAR DEFAULT 'MySQL'
);
CREATE INDEX idx_controlcalidad_tabla ON auditoria_control_calidad("tablaafectada");
CREATE INDEX idx_controlcalidad_estado ON auditoria_control_calidad("estado");
CREATE INDEX idx_controlcalidad_criticidad ON auditoria_control_calidad("criticidad");
CREATE INDEX idx_controlcalidad_fecha ON auditoria_control_calidad("fechadeteccion");

-- #########################################################
-- # Historica                                             #
-- #########################################################

CREATE TABLE IF NOT EXISTS historico_cambios (
    IdCambio SERIAL PRIMARY KEY,
    TablaAfectada VARCHAR(50) NOT NULL,
    IdRegistro VARCHAR(100) NOT NULL,  -- Puede ser compuesta (misma idea que auditoria_control_calidad)
    TipoCambio VARCHAR(10) CHECK (TipoCambio IN ('INSERT', 'UPDATE', 'DELETE')),
    EstadoAnterior JSONB,
    EstadoNuevo JSONB,
    FechaCambio TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    SistemaOrigen VARCHAR(50),
    Comentarios TEXT
);

CREATE INDEX idx_historico_tabla ON historico_cambios("tablaafectada");
CREATE INDEX idx_historico_registro ON historico_cambios("idregistro");
CREATE INDEX idx_historico_tipocambio ON historico_cambios("tipocambio");
CREATE INDEX idx_historico_fecha ON historico_cambios("fechacambio");

-- #########################################################
-- # Soporte Carga Incremental                             #
-- #########################################################

CREATE TABLE IF NOT EXISTS control_cargas (
    IdCarga SERIAL PRIMARY KEY,                
    NombreTabla VARCHAR(50) NOT NULL,         
    UltimaFechaCarga TIMESTAMP,               
    RegistrosProcesados INT,                   
    Estado VARCHAR(20) CHECK (estado IN ('COMPLETADO', 'FALLIDO', 'EN_PROCESO')),
    SistemaFuente VARCHAR(50),                 
    Duracion_Segundos INT,                      
    FechaEjecucion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_controlcargas_tabla ON control_cargas("nombretabla");
CREATE INDEX idx_controlcargas_fecha ON control_cargas("ultimafechacarga");
CREATE INDEX idx_controlcargas_estado ON control_cargas("estado");

CREATE TABLE IF NOT EXISTS dependencias_carga (
    IdDependencia SERIAL PRIMARY KEY,          
    TablaPrincipal VARCHAR(50) NOT NULL,       
    TablaDependiente VARCHAR(50) NOT NULL,     
    Prioridad INT NOT NULL                     
);

CREATE INDEX idx_dependencias_tabla ON dependencias_carga("tablaprincipal");
CREATE INDEX idx_dependencias_prioridad ON dependencias_carga("prioridad");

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

-- Utiliza la misma lógica con la que se utiliza en la capa de transformación
CREATE OR REPLACE FUNCTION fn_generar_clave_hash(clave_negocio TEXT, nombre_tabla TEXT)
RETURNS TEXT AS $$
DECLARE
    cadena TEXT;
BEGIN
    cadena := UPPER(nombre_tabla) || '|' || TRIM(clave_negocio);
    RETURN encode(digest(cadena, 'sha256'), 'hex');
END;
$$ LANGUAGE plpgsql;

-- #########################################################
-- # Vistas                                                #
-- #########################################################

CREATE OR REPLACE VIEW vw_ventas_consolidadas AS
SELECT 
    v.idventa,
    tf.fecha AS fecha_venta,
    CONCAT(c.nombre_1, ' ', c.apellido_1) AS cliente,
    p.idproducto,
    tp.tipoproducto,
    tm.marca,
    rpmm.idmodelo,
    tv.variante AS modelo_variante,
    s.sucursal,
    CONCAT(e.nombre, ' ', e.apellido) AS vendedor,
    tc.descripcion AS canal_venta,
    v.precio,
    v.cantidad,
    (v.precio * v.cantidad)::DECIMAL(10,2) AS total_venta
FROM venta v
JOIN tipo_fecha tf ON v.idfecha_venta = tf.idfecha
JOIN cliente c ON v.idcliente = c.idcliente
JOIN producto p ON v.idproducto = p.idproducto
JOIN tipo_producto tp ON p.idtipoproducto = tp.idtipoproducto
LEFT JOIN relacion_producto_marca_modelo rpmm ON p.idproducto = rpmm.idproducto
LEFT JOIN tipo_marca tm ON rpmm.idmarca = tm.idmarca
LEFT JOIN relacion_modelo_variante rmv ON rpmm.idmodelo = rmv.idmodelo
LEFT JOIN tipo_variante_modelo tv ON rmv.idvariantemodelo = tv.idvariante
JOIN sucursal s ON v.idsucursal = s.idsucursal
JOIN empleado e ON v.idempleado = e.idempleado
JOIN tipo_canal_venta tc ON v.idcanal = tc.idcanal
WHERE v.outlier = FALSE;

CREATE OR REPLACE VIEW vw_rentabilidad_producto AS
WITH costos_promedio AS (
    SELECT 
        idproducto, 
        AVG(precio)::DECIMAL(10,2) AS costo_promedio 
    FROM compra 
    WHERE outlier = FALSE 
    GROUP BY idproducto
)
SELECT 
    p.idproducto,
    tm.marca,
    SUM(v.cantidad) AS unidades_vendidas,
    SUM(v.precio * v.cantidad)::DECIMAL(10,2) AS ingresos_totales,
    cp.costo_promedio,
    (SUM(v.precio * v.cantidad) - SUM(cp.costo_promedio * v.cantidad))::DECIMAL(10,2) AS beneficio_bruto,
    CASE 
        WHEN SUM(v.precio * v.cantidad) > 0 
        THEN ((SUM(v.precio * v.cantidad) - SUM(cp.costo_promedio * v.cantidad)) / SUM(v.precio * v.cantidad)) * 100 
        ELSE 0 
    END::DECIMAL(5,2) AS margen_porcentual
FROM producto p
JOIN venta v ON p.idproducto = v.idproducto AND v.outlier = FALSE
LEFT JOIN costos_promedio cp ON p.idproducto = cp.idproducto
LEFT JOIN relacion_producto_marca_modelo rpmm ON p.idproducto = rpmm.idproducto
LEFT JOIN tipo_marca tm ON rpmm.idmarca = tm.idmarca
GROUP BY p.idproducto, tm.marca, cp.costo_promedio;


CREATE OR REPLACE VIEW vw_clientes_historicos AS
SELECT 
    c.idcliente,
    CONCAT(c.nombre_1, ' ', c.apellido_1) AS cliente,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, MAKE_DATE(c.año_aprox_nacimiento, 1, 1)))::INT AS edad_estimada,
    COUNT(DISTINCT v.idventa) AS total_compras,
    SUM(v.precio * v.cantidad)::DECIMAL(10,2) AS gasto_total,
    MAX(tf.fecha) AS ultima_compra,
    COUNT(DISTINCT EXTRACT(YEAR FROM tf.fecha)) AS años_comprando,
    STRING_AGG(DISTINCT tp.tipoproducto, ', ' ORDER BY tp.tipoproducto) AS categorias_compradas
FROM cliente c
JOIN venta v ON c.idcliente = v.idcliente AND v.outlier = FALSE
JOIN tipo_fecha tf ON v.idfecha_venta = tf.idfecha
JOIN producto p ON v.idproducto = p.idproducto
JOIN tipo_producto tp ON p.idtipoproducto = tp.idtipoproducto
GROUP BY c.idcliente, c.nombre_1, c.apellido_1, c.año_aprox_nacimiento;


CREATE OR REPLACE VIEW vw_analisis_proveedores AS
SELECT 
    p.idproveedor,
    p.nombre AS proveedor,
    tse.sociedad AS tipo_sociedad,
    COUNT(DISTINCT c.idcompra) AS ordenes_compra,
    SUM(c.cantidad) AS unidades_compradas,
    SUM(c.precio * c.cantidad)::DECIMAL(12,2) AS total_comprado,
    AVG(c.precio)::DECIMAL(10,2) AS precio_promedio,
    MIN(tf.fecha) AS primera_compra,
    MAX(tf.fecha) AS ultima_compra,
    EXTRACT(DAY FROM (NOW() - MAX(tf.fecha))) AS dias_desde_ultima_compra,
    COUNT(DISTINCT pr.idproducto) AS productos_distintos,
    STRING_AGG(DISTINCT tp.tipoproducto, ', ' ORDER BY tp.tipoproducto) AS categorias_compradas
FROM proveedor p
JOIN compra c ON p.idproveedor = c.idproveedor AND c.outlier = FALSE
JOIN tipo_fecha tf ON c.idfecha = tf.idfecha
JOIN producto pr ON c.idproducto = pr.idproducto
JOIN tipo_producto tp ON pr.idtipoproducto = tp.idtipoproducto
JOIN tipo_sociedad_empresa tse ON p.idsociedad = tse.idsociedad
GROUP BY p.idproveedor, p.nombre, tse.sociedad;
