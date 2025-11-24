#!/bin/bash
# cargar_tablas.sh

cargar_tablas_segun_data_marts(){
  # ARGs $NOMBRE_BD $RUTA $LISTA
  local NOMBRE_BD=$1
  local RUTA=$2
  shift 2  # Se remueven los primeros 2 argumentos para dejar la lista, podria usar una variable pero nunca probe esta forma
  
  echo "INFO ::: CARGANDO LA BASE DE DATOS $NOMBRE_BD"

  if [[ ! -d "$RUTA" ]]; then
    echo "ERROR ::: No existe la carpeta $RUTA!"
    return 1
  fi

  for TABLA in "$@"; do
    echo "INFO ::: Cargando $TABLA" 

    RUTA_COMPLETA="${RUTA}/${TABLA}.csv"

    if [[ -f "${RUTA_COMPLETA}" ]]; then 
      if clickhouse-client --query="INSERT INTO ${NOMBRE_BD}.${TABLA} FROM INFILE '${RUTA_COMPLETA}' FORMAT CSVWithNames;"; then
        echo "    [OK]"
      else
        echo "ERROR ::: Falló al cargar $TABLA"
        continue
      fi
    else
      echo "ERROR ::: No existe el archivo ${RUTA_COMPLETA}"
    fi
  done
}

LISTA_TABLAS_1=("dim_canal_venta" "dim_empleado" "dim_fecha" "dim_proveedor" 
              "dim_producto" "dim_sucursal" "dim_cliente" "dim_tipo_gasto"
              "dim_producto_disco_duro" "dim_producto_gabinete" "dim_producto_lector_optico"  
              "dim_producto_memoria" "dim_producto_parlante" "dim_producto_transporte"
              "dim_producto_fuente_poder" "dim_producto_impresora" "dim_producto_limpieza"
              "dim_producto_motherboard" "dim_producto_protector"  
              "fact_venta" "fact_compra" "fact_gasto" "fact_rendimiento_empleado"
              )

LISTA_TABLAS_2=("dim_fecha_compras" "dim_producto_categoria" "dim_sucursal_gasto" 
                "dim_fecha_gasto" "dim_producto_compras" "dim_sucursal_region" 
                "dim_fecha_region" "dim_proveedor_provincia" "dim_tipo_gasto"
                "fact_compra_provincia" "fact_gasto_localidad" "fact_venta_region"
              )

cargar_tablas_segun_data_marts "datamart_cif" "/home/DATA/TABLAS/CIF" "${LISTA_TABLAS_1[@]}"
cargar_tablas_segun_data_marts "datamart_mda" "/home/DATA/TABLAS/MDA" "${LISTA_TABLAS_2[@]}"
cargar_tablas_segun_data_marts "datamart_dv" "/home/DATA/TABLAS/DV" "${LISTA_TABLAS_1[@]}"