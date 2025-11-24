FROM postgres:17.5

## Dataset
# Capa RAW
COPY ./data/datasets/transformed_data/EDW/DV/RAW_LAYER/Hubs/ /home/DATA/Hubs/
COPY ./data/datasets/transformed_data/EDW/DV/RAW_LAYER/Links/ /home/DATA/Links/
COPY ./data/datasets/transformed_data/EDW/DV/RAW_LAYER/Satellites/ /home/DATA/Satellite/

# Capa de negocios
COPY ./data/datasets/transformed_data/EDW/DV/BUSINESS_LAYER/Hubs/ /home/DATA/Hubs/
COPY ./data/datasets/transformed_data/EDW/DV/BUSINESS_LAYER/Links/ /home/DATA/Links/
COPY ./data/datasets/transformed_data/EDW/DV/BUSINESS_LAYER/Satellites/ /home/DATA/Satellite/
