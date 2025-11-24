FROM mysql:8.4.3

# Se carga el archivo de configuración
COPY ./data/services/mysql/conf/conf.dat /home/conf/conf.dat

# RUN mkdir -p /home/scripts/{bash,sql} /home/data/

RUN mkdir -p /home/scripts/bash \
             /home/scripts/sql \
             /home/data

# Se carga los datasets 
COPY ./data/datasets/sistema_fuente_mysql/* /var/lib/mysql-files/ 

# Se carga los scripts
COPY ./data/services/mysql/scripts/bash/* /home/scripts/bash

# Para evitar algun posible error se le da permisos a mysql, pero en mi experiencia no hace falta
RUN chown -R mysql:mysql /home/scripts /home/conf

# Se da permiso de ejecución
RUN chmod +x /home/scripts/bash/*
