#!/bin/bash
# cargar_dataset_a_sistema_fuente.sh 

MYSQL_USER="root"
MYSQL_PASSWORD="Mysql_p4ssw0rd2024"
MYSQL_HOST="mysql:3306"
SCHEMA="sistema_fuente"
SSL_MODE="DISABLED"
DIR_DATASET="/var/lib/mysql-files/" #"/home/data/"

ERROR_CARGA=0
TABLAS_ERROR=()

DATASETS=(
  "CanalDeVenta.csv"
  "Clientes.csv"
  "Compra.csv"
  "Empleado.csv"
  "Gasto.csv"
  "Proveedores.csv"
  "Sucursales.csv"
  "TiposDeGasto.csv"
  "Ventas.csv"
  "producto.csv"
  "tipo_producto.csv"
  "dataset_geografia_argentina.csv"
)

TABLAS=(
  "tbl_canal_venta"
  "tbl_clientes"
  "tbl_compra"
  "tbl_empleado"
  "tbl_gasto"
  "tbl_proveedor"
  "tbl_sucursal"
  "tbl_tipoGasto"
  "tbl_ventas"
  "tbl_producto"
  "tbl_tipo_producto"
  "tbl_geografia_argentina"
)

obtener_separador() {
  # Determina el tipo de separador según el dataset
  local dataset=$1
  case $dataset in
    "Empleado.csv"|"Sucursales.csv")
      echo ";"
      ;;
    *)
      echo ","
      ;;
  esac
}

# Se verifica que están todos los dataset
if [[ ${#DATASETS[@]} -ne ${#TABLAS[@]} ]]; then
  echo "ERROR ::: El número de datasets no coincide con el número de tablas!"
  exit 1
fi

# Se inicia el proceso de carga al sistema fuente
for i in "${!DATASETS[@]}"; do
  DATASET="${DATASETS[$i]}"
  TABLA="${TABLAS[$i]}"
  SEPARADOR=$(obtener_separador "$DATASET")

  echo "=============================================="
  echo "Importando ${DATASET} a ${TABLA} con separador '${SEPARADOR}'"
  echo "=============================================="

  #/usr/bin/mysqlsh mysql://${MYSQL_USER}:${MYSQL_PASSWORD}@${MYSQL_HOST} \
  /usr/bin/mysqlsh -u "$MYSQL_USER" -p"$MYSQL_PASSWORD" \
    --ssl-mode=${SSL_MODE} \
    -- util import-table "${DIR_DATASET}${DATASET}" \
    --schema=${SCHEMA} \
    --table=${TABLA} \
    --bytes-per-chunk=10M \
    --dialect=csv-unix \
    --fields-terminated-by="${SEPARADOR}" \
    --fields-enclosed-by=\" \
    --skip-rows=1

  if [[ $? -eq 0 ]]; then
    echo "[OK] Importación completada para ${DATASET}"
  else
    echo "[ERROR] Falló la importación para ${DATASET}"
    ERROR_CARGA=1
    TABLAS_ERROR+=" | ${TABLA} | "
  fi

  echo ""
done



if [[ $ERROR_CARGA -eq 1 ]]; then
  echo "Hubo uno o mas errores al momento de la carga de las tablas"
  echo "Las tablas que fallaron fueron: "
  echo "${TABLAS_ERROR[*]}"
  exit 1
else
  echo "INFO ::: Proceso de importación completado sin fallas!"
fi

exit 0
