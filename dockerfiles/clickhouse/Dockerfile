FROM clickhouse/clickhouse-server:25.6.2.5 

# RUN mkdir -p /home/DATA/TABLAS/{CIF,DV,MDA}

COPY ./data/services/clickhouse/scripts/sql/00-DDL.sql /docker-entrypoint-initdb.d/00-DDL.sql

## Se copian los datasets para los respectivos Data Marts

### CIF y Data Vault
COPY ./data/datasets/transformed_data/Data_Marts/CIF_y_Data_Vault/Dimensiones /home/DATA/TABLAS/CIF/
COPY ./data/datasets/transformed_data/Data_Marts/CIF_y_Data_Vault/Hechos /home/DATA/TABLAS/CIF/

COPY ./data/datasets/transformed_data/Data_Marts/CIF_y_Data_Vault/Dimensiones /home/DATA/TABLAS/DV/
COPY ./data/datasets/transformed_data/Data_Marts/CIF_y_Data_Vault/Hechos /home/DATA/TABLAS/DV/

### MdA
COPY ./data/datasets/transformed_data/Data_Marts/MdA/Dimensiones /home/DATA/TABLAS/MDA/
COPY ./data/datasets/transformed_data/Data_Marts/MdA/Hechos /home/DATA/TABLAS/MDA/


