FROM postgres:17.5

# Se copia el script SQL poblar_tablas_csv 
COPY ./data/services/postgresql/scripts/sql/* /home/scripts/sql

# # Se copian los scripts BASH 
# COPY ./data/services/postgresql/scripts/bash /home/scripts/bash

# Se copian los dataset para el EDW
COPY ./data/datasets/transformed_data/EDW/CIF/Auditoria /home/DATA/Auditoria
COPY ./data/datasets/transformed_data/EDW/CIF/Cargas_Incrementales /home/DATA/Cargas_Incrementales
COPY ./data/datasets/transformed_data/EDW/CIF/Catalogos /home/DATA/Catalogos
COPY ./data/datasets/transformed_data/EDW/CIF/Entidades_Debiles /home/DATA/Entidades_Debiles
COPY ./data/datasets/transformed_data/EDW/CIF/Entidades_Fuertes /home/DATA/Entidades_Fuertes
COPY ./data/datasets/transformed_data/EDW/CIF/Hechos /home/DATA/Hechos
COPY ./data/datasets/transformed_data/EDW/CIF/Relaciones /home/DATA/Relaciones
COPY ./data/datasets/transformed_data/EDW/CIF/SubClases /home/DATA/SubClases