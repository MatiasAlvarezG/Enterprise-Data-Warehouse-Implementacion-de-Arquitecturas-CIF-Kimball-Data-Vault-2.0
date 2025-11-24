#!/bin/bash
# gestionar_mysql.sh

esperar_mysql() {
    echo "INFO ::: Esperando que MySQL esté listo..."
    local intentos=0
    local max_intentos=40 # generalmente utilizo menos pero considero que con 80 segundos deberia ser suficiente para cualquiera.  
                          # No dude en cambiarlo si detecta que este tiempo no es suficiente en su computadora.
    
    # Se intenta contactar con MySQL como máximo ($max_intentos * 2) segundos
    while ! mysqladmin ping -h localhost -u root -p'Mysql_p4ssw0rd2024' --silent; do
        sleep 2
        intentos=$((intentos + 1))
        echo "INFO ::: Intento $intentos/$max_intentos - MySQL iniciando..."
        
        if [ $intentos -ge $max_intentos ]; then
            echo "ERROR ::: MySQL no respondió después de 60 segundos"
            exit 1
        fi
    done
    echo "INFO ::: MySQL está listo y respondiendo!"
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

verificar_estado_salida(){
  # ARGs $STDOUT $MENSAJE_ERROR
  if [[ $1 -ne 0 ]]; then
    echo "$2"
    exit 1
  else 
    echo "INFO ::: [OK]"
  fi
}

asegurar_existencia_de_necesidades(){
  # Se obtien la ubicación dinamica de sed
  SED=$(command -v sed)
  verificar_necesidad "VERIFICAR_VALOR_NO_NULO" "$SED" "ERROR ::: El comando sed no está instalado." # ARGs $TIPO_NECESIDAD $VARIABLE $MSG_ERROR

  # Se verifica la existencia del archivo de configuración.
  DIR_CONF=/home/conf/
  FILE_CONF=$DIR_CONF/conf.dat
  verificar_necesidad "VERIFICAR_EXISTENCIA_ARCHIVO" "$FILE_CONF" "ERROR ::: El archivo de configuración no existe."

  # Se verifica la existencia del script para cargar las tablas.
  DIR_SCRIPTS=$(grep '^RUTA_SCRIPTS=' $FILE_CONF | cut -d'=' -f2)
  NOMBRE_SCRIPT_CARGA_DATASET=$(grep '^SCRIPT_CARGA_DATASET=' $FILE_CONF | cut -d'=' -f2)
  SCRIPT_CARGA_DATASET="${DIR_SCRIPTS%/}/${NOMBRE_SCRIPT_CARGA_DATASET}"
  verificar_necesidad "VERIFICAR_EXISTENCIA_ARCHIVO" "$SCRIPT_CARGA_DATASET" "ERROR ::: El archivo de carga de datos no existe ($SCRIPT_CARGA_DATASET)."
}

main(){
  # Si no se cargaron las tablas
  if [[ $(grep '^ARCHIVOS_CARGADOS=' $FILE_CONF | cut -d'=' -f2) -eq 0 ]]; then
    esperar_mysql
    $SCRIPT_CARGA_DATASET 
    if [ $? -eq 0 ]; then
      $SED -i "s/^ARCHIVOS_CARGADOS=.*/ARCHIVOS_CARGADOS=1/" "$FILE_CONF"
    fi
  fi
}

asegurar_existencia_de_necesidades
main
exit 0