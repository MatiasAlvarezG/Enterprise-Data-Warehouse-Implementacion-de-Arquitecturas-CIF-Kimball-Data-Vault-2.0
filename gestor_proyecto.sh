#!/bin/bash
# gestor_proyecto.sh
# Gestor básico permite crear, iniciar, destruir y ver distintos datos de interés.

# ARG $OPCION [$SERVICIO]
    # $OPCION puede ser: 
    # instalar: realiza la instalación del proyecto pero no lo inicia.
    # instalar_iniciar : realiza la instalacion del proyecto y inicia todos los servicios.
    # iniciar_servicio [clickhouse|postgres_edw|postgres_dv|ALL] : Inicia un servicio. ALL inicia todos.
    # apagar_servicio [clickhouse|postgres_edw|postgres_dv|ALL] : Apaga un servicio. ALL apaga todos.
    # desinstalar : Elimina todos los servicios junto a su volumenes.
    # ver_urls_webui: Muestra las URL de las plataformas de base de datos.
    # ver_info_contenedores: Muestra la información de los contenedores.

actualizar_archivo_de_configuracion(){
  # ARGs $NOMBRE_PROPIEDAD_MODIFICAR $VALOR_A_ALMACENAR
  local PROPIEDAD_MODIFICAR=$1
  local VALOR_A_ALMACENAR=$2
  $SED -i "s/^${PROPIEDAD_MODIFICAR}=.*/${PROPIEDAD_MODIFICAR}=${VALOR_A_ALMACENAR}/" "$FILE_CONF"
}


verificar_estado_salida(){
  # Verifica el stdout y permite actualizar el archivo de configuración en caso de éxito
  # ARGs $ESTADO_STDOUT $MSG_EXITO $MSG_ERROR $PROPIEDAD_MODIFICAR $VALOR_A_ALMACENAR
  local ESTADO_STDOUT=$1
  local MSG_EXITO=$2
  local MSG_ERROR=$3

  if [[ $ESTADO_STDOUT -eq 0 ]]; then
    # Si hay que actualizar el archivo de configuración
    if [[ -n "$4" && -n "$5" ]]; then
      actualizar_archivo_de_configuracion "$4" "$5"
    fi
    echo "$MSG_EXITO"
  else
    echo "$MSG_ERROR"
    exit 1
  fi
}


funcion_de_ayuda() {
  echo "Uso: $0 OPCION [SERVICIO]"
  echo "OPCIONES:"
  echo "  instalar              - Realiza docker compose up --build --no-start"
  echo "  instalar_iniciar      - Instala el proyecto y inicia todos los servicios."
  echo "  iniciar_servicio      - Inicia un servicio específico o todos (ALL)"
  echo "  apagar_servicio       - Apaga un servicio específico o todos (ALL)"
  echo "  desinstalar            - Elimina todos los servicios con sus volúmenes"
  echo "  ver_urls_webui        - Muestra las URL de Adminer y Dbeaver"
  echo "  ver_info_contenedores - Muestra información de los contenedores"
  echo ""
  echo "Nombre de servicios a utilizar: mysql, clickhouse, postgres_edw, postgres_dv, adminer, dbeaver, ALL"
  echo "ALL referencia a todos los servicios mencionados." 
  echo ""
  echo "Ejemplos:"
  echo "  $0 instalar"
  echo "  $0 iniciar_servicio clickhouse -> Inicia Clickhouse"
  echo "  $0 apagar_servicio ALL -> Apaga todos los servicios"
}

obtener_nombre_del_contenedor() {
  local servicio=$1
  echo "${servicio}_${NOMBRE_PROYECTO}"
}

instalar() {
  echo "INFO ::: Instalando proyecto."
  if [[ $(grep '^INSTALADO=' $FILE_CONF | cut -d'=' -f2) -eq 0 ]]; then
    docker compose up --build --no-start
    verificar_estado_salida "$?" "INFO ::: Instalación completada exitosamente" "ERROR ::: Error en la instalación." "INSTALADO" "1" # $ESTADO_STDOUT $MSG_EXITO $MSG_ERROR $PROPIEDAD_MODIFICAR $VALOR_A_ALMACENAR
  else 
    echo "INFO ::: El proyecto ya se encuentra instalado!"
  fi 
}

_iniciar_contenedor(){
  # ARGS $NOMBRE_CONTENEDOR
  local NOMBRE_CONTENEDOR=$1
  
  docker start "$NOMBRE_CONTENEDOR"

  # Se verifica si en MySQL ya se cargó el sistema fuente
  if [[ $NOMBRE_CONTENEDOR == "mysql_${NOMBRE_PROYECTO}" ]]; then
    sleep 1
    # Si el flag ARCHIVOS_CARGADOS esta en 0 entonces hay que cargar las tablas
    TABLAS_CARGADAS=$(docker exec -i "$NOMBRE_CONTENEDOR" bash -c "echo \$(grep '^ARCHIVOS_CARGADOS' /home/conf/conf.dat | cut -d'=' -f2)")
    if [[ $TABLAS_CARGADAS -eq 0 ]]; then
      ######################################################################################################################################
      # NOTA DE DISEÑO: Las siguientes líneas son obligatorias para que el usuario no tenga que configurar nada en MySQL.                  #
      # Si no se realiza de este modo el script "gestionar_mysql.sh" fallará.                                                              #
      # MySQL esta diseñado para reiniciarse internamente (el proceso mysqld, no el contenedor) la primera vez que se inicia.              #
      # Esto se debe que aplica las configuraciones de my.cnf y es necesario el reinicio para aplicar estos cambios.                       #
      # Por ende, para evitar cualquier tipo de problemas pasado unos 30 segundos (que es el tiempo en el que se reinicia)                 #
      #  reinicio el contenedor y doy tiempo suficiente para que se inicie el servicio completamente antes de iniciar el proceso de carga. #
      # Inicialmente, se usaba el docker-entrypoint-initdb.d para cargar el script DDL y luego la carga de las tablas, pero también fallaba#
      # Si bien no es una solución rápida de instalación evita que el usuario deba ejecutar "gestionar_mysql.sh" teniendo en cuenta        #
      #  este detalle.                                                                                                                     #
      ######################################################################################################################################
      echo "INFO ::: El sistema fuente todavía no fue cargado. Debe configurarse MySQL, reiniciarse y cargarse las tablas!"
      echo "  Este proceso (de única vez) puede tardar de 2 a 3 minutos."
      sleep 100 # En algunos casos tuve problemas por no esperar unos segundos, esta cantidad más la espera en gestionar_mysql.sh deberían ser suficiente
      echo "INFO ::: MySQL Fue configurado, Reiniciando..."
      docker restart $NOMBRE_CONTENEDOR
      echo "INFO ::: Esperando que el servidor inicie correctamente..."
      sleep 60
      docker exec -ti $NOMBRE_CONTENEDOR bash -c "/home/scripts/bash/gestionar_mysql.sh"
    fi
  fi
}


iniciar_servicio() {
  # ARG $NOMBRE_SERVICIO
  local NOMBRE_SERVICIO=$1
  if [[ "$NOMBRE_SERVICIO" = "ALL" ]]; then
    echo "Iniciando todos los servicios..."
    for s in "${SERVICIOS[@]}"; do
      local CONTENEDOR=$(obtener_nombre_del_contenedor "$s")
      echo "Iniciando $CONTENEDOR..."
      sleep 0.5
      _iniciar_contenedor "$CONTENEDOR"
      verificar_estado_salida "$?" "INFO ::: $CONTENEDOR iniciado" "ERROR ::: Error al iniciar $CONTENEDOR"
    done
  else
    if [[ " ${SERVICIOS[@]} " =~ " ${NOMBRE_SERVICIO} " ]]; then # La idea es verificar que el servicio sea válido
      local CONTENEDOR=$(obtener_nombre_del_contenedor "$NOMBRE_SERVICIO")
      echo "INFO ::: Iniciando $CONTENEDOR..."
      sleep 0.5
      _iniciar_contenedor "$CONTENEDOR"
      verificar_estado_salida "$?" "INFO ::: $CONTENEDOR iniciado exitosamente" "ERROR ::: Error al iniciar $NOMBRE_SERVICIO"
    else
      echo "ERROR ::: Servicio no válido: $NOMBRE_SERVICIO"
      echo "INFO ::: Los servicios válidos son: ${SERVICIOS[*]}, ALL"
      exit 1
    fi
  fi
}

apagar_servicio() {
  # ARG $NOMBRE_SERVICIO
  local NOMBRE_SERVICIO=$1
    
  if [ "$NOMBRE_SERVICIO" = "ALL" ]; then
    echo "INFO ::: Apagando todos los servicios..."
    for s in "${SERVICIOS[@]}"; do
      local CONTENEDOR=$(obtener_nombre_del_contenedor "$s")
      echo "Apagando $CONTENEDOR..."
      sleep 0.5
      docker stop "$CONTENEDOR"
      verificar_estado_salida "$?" "INFO ::: $CONTENEDOR apagado!" "ERROR ::: No se pudo apagar "$CONTENEDOR" (puede que no esté ejecutándose)"
    done
  else
    if [[ " ${SERVICIOS[@]} " =~ " ${NOMBRE_SERVICIO} " ]]; then
      local CONTENEDOR=$(obtener_nombre_del_contenedor "$NOMBRE_SERVICIO")
      echo "INFO ::: Apagando $CONTENEDOR..."
      sleep 0.5
      docker stop "$CONTENEDOR"
      verificar_estado_salida "$?" "INFO ::: "$CONTENEDOR" apagado exitosamente" "ERROR ::: No se pudo apagar "$CONTENEDOR" (puede que no esté ejecutándose)"
    else
      echo "ERROR ::: Servicio no válido: $NOMBRE_SERVICIO"
      echo "INFO ::: Los servicios válidos son: ${SERVICIOS[*]}, ALL"
      exit 1
    fi
fi
}


instalar_iniciar(){
  instalar
  if [[ $(grep '^INSTALADO=' $FILE_CONF | cut -d'=' -f2) -eq 1 ]]; then
    echo "INFO ::: Iniciando todos los servicios..."
    echo ""
    sleep 1
    iniciar_servicio "ALL"
  else 
    echo "ERROR ::: No se puede iniciar los servicios. Algo falló en la instalación."
  fi 
}

desinstalar() {
  if [[ $(grep '^INSTALADO=' $FILE_CONF | cut -d'=' -f2) -eq 1 ]]; then
    echo "INFO ::: Desinstalando proyecto y eliminando toda su información..."
    sleep 0.5
    docker compose down -v
    verificar_estado_salida "$?" "INFO ::: Desinstalación completada exitosamente" "ERROR ::: Error en la desinstalación." "INSTALADO" "0"
  else 
    echo "INFO ::: El proyecto ya se encuentra desistalado!"
  fi 
}

ver_urls_webui(){
  echo "Adminer -> http://localhost:10002 | http://${IP_LOCAL}:10002"
  echo "CloudBeaver  -> http://localhost:8147 | http://${IP_LOCAL}:8147"
}

ver_info_contenedores(){
  echo "NOTA: Esta información no se basa en el docker-compose.yml si no en la versión original."
  echo "Si usted modificó el docker-compose.yml es posible que alguno de los datos (o todos) no le sea/n de utilidad." 
  echo ""
  echo "========================================="
  echo "Adminer"
  echo "========================================="
  echo "Nombre Contendor:adminer_proyecto_matias_alvarez_arq_y_modelado"
  echo "Nombre Host:adminer"
  echo "Versión: 5.3.0"
  echo "Puerto: 10002"
  echo "WebUI: http://localhost:10002 | http://${IP_LOCAL}:10002"
  echo "Volumen: NO"
  echo ""
  echo "========================================="
  echo "CloudBeaver"
  echo "========================================="
  echo "Nombre Contendor:dbeaver_proyecto_matias_alvarez_arq_y_modelado"
  echo "Nombre Host:dbeaver"
  echo "Versión: 25.1.3"
  echo "Puerto: 8147"
  echo "WebUI: http://localhost:8147 | http://${IP_LOCAL}:8147"
  echo "Volumen: SI"
  echo ""
  echo "========================================="
  echo "MySQL"
  echo "========================================="
  echo "Nombre Contendor:mysql_proyecto_matias_alvarez_arq_y_modelado"
  echo "Nombre Host:mysql"
  echo "Versión:8.4.3"
  echo "Puerto: 3306"
  echo "Volumen: SI"
  echo "Credenciales ROOT (no hay espacios):"
  echo "  user:root"
  echo "  password:Mysql_p4ssw0rd2024"
  echo "Base De Datos: sistema_fuente"
  echo ""
  echo "========================================="
  echo "ClickHouse"
  echo "========================================="
  echo "Nombre Contendor:clickhouse_proyecto_matias_alvarez_arq_y_modelado"
  echo "Nombre Host:clickhouse"
  echo "Versión: 25.6.2.5"
  echo "Puerto: 8123"
  echo "Volumen: SI"
  echo "Credenciales ROOT (no hay espacios):"
  echo "  user:clickhouse"
  echo "  password:Cl1ckH0use.PWD"
  echo "Base De Datos: datamart_cif, datamart_mda, datamart_dv"
  echo ""
  echo "========================================="
  echo "PostgreSQL [CIF]"
  echo "========================================="
  echo "Nombre Contendor:postgres_edw_proyecto_matias_alvarez_arq_y_modelado"
  echo "Nombre Host:postgres_edw"
  echo "Versión: 17.5"
  echo "Puerto: 5432"
  echo "Volumen: SI"
  echo "Credenciales ROOT (no hay espacios):"
  echo "  user:postgres"
  echo "  password:p4ssw0rdPostgres."
  echo "Base De Datos: proyecto_matias_alvarez"
  echo ""
  echo "========================================="
  echo "PostgreSQL [Data Vault]"
  echo "========================================="
  echo "Nombre Contendor:postgres_dv_proyecto_matias_alvarez_arq_y_modelado"
  echo "Nombre Host:postgres_dv"
  echo "Versión: 17.5"
  echo "Puerto: 5431"
  echo "Volumen: SI"
  echo "Credenciales ROOT (no hay espacios):"
  echo "  user:postgres"
  echo "  password:p4ssw0rdPostgres."
  echo "Base De Datos: proyecto_matias_alvarez"
  echo ""
}

verificar_necesidad(){
  # ARGs $TIPO_NECESIDAD $VARIABLE $MSG_ERROR
  # TIPO_NECESIDAD PUEDE SER: "VERIFICAR_EXISTENCIA_ARCHIVO", "VERIFICAR_VALOR_NO_NULO"
  local TIPO_NECESIDAD="$1"
  local VARIABLE="$2"
  local MSG_ERROR="$3"
  local FALLO=0

  case "$TIPO_NECESIDAD" in
    VERIFICAR_EXISTENCIA_ARCHIVO)
      if [ ! -f "$VARIABLE" ]; then
        FALLO=1
      fi
      ;;
    VERIFICAR_VALOR_NO_NULO)
      if [ -z "$VARIABLE" ]; then  
        FALLO=1
      fi
      ;;
    *)
      echo "ERROR ::: Utilice 'VERIFICAR_EXISTENCIA_ARCHIVO' o 'VERIFICAR_VALOR_NO_NULO'."
      exit 1
      ;;
  esac 
  
  if [ $FALLO -eq 1 ]; then
    echo "$MSG_ERROR"
    exit 1
  fi
}

if [[ $# -lt 1 ]]; then
  echo "ERROR ::: Se requiere al menos un argumento"
  echo ""
  funcion_de_ayuda
  exit 1
fi

OPCION=$1
SERVICIO=${2:-""}
IP_LOCAL=$(hostname -I | awk {'print $1'})

SED=$(command -v sed)
verificar_necesidad "VERIFICAR_VALOR_NO_NULO" "$SED" "ERROR ::: El comando sed no está instalado." # ARGs $TIPO_NECESIDAD $VARIABLE $MSG_ERROR

DIR_PROYECTO=$(dirname "$(realpath "$0")")
FILE_CONF="${DIR_PROYECTO}/conf.dat"
verificar_necesidad "VERIFICAR_EXISTENCIA_ARCHIVO" "$FILE_CONF" "ERROR ::: No existe el archivo conf.dat. Vuelva a descargar el proyecto!"


## Nombres necesarios (Recuerde que si cambia algún nombre de contenedor del docker-compose.yml debe actualizar esta sección)
# Nombre del proyecto, utilizado para concatenar con el nombre del servicio
NOMBRE_PROYECTO="proyecto_matias_alvarez_arq_y_modelado" # por ejemplo, "mysql_proyecto_matias_alvarez_arq_y_modelado"
# Nombre de servicios
MYSQL="mysql"
CLICKHOUSE="clickhouse"
POSTGRES_DV="postgres_edw"
POSTGRES_EDW="postgres_dv"
ADMINER="adminer"
DBEAVER="dbeaver"

SERVICIOS=("${MYSQL}" "${CLICKHOUSE}" "${POSTGRES_DV}" "${POSTGRES_EDW}" "${ADMINER}" "${DBEAVER}")

case $OPCION in
  "instalar")
    instalar
    ;;
    
  "instalar_iniciar")
    instalar_iniciar
    ;;
    
  "iniciar_servicio")
    if [[ -z "$SERVICIO" ]]; then
      echo "ERROR ::: Se requiere especificar un servicio para 'iniciar_servicio'"
      echo ""
      funcion_de_ayuda
      exit 1
    fi
    iniciar_servicio "$SERVICIO"
    ;;
    
  "apagar_servicio")
    if [[ -z "$SERVICIO" ]]; then
      echo "ERROR ::: Se requiere especificar un servicio para 'apagar_servicio'"
      echo ""
      funcion_de_ayuda
      exit 1
    fi
    apagar_servicio "$SERVICIO"
    ;;
    
  "desinstalar")
    desinstalar
    ;;
  "ver_urls_webui")
    ver_urls_webui
    ;;
  "ver_info_contenedores")
    ver_info_contenedores
    ;;
  *)
    echo "ERROR ::: Opción no válida: $OPCION"
    echo ""
    funcion_de_ayuda
    exit 1
    ;;
esac