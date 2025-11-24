# **Enterprise Data Warehouse: Implementación de Arquitecturas CIF, Kimball & Data Vault 2.0**
Buenas a todos, bienvenidos a otro proyecto más donde seguiremos aprendiendo estrategias, conceptos, modelados y arquitecturas para nuestros sistemas de datos operativos y analíticos.    
En esta ocasión, no realizaremos el proyecto desde una mirada total (o mayoritaria) desde la ingeniería de datos, sino que uniremos las ramas de la Arquitectura y la Ingeniería de Datos.     
Esto se debe a que abordaré primero el diseño y las decisiones de modelado desde una perspectiva arquitectónica, evaluando diferentes patrones, estándares y arquitecturas con una visión estratégica.   
Luego, la parte de ingeniería de datos pasará por la selección e implementación de tecnologías finales, diseño e implementación de la capa de procesamiento y transformación, diseño e implementación de procesos automatizados y la materialización práctica de los diseños arquitectónicos.   
Toda solución buscará ser robusta y escalable.   

Este proyecto esta enfocado para empresas que enfrentan desafíos críticos en la selección e implementación de su arquitectura de data warehouse: corporaciones que requieren una única fuente de la verdad pero no saben si invertir en un EDW normalizado, empresas en crecimiento que necesitan agilidad analítica sin comprometer escalabilidad, y organizaciones con entornos complejos que buscan máxima flexibilidad para integrar adquisiciones y cambios regulatorios.   

> [!TIP]  
> Si es la primera vez que lees alguno de mis proyectos, me presento (caso contrario, puede ir directamente a la [**Tabla De Contenido**](#tabla-de-contenido)).      
> Soy Matías Alvarez, Ingeniero de Datos con experiencia en diseñar e implementar arquitecturas de datos end-to-end.      
> Mi trayectoria abarca desde arquitecturas ETL, Data Warehousing corporativo (CIF, Kimball, Data Vault) hasta plataformas Big Data distribuidas, siempre buscando transformar datos crudos en activos estratégicos con alto impacto medible. También realizo consultorías a pequeñas empresas que quieren empezar a gestionar su infraestructura de datos o mejorar lo ya realizado.   
> No solo he realizado soluciones con enfoque corporativo, también he realizado modelados de datos para juegos móviles y dado clases particulares para materias de programación, donde he guiado a estudiantes no solo hacia la comprensión de conceptos técnicos, sino hacia el autoconocimiento de sus propios procesos de aprendizaje, capacitándolos para alcanzar sus metas académicas y desarrollar una base sólida para su crecimiento profesional continuo.   
>   
> Considero que para entender un poco mejor mis proyectos es importante entender mi filosofía en este mundo de data engineering.   
> Para mí, la ingeniería de datos va más allá de ETLs y transformaciones.    
> Es un ejercicio de creatividad técnica metódica donde cada componente arquitectónico debe cumplir tres principios fundamentales:
> - Resolución Elegante de Problemas:     
>   No se trata solo de mover datos, sino de diseñar soluciones que escalen, se mantengan y evolucionen.    
>   Desafíos de performance, requisitos de latencia, calidad de los datos, entre otros son una oportunidad para innovar dentro de parámetros técnicos sólidos.
> - Linaje como Narrativa:     
>   El recorrido de los datos desde su origen hasta el insight accionable cuenta una historia.    
>   Documento meticulosamente cada transformación porque entiendo que la transparencia en el procesamiento es lo que convierte datos en información confiable.    
> - La Belleza de los Detalles:    
>    Esas pequeñas decisiones que a primera vista parecen insignificantes como una política de caching, una estrategia de indexación, un algoritmo de deduplicación, son las que en conjunto determinan si una arquitectura es meramente funcional o realmente excepcional.
>   
> Otra cosa que te encontrarás en mis proyectos es la forma de realizarlos, notarás que la documentación es tan importante como el código mismo.       
> He navegado por muchos repositorios que se limitaban a ser "un puñado de código" donde eran funcionales técnicamente, pero mudos narrativamente.     
> No revelaban el razonamiento detrás de las decisiones, no explicaban el "por qué" de cada arquitectura, el cómo se resolvieron los desafíos de rendimiento, o el para qué de cada transformación de datos.     
> Me parece paradójico que en una era con herramientas que facilitan más que nunca que "hablemos el mismo idioma técnico", parece que nos estamos alejando del significado detrás del código.     
> Por eso en cada proyecto me esfuerzo por:      
> - Contextualizar el problema de negocio antes de presentar la solución técnica.     
> - Realizar una implementación teórica fundamental relacionado a los temas de interés del proyecto que puede ser al inicio o en la sección especifica de una tecnología.       
>  Para evitar redundancias simplemente se hace una única vez en el proyecto más representativo, y utilizo etiquetas !TIP para referenciarlos cruzadamente, evitando redundancias y garantizando coherencia.    
> - Implementar una tabla de contenido que le permita observar lo realizado en el proyecto y le permita ir a la sección de su interés.     
> - Exponer mi proceso de pensamiento: por qué esta tecnología, por qué este enfoque.
> - Incluir evidencias visuales del funcionamiento para diferentes audiencias porque sé que no todos podrán o querrán clonar y ejecutar el código.     
> - Trazar el linaje completo desde el dato crudo hasta el insight accionable con transparencia y rigor.
> - Mencionar los aciertos, desaciertos, soluciones funcionales antes que elegantes (como excepción) y los desafíos superados.       
>    
> En cada uno de mis proyectos hay una historia de resolución de problemas donde los datos son el protagonista.    
> Siéntete libre de explorar, y ojalá encuentres tanto valor en leer estos proyectos como yo en crearlos.    

> [!IMPORTANT]    
> 1)       
> En general, mis proyectos están enfocados en dos partes: una teórica donde me centro en aquellos detalles de interés del proyecto y otra práctica donde se aplican esos conceptos.   
> Si no te interesa leer la parte teórica, no te preocupes, existe una tabla de contenido donde puedes saltar directamente a la parte práctica o a cualquier sección de tu interés.     
> 2)      
> GitHub presenta limitaciones en la carga de imágenes en READMEs.       
> Esto hace que no se puedan visualizar todas las fotos del proyecto, que son un complemento importante para explicar y desarrollar el mismo.        
> Mi solución fue cargarlas a un servicio de hosting externo y utilizar las URLs para incrustarlas en el README.     
> Esto hace que las imágenes funcionen en su mayoría pero hay algunos pocos casos donde se visualiza con pequeñas porciones de fondos blancos.       
> Para esos casos, puede abrir la imagen en una nueva pestaña.    
> Se deja un link en la parte inferior o superior de la imagen bajo la leyenda "Link Imagen".    
> En el caso que se borraran las imagenes desde el host puede buscar su versión análoga en la carpeta de imágenes/images.
> Véra que la parte final de la URL tiene definido el mismo nombre en la carpeta en cuestión.
>
> Mi recomendación es descargar el proyecto y visualizar el README usando una función de previsualización, por ejemplo en Visual Studio Code puede utilizar CTRL+SHIFT+V o su correspondiente combinación definida, de esta forma podrá visualizar todo el contenido y probar el proyecto.
>   
> Encontrará que en el README tendrá dos versiones de carga de imágenes:        
> - Una comentada que hace referencia a la versión en ./images.     
> - La utilizada que hace referencia a la URL externa de la imagen.         
>     
> Puede utilizar la versión local en caso que la segunda opción falle o no tenga internet.

Ahora si, volviendo al proyecto, el mismo tiene como objetivo implementar y comparar las tres principales arquitecturas de almacenes de datos con el propósito de:
- Explicar los fundamentos teóricos de cada enfoque.
- Observar y entender las capas de cada arquitectura.
- Explorar las particularidades de implementación de cada arquitectura.
- Aprender mediante la práctica las ventajas, desventajas y patrones de diseño específicos.

El desarrollo seguirá fielmente las metodologías propuestas por los referentes de cada arquitectura aplicando los modelos de datos apropiados para cada capa.

Las distintas arquitecturas a desarrollar serán:
1. **Corporate Information Factory (CIF)** siguiendo el enfoque de William H. Inmon (conocido como Bill Inmon).
   - **Modelado del EDW**: Mínimo en Tercera Forma Normal (3NF) pero con alguna normalización extra en ciertas tablas.
   - **Modelado de Data Marts**: Dimensional (conforme al enfoque de Kimball).
   - **Operational Data Store**: Como capa opcional y dada la naturaleza del negocio no se realizará.
   - **Enfoque**: Método Top-Down.
2. **Multidimensional Architecture (MdA)** siguiendo el enfoque de Ralph Kimball.
   - **Modelado de Data Marts**: Dimensional.
   - **Modelado del EDW**: Dimensional (Modelado Lógico, se desprende de los Data Marts)
   - **Enfoque**: Método Bottom-Up.
3. **Data Vault** (2.0) siguiendo el enfoque de Dan Linstedt.
   - **Modelado del EDW**: Data Vault (Hubs, Links, Satellites)
   - **Modelado de Data Marts**: Dimensional.
   - **Enfoque**: Método Top-Down.


El proyecto no solo será teórico si no que contendrá la implementación práctica de cada arquitectura.  
Todas las bases de datos y componentes se desplegarán de forma automatizada utilizando Docker garantizando un entorno reproducible y consistente.

Para agilizar el desarrollo y centrarse en la idea central del proyecto (el modelado y las arquitecturas) se utilizarán como fuente los datasets ya procesados y limpios provenientes de mi proyecto previo: "Plataforma de Datos Empresarial: Pipeline E2E, ETL Vectorizado, Orquestación Airflow, DW Dimensional y BI" (recomiendo darle una mirada al README para entender las distintas transformaciones de los datos).  
De esta forma se contiene la capa ETL inicial necesaria.  
Luego estos dataset serán transformados a los requerimientos de cada tipo de modelado su correspondiente capa en la arquitectura utilizada.  

> [!NOTE]  
> También se podría utilizar su versión análoga "Enterprise Data Factory: ETL Automatizado Y Análisis Dimensional".   
> Si bien esta versión presenta algunas diferencias en las soluciones ETL y en el procesamiento, los datos finales son mayoritariamente los mismos.

Como en la mayoría de mis proyectos se presentará un resumen teórico conciso y claro que facilite la comprensión de los conceptos clave haciendo el proyecto accesible para cualquier interesado.   
En la parte práctica tendrá la explicación de las decisiones tomadas junto a la explicación de descartes a opciones alternativas a las mismas.   

La puesta en marcha de todo el entorno se reducirá a la simple ejecución de un script bash sin requerir configuraciones o pasos manuales adicionales (aunque por obvias razones las consultas/observación de las distintas bases deberán ser realizadas de forma manual a través de las plataformas de bases de datos propuestas).   

> [!TIP]   
> Entiendo que no todos probarán el proyecto, por lo tanto, se provee fotos del avance de cada sección para ejemplificar cada solución.

Recuerde que puede utilizar la tabla de contenido para dirigirse a la sección de su interés.   
Si solo le interesa el desarrollo de las arquitecturas diríjase a "[**Parte Práctica**](#parte-práctica)".  
Si es una persona que recién está empezando en el mundo de los datos diríjase a "[**Fundamentos Necesarios Para El Proyecto**](#fundamentos-necesarios-para-el-proyecto)".  
Como recomendación personal recomiendo empezar desde la sección de "Modelado de datos" a partir de "[**Modelo Relacional - Normalización de Datos**](#modelo-relacional---normalización-de-datos)" para leer sobre los modelos de datos a utilizar, pasando luego a almacenes de datos donde hablaré de sus distintos tipos, objetivos, modelado,etc y terminaŕe hablando de las arquitecturas principales existentes según los casos de usos para los mismos.

> [!TIP]  
> Siempre que se pueda los ejemplos brindados tendrán relación con los datos utilizados en el proyecto.   
> En caso que no pueda brindar el ejemplo por alguna carencia del mismo se le agregara lo necesario para poder llevar la explicación de la mejor forma.

## Tabla De Contenido
- [**Objetivos**](#objetivos)
- [**Fundamentos Necesarios Para El Proyecto**](#fundamentos-necesarios-para-el-proyecto)
   - [**Teoría de los Datos**](#teoría-de-los-datos)
      - [**Datos, Información y Conocimiento**](#diferencia-entre-datos-información-y-conocimiento)
      - [**Ciclo De Vida de los Datos**](#ciclo-de-vida-de-los-datos)
      - [**Estructura de los Datos**](#tipos-de-estructura-de-los-datos)
         - [**Estructurados**](#datos-estructurados)
         - [**Semi Estructurados**](#datos-semi-estructurados)
         - [**No Estructurados**](#datos-no-estructurados)
   - [**Base de Datos**](#bases-de-datos)
      - [**Diferencia entre Base de Datos y Gestor de Bases de Datos**](#diferencia-entre-base-de-datos-y-gestor-de-bases-de-datos)
      - [**Tipos de Bases de Datos**](#tipos-de-bases-de-datos)
      - [**Lenguaje SQL (Structured Query Language)**](#lenguaje-sql-structured-query-language)
      - [**Diferencia entre cláusula, sentencia, consulta y comando**](#diferencia-entre-cláusula-sentencia-consulta-y-comando)
      - [**Claves en SQL**](#claves-en-sql)
         - [**Primaria**](#claves-en-sql)
         - [**Candidata**](#claves-en-sql)
         - [**Alternativa**](#claves-en-sql)
         - [**Foránea**](#claves-en-sql)
         - [**Claves con Significado de Negocio**](#claves-en-sql)
            - [**Natural**](#claves-en-sql)
            - [**Del Negocio**](#claves-en-sql)
         - [**Claves Técnicas/Artificiales**](#claves-en-sql)
            - [**Hash**](#claves-en-sql)
            - [**Subrogada**](#claves-en-sql)
      - [**Restricciones De Integridad**](#restricciones-de-integridad)
         - [**De Dominio**](#restricciones-de-integridad)
            - [**De Verificación**](#restricciones-de-integridad)
               - [**Integridad temporal**](#restricciones-de-integridad)
            - [**Restricciones nulas**](#restricciones-de-integridad)
         - [**Definida por el usuario**](#restricciones-de-integridad)
         - [**De la Entidad**](#restricciones-de-integridad)
         - [**Referencial**](#restricciones-de-integridad)
      - [**Transacciones**](#transacciones)
         - [**Modelos de Transacciones**](#modelos-de-transacciones)
            - [**ACID**](#acid)
            - [**BASE**](#base)
      - [**Tipos De Sistemas De Bases De Datos**](#tipos-de-sistemas-de-bases-de-datos)
         - [**OLTP (Online Transaction Processing)**](#oltp)
         - [**OLAP (Online Analytical Processing)**](#olap)
   - [**Definición de Arquitectura**](#arquitectura)
   - [**Modelado De Datos (En Bases de Datos Relacionales)**](#modelado-de-datos)
      - [**Herramienta Para Modelar Relaciones: Modelo Entidad-Relación**](#modelo-entidad-relacion)
         - [**Tipos de Relaciones**](#tipos-de-relaciones)
      - [**Modelo Relacional - Normalización de Datos**](#modelo-relacional---normalización-de-datos)
         - [**Tipos de Dependencias**](#tipos-de-dependencias)
            - [**Funcional**](#tipos-de-dependencias)
            - [**Parcial**](#tipos-de-dependencias)
            - [**Transitiva**](#tipos-de-dependencias)
            - [**Multivaluada**](#tipos-de-dependencias)
            - [**De Unión**](#tipos-de-dependencias)
         - [**Formas Normales y Ejemplo**](#formas-normales-y-ejemplo)
            - [**Primera Forma Normal**](#primera-forma-normal-1nf)
            - [**Segunda Forma Normal**](#segunda-forma-normal-2nf)
            - [**Tercera Forma Normal**](#tercera-forma-normal-3nf)
            - [**Forma Normal De Boyce-Codd (BCNF)**](#forma-normal-de-boyce-codd-bcnf)
            - [**Cuarta Forma Normal**](#cuarta-forma-normal-4nf)
            - [**Quinta Forma Normal**](#quinta-forma-normal-5nf)
         - [**Utilidad de Normalización y uso de FK**](#utilidad-de-normalización-y-uso-de-fk)
      - [**Modelo Dimensional**](#modelo-dimensional)
         - [**Estructura Dimensional**](#estructura-dimensional)
            - [**Tablas de Hechos**](#tablas-de-hechos)
               - [**Tipos de Tablas De Hechos**](#tipos-de-tablas-de-hechos)
                  - [**Transaccionales**](#tipos-de-tablas-de-hechos) 
                  - [**de Capturas Periódicas**](#tipos-de-tablas-de-hechos)
                  - [**de Capturas Acumuladas**](#tipos-de-tablas-de-hechos)
            - [**Tablas de Dimensiones**](#tablas-de-dimensiones)
               - [**Tipos de Tablas De Dimensiones**](#tipos-de-tablas-de-dimensiones)
                  - [**Conformadas**](#tipos-de-tablas-de-dimensiones)
                  - [**Desconformadas**](#tipos-de-tablas-de-dimensiones)
                  - [**Junk**](#tipos-de-tablas-de-dimensiones)
                  - [**Degeneradas**](#tipos-de-tablas-de-dimensiones)
         - [**Tipos de Esquemas**](#tipos-de-esquemas)
            - [**En Estrella**](#tipos-de-esquemas)
            - [**Copo de nieve**](#tipos-de-esquemas)
            - [**Constelación**](#tipos-de-esquemas)
         - [**Orden De Creación Del Modelo Dimensional**](#orden-de-creación-del-modelo-dimensional)
         - [**Estrategias de gestión de cambios: Slowly Changing Dimensions**](#estrategia-de-gestión-de-cambios-slowly-changing-dimensions)
            - [**Tipo 1**](#estrategia-de-gestión-de-cambios-slowly-changing-dimensions)
            - [**Tipo 2**](#estrategia-de-gestión-de-cambios-slowly-changing-dimensions)
            - [**Tipo 3**](#estrategia-de-gestión-de-cambios-slowly-changing-dimensions)
            - [**Tipo 4**](#estrategia-de-gestión-de-cambios-slowly-changing-dimensions)
            - [**Tipo 5**](#estrategia-de-gestión-de-cambios-slowly-changing-dimensions)
            - [**Tipo 6**](#estrategia-de-gestión-de-cambios-slowly-changing-dimensions)
            - [**Tipo 7**](#estrategia-de-gestión-de-cambios-slowly-changing-dimensions)
      - [**Modelo Data Vault**](#modelo-data-vault)
         - [**Estructura**](#estructura)
            - [**Hubs**](#hubs-centros)
               - [**Modelado: Patrones, Anti Patrones y Obsoletos**](#hubs-centros)
                  - [**Básico**](#hubs-centros)
                  - [**Con Clave Subrogada**](#hubs-centros)
                  - [**De Negocio**](#hubs-centros)
            - [**Links**](#links)
               - [**Modelado: Patrones, Anti Patrones y Obsoletos**](#links)
                  - [**Básico**](#links)
                  - [**Transaccional**](#links)
                  - [**De Referencia**](#links)
                  - [**Link-on-Link**](#links)
                  - [**Con Hash Key**](#links)
            - [**Satellites**](#satellites)
               - [**Modelado: Patrones, Anti Patrones y Obsoletos**](#satellites)
                  - [**Básico**](#satellites)
                  - [**De Efectividad**](#satellites)
                  - [**De Registro de Carga**](#satellites)
                  - [**Enlazado a otro Satélite**](#satellites)
                  - [**De Negocio**](#satellites)
                  - [**Para Unstructured Data**](#satellites)
         - [**Data Vault 2.0**](#data-vault-20)
            - [**Pilares Fundamentales**](#pilares-fundamentales)
              - [**Modelado**](#pilares-fundamentales)
              - [**Metodología**](#pilares-fundamentales)
              - [**Arquitectura**](#pilares-fundamentales)
            - [**Estructuras Agregadas**](#estructuras-agregadas)
               - [**Tablas Point In Time**](#tablas-pit-point-in-time)
               - [**Tablas Bridge**](#tablas-bridge)
               - [**Metadata Vault**](#metadata-vault)
            - [**Orden De Creación**](#orden-de-creación-data-vault-20)
   - [**Tipos De Cargas**](#tipos-de-cargas)
      - [**Cargas Completas**](#cargas-completas)
      - [**Cargas Incrementales**](#cargas-incrementales)
   - [**Data Warehouse**](#data-warehouse)
      - [**Diferencias entre Data Warehouse y SGDB**](#diferencias-entre-data-warehouse-y-sistema-gestor-de-bases-de-datos)
      - [**Arquitectura Completa de un Data Warehouse**](#arquitectura-de-un-data-warehouse)
      - [**Historia del Almacenamiento de Datos y la Toma de Decisiones**](#historia-del-almacenamiento-de-datos-y-la-toma-de-decisiones)
         - [**Surgimiento de los Sistemas de Apoyo a la Decisión (DSS)**](#surgimiento-de-los-sistemas-de-apoyo-a-la-decisión-dss)
         - [**Inicio de la Era del Almacenamiento de Datos**](#inicio-de-la-era-del-almacenamiento-de-datos)
         - [**Almacenamiento de Datos y los Pioneros: Inmon y Kimball**](#almacenamiento-de-datos-y-los-pioneros-inmon-y-kimball)
         - [**Avances en Tecnología y Procesamiento de Datos**](#avances-en-tecnología-y-procesamiento-de-datos)
         - [**El Surgimiento del Big Data**](#el-surgimiento-del-big-data)
         - [**NoSQL y la Informática en la Nube**](#nosql-y-la-informática-en-la-nube)
      - [**Tipos de Data Warehouse**](#tipos-de-data-warehouse)
         - [**Data Marts**](#data-mart)
            - [**Diseño de Data Marts**](#diseño-de-data-marts)
               - [**A través de dimensiones**](#diseño-de-data-marts)
                  - [**Arquitectónica**](#diseño-de-data-marts)
                     - [**Independiente**](#diseño-de-data-marts)
                     - [**Dependiente**](#diseño-de-data-marts)
                     - [**Híbrido**](#diseño-de-data-marts)
                  - [**Granularidad**](#diseño-de-data-marts)
                  - [**Funcional**](#diseño-de-data-marts)
                  - [**Tecnológica**](#diseño-de-data-marts)
                  - [**Geográfica**](#diseño-de-data-marts)
                  - [**De Modelado**](#diseño-de-data-marts)
                  - [**De Usuario Final**](#diseño-de-data-marts)
         - [**Enterprise Data Warehouse (EDW)**](#enterprise-data-warehouse-edw)
         - [**Operational Data Store (ODS)**](#operational-data-store-ods)
      - [**Cuadro Resumen de DW vs EDW Vs Mercado De Datos**](#cuadro-resumen-de-almacen-de-datos-vs-almacen-de-datos-corporativo-vs-mercado-de-datos)
      - [**Métodos de Construcción de un Data Warehouse**](#métodos-de-construcción-de-un-data-warehouse)
         - [**Top-Down**](#método-top-down)
         - [**Bottom-Up**](#método-top-down)
      - [**Evolución de los almacenes de datos**](#evolución-de-los-almacenes-de-datos)
         - [**Data Lake**](#data-lake)
         - [**Data Swamp**](#data-swamp-pantano-de-datos)
         - [**Data Lake House**](#data-lake-house)
- [**Transformación de Datos**](#transformación-de-datos)
   - [**Limpieza de Datos**](#transformación-de-datos)
   - [**Integración de Datos**](#transformación-de-datos)
   - [**Enriquecimiento de Datos**](#transformación-de-datos)
   - [**Formateo de Datos**](#transformación-de-datos)
- [**Arquitecturas para Data Warehouse**](#arquitecturas-para-data-warehouse)
    - [**Corporate Information Factory (CIF)**](#corporate-information-factory-cif)
      - [**Capas De La Arquitectura CIF**](#capas-de-la-arquitectura-cif)
         - [**Área de preparación**](#capas-de-la-arquitectura-cif)
         - [**Enterprise Data Warehouse**](#capas-de-la-arquitectura-cif)
         - [**Metadatos**](#capas-de-la-arquitectura-cif)
         - [**Entrega de datos**](#capas-de-la-arquitectura-cif)
         - [**Operational Data Store**](#capas-de-la-arquitectura-cif)
      - [**Fases de desarrollo en la arquitectura CIF**](#fases-de-desarrollo-en-la-arquitectura-cif)
    - [**Multidimensional Architecture (MdA)**](#multidimensional-architecture-mda)
      - [**Capas De La Arquitectura MdA**](#capas-de-la-arquitectura-mda)
         - [**Fuente de datos**](#capas-de-la-arquitectura-mda)
         - [**Back Room**](#capas-de-la-arquitectura-mda)
         - [**Front Room**](#capas-de-la-arquitectura-mda)
            - [**Enterprise Data Warehouse Bus Architecture**](#capas-de-la-arquitectura-mda)
            - [**Enterprise Data Warehouse Bus Matrix**](#capas-de-la-arquitectura-mda)
               - [**Tipos**](#capas-de-la-arquitectura-mda)
                  - [**Detailed Implementation Bus Matrix**](#capas-de-la-arquitectura-mda)
                  - [**Opportunity/Stakeholder Matrix**](#capas-de-la-arquitectura-mda)
                  - [**High-Level Bus Matrix**](#capas-de-la-arquitectura-mda)
         - [**Fases de desarrollo en la arquitectura MdA**](#fases-de-desarrollo-en-la-arquitectura-mda)
            - [**ETL**](#fases-de-desarrollo-en-la-arquitectura-mda)
            - [**Almacenamiento de datos**](#fases-de-desarrollo-en-la-arquitectura-mda)
            - [**Acceso a los datos**](#fases-de-desarrollo-en-la-arquitectura-mda)
            - [**Presentación de datos**](#fases-de-desarrollo-en-la-arquitectura-mda)
    - [**Data Vault**](#data-vault)
      - [**Capas De La Arquitectura Data Vault**](#capas-de-la-arquitectura-data-vault)
         - [**Área De Preparación**](#capas-de-la-arquitectura-data-vault)
         - [**Data Vault**](#capas-de-la-arquitectura-data-vault)
            - [**RAW Vault**](#capas-de-la-arquitectura-data-vault)
            - [**Business Vault**](#capas-de-la-arquitectura-data-vault)
         - [**Capas De Presentación**](#capas-de-la-arquitectura-data-vault)
            - [**Data Marts**](#capas-de-la-arquitectura-data-vault)
      - [**Fases de desarrollo en la arquitectura Data Vault**](#fases-de-desarrollo-en-la-arquitectura-data-vault)
         - [**Extracción de datos**](#fases-de-desarrollo-en-la-arquitectura-data-vault)
         - [**Creación y Almacenamiento en RAW Vault** ](#fases-de-desarrollo-en-la-arquitectura-data-vault)
         - [**Creación y Procesamiento del Business Vault** ](#fases-de-desarrollo-en-la-arquitectura-data-vault)
         - [**Creación de Data Marts**](#fases-de-desarrollo-en-la-arquitectura-data-vault)
         - [**Entrega de datos**](#fases-de-desarrollo-en-la-arquitectura-data-vault)
- [**Tabla Comparativa Entre las Arquitecturas**](#tabla-comparativa-entre-las-arquitecturas)
- [**Parte Práctica**](#parte-práctica)
   - [**Tecnologías**](#tecnologías)
      - [**Decisiones Tecnológicas y De Diseño**](#decisiones-tecnologicas-y-de-diseño)
   - [**Arquitectura De Carpetas Del Proyecto**](#estructura-de-carpetas-del-proyecto)
   - [**Credenciales Del Proyecto**](#credenciales-del-proyecto)
   - [**Gestor Del Proyecto**](#gestor-del-proyecto)
   - [**Explicación de las plataformas de base de datos**](#conectarse-usando-las-plataformas-de-base-de-datos)
      - [**Adminer**](#adminer)
      - [**DBeaver Cloud**](#dbeaver-cloud)
   - [**Documentación De Cada Arquitectura**](#documentación-de-cada-arquitectura)
   - [**Automatización: Docker & Bash**](#automatización-docker--bash)
   - [**Dataset Para El Proyecto**](#dataset-para-el-proyecto)
   - [**Resumen de Capa de Procesamiento Del Sistema Fuente**](#resumen-de-capa-de-procesamiento)
   - [**Desarrollo De Las Arquitectura**](#desarrollo-de-las-arquitectura)
      - [**Necesidades básica para cada Arquitectura**](#desarrollo-de-las-arquitectura)
         - [**Historización**](#desarrollo-de-las-arquitectura)
         - [**Soporte para Carga Incremental**](#desarrollo-de-las-arquitectura)
      - [**Desarrollo**](#corporate-information-factory-cif-1)
         - [**Corporate Information Factory (CIF)**](#corporate-information-factory-cif-1)
            - [**EDW CIF**](#edw-cif)
               - [**Estructura**](#estructura-del-edw)
                  - [**Entidades Fuertes**](#estructura-del-edw)
                  - [**Entidades Débiles**](#estructura-del-edw)
                  - [**Hechos**](#estructura-del-edw)
                  - [**Jerárquicas / Sub Clases**](#estructura-del-edw)
                  - [**Catálogos**](#estructura-del-edw)
                  - [**Relaciones / Puente**](#estructura-del-edw)
                  - [**Auditoría**](#estructura-del-edw)
                  - [**Histórica**](#estructura-del-edw)
                  - [**Otras**](#estructura-del-edw)
               - [**Diseño e Implementación**](#diseño-edw-cif)
                  - [**Estrategia De Descomposición De Datos**](#estrategia-de-descomposición-de-datos)
                     - [**Expresiones regulares**](#estrategia-de-descomposición-de-datos)
                     - [**APIs**](#estrategia-de-descomposición-de-datos)
                     - [**Web Scraping**](#estrategia-de-descomposición-de-datos)
                     - [**Modelos IAs**](#estrategia-de-descomposición-de-datos)
                  - [**Explicación De Modelado**](#normalizando-producto)
                     - [**Normalizando Producto**](#normalizando-producto)
                     - [**Normalizando Datos Geográficos**](#normalizando-datos-geográficos)
                     - [**Tablas de Hechos y Dimensional Temporal**](#tablas-de-hechos-y-dimensional-temporal)
               - [**Orden de carga**](#orden-de-carga)
               - [**Vistas**](#vistas)
                  - [**Ventas Consolidadas**](#vistas)
                  - [**Rentabilidad Productos**](#vistas)
                  - [**Clientes Históricos**](#vistas)
                  - [**Análisis de Proveedores**](#vistas)
            - [**Data Marts (CIF)**](#data-marts-cif)
               - [**Estructura**](#data-marts-cif)
                  - [**Ventas**](#data-marts-cif)
                  - [**Compras**](#data-marts-cif)
                  - [**Gastos**](#data-marts-cif)
                  - [**Rendimientos Empleados**](#data-marts-cif)
               - [**Enterprise Bus Matrix**](#enterprise-bus-matrix)
               - [**Enterprise Bus Matrix Architecture**](#enterprise-bus-matrix-architecture)   
         - [**Multidimensional Architecture (MdA)**](#arquitectura-multi-dimensional)
            - [**Data Marts MdA**](#data-marts-mda)
               - [**Ventas por Región y Categoría de Producto**](#data-marts-mda)
               - [**Compras por Provincia de Proveedor**](#data-marts-mda)
               - [**Gastos Operativos por Tipo y Localidad**](#data-marts-mda)
            - [**Enterprise Bus Matrix**](#enterprise-bus-matrix-1)
            - [**Enterprise Bus Matrix Architecture**](#enterprise-bus-matrix-architecture-1)   
               - [**Modelado**](#modelado-data-marts-mda)
               - [**Ventas por Región y Categoría de Producto**](#modelado-data-marts-mda)
               - [**Compras por Provincia de Proveedor**](#modelado-data-marts-mda)
               - [**Gastos Operativos por Tipo y Localidad**](#modelado-data-marts-mda)
         - [**Data Vault**](#arquitectura-data-vault)
            - [**EDW DV**](#edw-dv)
               - [**Raw Vault**](#raw-vault)
                  - [**Hub**](#hub)
                  - [**Links**](#links-1)
                  - [**Satellites**](#satellites-1)
               - [**Business Vault**](#business-vault)
                  - [**Hub**](#business-vault)
                  - [**Links**](#business-vault)
                  - [**Satellites**](#business-vault)
            - [**Data Marts DV**](#data-marts-cif)
               - [**Estructura**](#data-marts-cif)
                  - [**Ventas**](#data-marts-cif)
                  - [**Compras**](#data-marts-cif)
                  - [**Gastos**](#data-marts-cif)
                  - [**Rendimientos Empleados**](#data-marts-cif)
               - [**Enterprise Bus Matrix**](#enterprise-bus-matrix)
               - [**Enterprise Bus Matrix Architecture**](#enterprise-bus-matrix-architecture)  
      - [**Resumen y Conclusión**](#resumen-y-conclusión)
      - [**Ejecución Del Proyecto**]()
         - [**¿Qué hacer si el gestor falla?**](#qué-hacer-si-el-gestor-falla)
      - [**Otros Proyectos**](#otros-proyectos)


## **Objetivos**
La idea principal de este proyecto es:
- Comprender las arquitecturas, las diferencias y  su forma de modelar de cada tipo de almacén de datos.
- Diseñar e implementar las arquitecturas necesarias para llevar a cabo los distintos Data Warehouse.
   - Elección correcta de tecnologías.
   - Elección correcta de tipo de modelo según tipo de capa.
- Analizar las ventajas, desventajas y presentar los resultados de manera clara y concisa que permitirán generar una comparación y contraste en cada arquitectura.
- Crear de forma completa la documentación del:
   - Proyecto.
   - Cada Capa de datos las Arquitecturas:
      - Almacén de datos.
      - Data Marts.
- Automatizar todo el proyecto a través de:
   - Docker Compose & DockerFiles.
   - Scripts Bash.
      - Automatización de carga de tablas y configuraciones de los distintos servicios.
      - Gestor del proyecto.
- Ejemplificar caso de usos y necesidades.
- Los sistemas de almacenamientos deben ser capaz de: 
   - Gestionar Cargas Incrementales.
   - Almacenar cualquier tipo de cambios variando la estrategia:
      - Tablas de Historización.
      - Slowly Changing Dimensions.
   - Cumplir con los enfoques propuesto por sus creadores.

## Fundamentos Necesarios Para El Proyecto  
Antes de empezar me gustaría hacer un breve repaso de los conocimientos mínimos que se necesitan para sacar el máximo provecho del proyecto.   
Mi intención no es profundizar en los fundamentos pero sí dar una pantallazo rápido y eficaz en aquellos puntos que son importante para el desarrollo de este proyecto.   
Notará que la gran mayoría de las secciones tienen una gran correlación con lo hablado en la parte práctica.   
Si no está muy familiarizado con los conceptos básicos le recomiendo encarecidamente que la lea detalladamente y busque ejemplos adicionales para enriquecer su conocimiento.   

### **Teoría de los Datos**

Los datos son representaciones de hechos, conceptos o instrucciones en un formato adecuado para su comunicación, interpretación o procesamiento por personas o máquinas.  
Asi "tal cual" son solo piezas de información en bruto sin un contexto que les dé significado.  

Por ejemplo:  
``` python
   Algo como "47" es un dato pero sin contexto adicional no sabemos si representa una edad, una temperatura, o una cantidad.
```
### Diferencia entre Datos, Información y Conocimiento  
- **Datos**: Como mencione son solo elementos individuales que representan hechos o cifras, sin un significado o contexto adicional. 
   ``` python
      "Matías Alvarez", "Ingeniero de datos", "47", "Azul", etc
   ```
- **Información**: Es cuando el o los datos toman un significado y son capaces de responder a una pregunta concreta. 
   ``` python
      "Matías Alvarez es un Ingeniero de datos".
   ```
- **Conocimiento**: Es el resultado de procesar y analizar los datos para generar información que se puede utilizar para tomar decisiones. Se basa en la interpretación y contexto de los datos. 
   ``` python
      "Matías Alvarez es una persona cualificada, responsable, proactiva, segura y confiable para aplicar al puesto de Ingeniero de datos 
      de la empresa basado en la información aportada por recursos humanos en base a su CV, experiencia, proyectos y entrevistas". 
   ```

### **Ciclo de Vida de los Datos**  
El ciclo de vida de los datos describe las etapas por las que pasan los datos desde su creación hasta su eliminación.  
No todos los autores se ponen de acuerdo con la definición exacta de etapas que comprende el ciclo de vida de los datos pero en general se pueden definir las siguientes:
1. **Creación o Captura**: Los datos se generan o se recogen a partir de diversas fuentes.
2. **Almacenamiento**: Los datos se guardan en sistemas de almacenamiento adecuados.
3. **Procesamiento**: Los datos se transforman, analizan y utilizan para extraer información.
4. **Distribución**: La información derivada de los datos se comparte con los usuarios interesados.
5. **Uso**: Los usuarios aplican la información para apoyar decisiones o acciones.
6. **Retención**: Los datos se almacenan durante un período según políticas de retención.
7. **Archivado**: Datos menos relevantes se almacenan a largo plazo en sistemas de menor costo.
8. **Eliminación**: Los datos se destruyen cuando ya no son necesarios.

## Tipos de Estructura de los Datos
Según cómo se organicen un conjunto de datos estos pueden categorizarse como:  
### **Datos Estructurados**:
Son datos que se organizan en un formato definido y predecible generalmente en tablas con filas y columnas.  
Los ejemplos típicos son: Bases de datos relacionales, hojas de cálculo, archivos CSV (separados por comas), etc.  
Para tener una idea visual, si abrieramos un archivo CSV con el bloc de notas veríamos ver su encabezado (primera línea, aunque puede no estar) y en las siguiente tendríamos el valor de cada campo separados por una coma o cualquier otro separador (el separador siempre es consistente en todo el archivo, los más comunes son: ",", ";", "|", "\t" (tabulador))
``` 
         proyecto,autor,github  
         Arquitecturas y Modelos De Datos para Data Warehouses,Matías Alvarez,MatiasAlvarezG 
         Disponibilización De Datos - API de catálogo de contenido: EDA, canalización ETL y FastAPI con Redis,Matías Alvarez,matiasg 
         ...
```  
Entonces, imaginemos ahora que tenemos la base de datos relacional y queremos cargar una tabla llamada "proyectos" con el esquema igual al encabezado del CSV usando los valores del CSV.    
Al motor de la base de datos le tenemos que especificar que: queremos cargar una tabla basado en un archivo, el nombre de la tabla, la ruta del archivo y las carácteristicas del mismo (es decir su estructura como su símbolo de separación, si utiliza comillas dobles para frases, etc.).   

Con esta estructura obtenemos facilidad de acceso, manipulación y análisis mediante consultas SQL pero tenemos la contra de tener un esquema con rigidez que nos sería improductivo para datos no uniformes.

### **Datos Semi-Estructurados**:  
Son datos que no se organizan en tablas rígidas (con estructuras de filas y columnas) pero aún así poseen una estructura interna que facilita su organización.  
Estos datos generalmente se encuentran en archivos XML y JSON.  
Por ejemplo, si vieramos el ejemplo del archivo CSV anterior pero ahora como un JSON podríamos tener algo como lo siguiente:
```json
         {
            "proyectos" : [
                        {
                           "nombre" : "Arquitecturas y Modelos De Datos para Data Warehouses",
                           "autor" : "Matías Alvarez",
                           "github" : "MatiasAlvarezG"
                        },
                        {
                           "nombre" : "Disponibilización De Datos - API de catálogo de contenido: EDA, canalización ETL y FastAPI con Redis",
                           "autor" : "Matías Alvarez",
                           "github" : "MatiasAlvarezG"
                        },
                        ...
            ]
         }
```
Las partes del JSON son:
- **Objeto Raíz**: Contiene un único objeto que encapsula toda la información del JSON. En el ejemplo sería todo lo que este adentro de la primera y última llave (**{** "proyectos":[] **}**).
- **Par Clave/Valor**: La estructura básica dentro de un objeto, donde cada clave está asociada a un valor. En nuestro caso "proyectos" es la clave y su valor es un arreglo de objetos.
- **Objetos en el arreglo**: Cada elemento dentro del arreglo es un objeto que representa un proyecto donde cada objeto tiene pares clave-valor. 

Menciono "*... podríamos tener algo como lo siguiente:*" porque también podría tener la siguiente forma:
```json
         {
            "proyectos" : {
                        "1": {
                           "nombre" : "Arquitecturas y Modelos De Datos para Data Warehouses",
                           "autor" : "Matías Alvarez",
                           "github" : "MatiasAlvarezG"
                        },
                        "2": {
                           "nombre" : "Disponibilización De Datos - API de catálogo de contenido: EDA, canalización ETL y FastAPI con Redis",
                           "autor" : "Matías Alvarez",
                           "github" : "MatiasAlvarezG"
                        },
                        ...
            }
         }
```
... o cualquier otra forma.  
Por ejemplo, en el segundo objeto con clave "2", podríamos quitar la clave autor y su valor. Esa es la flexibilidad que otorga JSON.  
```json
         {"proyectos" : {..., 
                        "2": {
                           "nombre" : "Disponibilización De Datos - API de catálogo de contenido: EDA, canalización ETL y FastAPI con Redis",
                           "github" : "MatiasAlvarezG"
                        },
                        ...
            }
         }
```
Este tipo de estructura es adecuado para datos con variabilidad pero su desventaja es que mas complejo realizar análisis que con los datos estructurados.

> [!TIP]   
> Generalmente utilizan este tipo las base de datos NoSQL basadas en documentos, como por ejemplo MongoDB o AWS DocumentDB.
> Hoy en día algunas bases de datos relacionales aceptan el formato JSON pero no obtendrá toda la ventaja que quisiera en este tipo de bases de datos.    
> Un ejemplo de esto es MySQL desde 5.7.8 y completamente mejorado desde 8.0.

### **Datos No Estructurados**:  
Por último los datos no estructurados son aquellos que no tienen un formato predefinido o una estructura reconocible.  
Estos datos se encuentran en archivos binarios, imágenes, videos, combinación de todos estos, etc.  
Una forma simple de ver esto es cuando necesitamos un programa específico para visualizar o interactuar con un archivo.   
La ventaja de este tipo de estructura es que se tiene una mayór flexibilidad a la hora de almacenar los datos ya que no se tiene un esquema definido.   
Por ejemplo podríamos tener una combinación de imágenes, audios y texto generando información diversa y de alto valor pero por otro lado tendríamos una mayor dificultad en la gestión y análisis de estos ya que requerimos de herramientas y técnicas especializadas para organizar, procesar y extraer esa información significativa.   

## **Bases de Datos**

### **Diferencia entre Base de Datos y Gestor de Bases de Datos**
Una base de datos es un conjunto ordenado, persistente y estructurado de datos que varian con el tiempo y representan una realidad objetiva donde la misma esta organizada independientemente de alguna aplicación.    

Un Sistema Gestor de Bases de Datos (DBMS/SGDB) es un sistema de software que permite a los usuarios crear, gestionar y manipular bases de datos.   
Estas permiten almacenar grandes volúmenes de información, acceder a ella de manera eficiente y realizar operaciones de consulta, actualización, inserción y eliminación de datos.    
El objetivo del diseño es asegurar la integridad, seguridad y disponibilidad de los datos.
Por dar algún ejemplo de gestores de bases de datos tenemos a MySQL, PostgreSQL, SQL Server, entre otros muchos.  

Un software para gestionar una base de datos debe contener las siguientes características:
- Los datos deben organizarse en tablas o estructuras similares facilitando su gestión y consulta.
- Los datos deben recuperarse y manipularse de forma eficiente.
- Deben permitir implementar reglas y restricciones para mantener la precisión y consistencia de los datos.
- Deben existir mecanismos para proteger los datos contra accesos no autorizados.
- Tienen que manejar grandes volúmenes de datos y soportar múltiples usuarios simultáneamente.

> [!TIP]  
> Cuando se combina el uso de una Base de Datos y un Sistema Gestor de Bases de Datos se obtiene un **Sistema de Bases de Datos**.  
> Como veremos más adelante existen dos tipos principales de sistemas de bases de datos.   

Antes de la existencia del SGDB los datos se almacenaban en el sistema de procesamiento de archivos o file system, con las siguientes desventajas y problemas:
1. **Redundancia e inconsistencia de los datos**
2. **Dificultad en el acceso de los datos**
3. **Problemas de integridad**  
   La confiabilidad de la información depende de que los datos satisfagan ciertas restricciones de consistencias.  
4. **Problemas de atomicidad**  
   Los sistemas siempre están sujetos a fallos.  
   Para algunas aplicaciones es crucial que si se produce un fallo, al recuperar el sistema, los datos vuelvan al estado consistente inmediatamente anterior al fallo.
5. **Anomalías en accesos concurrentes**  
   Para mejorar la performance y tiempo de respuesta, algunos sistemas permiten que múltiples usuarios actualicen el contenido de datos en forma simultánea.
   La interacción de actualización concurrente puede resultar en datos inconsistentes.
6. **Problemas de seguridad**   
   No todos los usuarios deben tener acceso a todos los datos.

### **Tipos de Bases de Datos**  
Dado que las bases de datos son colecciones de datos organizados, esto da pie a tener distintos tipos según la forma en que se organicen los mismos.  
La elección de cada tipo esta dada según la naturaleza de nuestros datos y los casos de usos que tengamos.  
Cada tipo de bases de datos tiene sus ventajas y desventajas y persiguen un objetivo diferente a los otros tipos.  
1. **Bases de Datos Relacionales (RDBMS)**  
   Organizan los datos en tablas que se pueden relacionar entre sí mediante claves.    
   Utilizan el modelo relacional para definir y manipular datos.   
   Los gestores mencionados anteriormente y los almacenes de datos (Data Warehouse) que se realizan en este proyecto pertenecen a este tipo.    
   
   Utilizan SQL (Structured Query Language) para la consulta y gestión de datos.   
   Permiten la normalización de datos para reducir la redundancia.   
   Explicaré con mayór detalle estas definiciones más adelante. 

2. **Bases de Datos No Relacionales (NoSQL)**  
   Diseñadas para manejar datos no estructurados o semiestructurados.   
   Ofrecen flexibilidad en la modelación de datos y son adecuadas para aplicaciones que requieren alta escalabilidad y rendimiento.  
   Hay que entender que hay distinto tipos de bases NoSQL (que significa "no solo SQL") por ejemplo alguno de estos tipos son:
   - **Basadas en Documentos**: Almacenan datos en documentos (por ejemplo, JSON). Ejemplos: MongoDB, CouchDB, DocumentDB.
   - **Clave-Valor**: Almacenan pares clave-valor. Ejemplos: Redis, DynamoDB.
   - **Columnar o basadas en columnas**: Almacenan datos en columnas en lugar de filas, optimizando la lectura de grandes volúmenes de datos. Ejemplos: Apache Cassandra, HBase.
   - **Grafos**: Optimizada para representar y consultar relaciones entre datos. Ejemplos: Neo4j, Amazon Neptune.

> [!TIP]  
> Puede encontrar proyectos mios utilizando algunas de las bases de datos mencionadas.  

3. **Bases de Datos Orientadas a Objetos (OODBMS)**  
   Almacenan datos en forma de objetos, tal como se utilizan en la programación orientada a objetos. Permiten la representación directa de objetos complejos. A este tipo pertenecen ObjectDB y db4o.

4. **Bases de Datos en la Nube**  
   Servicios de bases de datos proporcionados a través de la nube. Ofrecen escalabilidad y gestión simplificada.    
   Por mencionar algunas tenemos: Amazon RDS, Google Cloud SQL y Microsoft Azure SQL Database.

5. **Bases de Datos Distribuidas**  
   Almacenan datos en múltiples ubicaciones físicas, lo que permite la distribución geográfica y la redundancia.    
   Algunos ejemplos son Google Spanner y Apache Cassandra.

### **Lenguaje SQL (Structured Query Language)**  
Es el lenguaje estándar para la gestión y manipulación de bases de datos relacionales.  
El mismo se compone de varios sublenguajes que permiten realizar diferentes operaciones:
1. **Lenguaje de Definición de Datos (DDL - Data Definition Language)**  
   Permite definir y modificar la estructura de las bases de datos y sus objetos.   
   Las sentencias de este lenguajes son:   
     - **CREATE**: Usado para crear nuevas tablas, índices y otros objetos de base de datos.   
     - **ALTER**: Usado para modificar la estructura de objetos existentes.   
     - **DROP**: Usado para eliminar objetos de la base de datos.   

2. **Lenguaje de Manipulación de Datos (DML - Data Manipulation Language)**  
   Permite manipular y consultar los datos ALMACENADOS en las tablas.   
   Las sentencias de este lenguajes son:   
     - **INSERT**: Usado para insertar nuevos datos en una tabla. 
     - **UPDATE**: Usado para modificar datos existentes.   
     - **DELETE**: Usado para eliminar datos de una tabla.   

3. **Lenguaje de Control de Datos (DCL - Data Control Language)**  
   Permite controlar el acceso a los datos y gestionar permisos.    
   Las sentencias de este lenguajes son:   
     - **GRANT**: Concede permisos a usuarios o roles.
     - **REVOKE**: Revoca permisos previamente concedidos.  

4. **Lenguaje de Control de Transacciones (TCL - Transaction Control Language)**   
   Permite gestionar las transacciones de datos, asegurando la integridad y consistencia.    
   Las sentencias de este lenguajes son:   
     - **COMMIT**: Confirmar una transacción y hacer persistentes los cambios.   
     - **ROLLBACK**: Deshacer una transacción y revertir los cambios.   
     - **SAVEPOINT**: Crear puntos de restauración dentro de una transacción.   

5. **Lenguaje de Consulta de Datos (DQL - Data Query Language)**  
   Su propósito principal es consultar y recuperar datos de una base de datos.    
     - **SELECT**:    
     Consultar datos de una o más tablas permitiendo especificar que columnas y filas recuperar asi como también que filtros y orden obtener.     
     Tener en cuenta que se utiliza con algunas de las siguientes cláusulas:
        - **JOIN**: Combina filas de dos o más tablas basándose en una condición relacionada entre ellas.
        - **GROUP BY**: Agrupa filas que tienen los mismos valores en columnas especificadas, permitiendo aplicar funciones de agregación. 
        - **ORDER BY**: Ordena el conjunto de resultados por una o más columnas en orden ascendente (ASC) o descendente (DESC).
          
> [!NOTE]  
> En la práctica puede a llegar a combinarse los sublenguajes DQL y DML por ejemplo al utilizar la claúsura de tipo:   
> **SELECT** ... **INTO** ... y generar cierta confusión pero hay que entender que DQL y DML tienen roles distintos en la gestión de datos en SQL.

Estos sub lenguajes trabajan juntos para permitir la completa gestión de bases de datos relacionales desde la definición de estructuras hasta la manipulación y el control de los datos.

### Diferencia entre cláusula, sentencia, consulta y comando
- **Sentencia**: Es una instrucción SQL completa que realiza una acción. Puede incluir una o más cláusulas y siempre termina con un punto y coma (;).
    - Ejemplo:
    ``` sql
        -- Aumentar el salario de aquellos empleados que trabajan en Administración.
        UPDATE Dim_Empleado SET salario = salario * 1.1 WHERE Sector = 'Administración'; 
    ```
- **Cláusula**: Es una PARTE de una sentencia SQL que realiza una función específica.  
   Modifica o complementa una sentencia principal (como SELECT, INSERT, etc) y no puede ejecutarse por sí sola. 
    - Ejemplo:
    ``` sql
        SELECT 
        /*
        Que podría utilizarse para una sentencia como:
        SELECT * FROM Dim_Cliente WHERE Mayor_Edad = 1; -- Filtrar registros de clientes por mayoría edad.
        */
    ```
- **Consulta**: Es una sentencia que recupera datos. No modifica datos, solo los lee.
    - Ejemplo:
    ``` sql
        SELECT * FROM Dim_Cliente WHERE Pais = 'Argentina'; -- Buscar clientes que sean de Argentina.
    ```
- **Comando**:  
            Puede ser sinónimo de "sentencia" en algunos contextos pero se refiere a aquellas acciones que modifican los datos.  
    - Ejemplo:
    ``` sql
        DELETE FROM tmp_ventas WHERE Precio <= -1; -- Eliminar aquellos registros que tienen un precio erroneo en la tabla temporal ventas.
    ```
    
> [!NOTE]   
> Tener en cuenta que puede referirse a instrucciones fuera de SQL (por ejemplo a comandos realizados en la CLI de un gestor de bases de datos). 

## **Claves en SQL**
Las claves son fundamentales para garantizar la integridad y la correcta relación entre las tablas en una base de datos.  
Cada tipo de clave tiene una función específica.   

- **Clave Primaria** (PK - Primary Key):  
  Es un atributo (o un conjunto de atributos) que identifica de manera única cada fila de una tabla. No puede tener valores nulos y debe ser único para cada registro.    
  Cuando es un conjunto de atributo se dice que la clave primaria es compuesta.   
  Estas deben usarse solo en ocasiones donde el caso de uso de la tabla permite el uso del mismo, caso contrario es mejor usar una Primary Key simple.    
  Por ejemplo: En una tabla de "Sucursales", el "ID de la sucursal" podría ser la clave primaria, garantizando que cada sucursal sea identificada de manera única.

> [!NOTE]   
> Puede ser Natural, De Negocio, Subrogada o Hash.   
> Estas son explicadas en las siguientes líneas.

- **Clave Candidata** (CK - Candidate Key)  
   Una clave candidata es una columna o un conjunto de columnas que puede ser utilizada como clave primaria.  
   Una tabla puede tener múltiples claves candidatas pero solo una puede ser elegida como clave primaria.  

- **Clave Alternativa** (AK - Alternate Key)  
   Una clave alternativa es cualquier clave candidata que no ha sido elegida como clave primaria.  

- **Clave Foránea** (FK - Foreign Key):  
  Es un atributo en una tabla que se refiere a la clave primaria de otra tabla.    
  Se utiliza para establecer y reforzar la relación entre las dos tablas.   
  Por ejemplo: En una tabla de "Venta", el "ID del Cliente" puede ser una clave foránea que se refiere a la clave primaria "ID del Cliente" en la tabla de "Cliente".   
  Esto permite vincular cada venta con un cliente específico.   
  La FK es importante porque establece que "se tiene información" del Cliente al que se realizó la venta ya que se almacena (existe) en la tabla Cliente.

- **Claves con Significado de Negocio**
   - **Clave Natural** (NK - Natural Key)  
      Una clave natural es una clave que se deriva de datos que ya existen en el mundo real.  
      Es decir, se utiliza un atributo que ya tiene un significado en el contexto del negocio para identificar de manera única cada fila.  
      Por ejemplo: El DNI de una persona.

   - **Clave Del Negocio** (BK - Business Key):
      Es un atributo o conjunto de atributos que el negocio utiliza para identificar entidades.    
      Especifica el contexto del negocio y esta sujeta a reglas del mismo.   
      Por ejemplo: Código de cliente + sucursal o número de factura + punto de venta, etc.

- **Claves Técnicas/Artificiales**
   - **Clave Hash** (HK - Hash Key):   
      Valor calculado mediante una función hash sobre uno o más atributos.  
      Es determinista (es decir, al aplicarse al función al mismo dato devuelve el mismo valor siempre).   
      Es útil para detectar cambios, por ejemplo:  
      si se tiene una clave hash calculado para los atributos concatenados: "27|Matias Alvarez" este tendría un valor como: '41012b908738e423ebd35e30d91bb5152353aba9752f18d85f19141ad8d8d7a2' si se aplicara un cambio como "28|Matías Alvarez" este devolvería otro hash.  

   - **Clave Subrogada** (SK - Surrogate Key)  
      Una clave subrogada es una clave artificial creada para identificar de manera única una fila en una tabla.   
      Generalmente, es un número entero generado automáticamente y no tiene ningún significado fuera de la base de datos.   
      Por ejemplo: Cuando se implementa el autoincremento en alguna columna cada vez que se inserta un nuevo registro.   
      El sistema le da el valor (generalmente empezando desde 1) a cada registro insertado aumentando su valor en (generalmente) en 1.

## **Restricciones De Integridad** 
Las restricciones (constraints) de integridad  se refieren a reglas específicas que se implementan para garantizar la precisión y coherencia de los datos dentro de una base de datos relacional.  
Estas reglas gobiernan los datos a medida que se insertan, actualizan y eliminan, evitando así la corrupción de datos no deseada y aplicando la estructura lógica deseada.   
Si no se definen se podría sufrir inconsistencias, ambigüedades y errores que podrían afectar significativamente su usabilidad y confiabilidad.   
Es una parte esencial que los datos se adhieran a las reglas y estándares de calidad esperados generando  confiabilidad y solidez en el sistema de base de datos.  
Por lo general, se definen durante la fase de diseño de la base de datos y el gestor de la base de datos (SGBD) los aplica.

La definición de restricciones de integridad se puede detallar en varios aspectos:

- **De Dominio**:  
   Permite asegurar que todas las entradas en una columna dada sean consistentes y se encuentren dentro de un dominio definido.  
   Por ejemplo, si se espera que una columna tenga números positivos, la restricción de dominio evitará que se inserten números negativos o valores no numéricos.

   - **De Verificación**:  
   Estas restricciones permiten definir reglas más específicas para los datos dentro de una columna o conjunto de columnas.   
   Por ejemplo, una restricción de verificación puede requerir que un valor de porcentaje esté entre 0 y 100 o que una entrada de fecha de nacimiento sea anterior a la fecha actual.  
      - **Integridad temporal**:  
      Garantiza la precisión y coherencia de los datos de fecha y hora dentro de la base de datos, a menudo asegurando que los valores de fecha y hora sigan secuencias lógicas y se adhieran a formatos definidos.
         ``` sql   
         CREATE TABLE IF NOT EXISTS cliente (
            ... -- Atributos que no nos interesan por ahora
            Año_Aprox_Nacimiento INT NOT NULL CHECK ("año_aprox_nacimiento" >= 1910), 
            ...
         );
         ```
   Un ejemplo general como restricción de verificación podría ser: 
   ``` sql
      CREATE TABLE IF NOT EXISTS venta ( 
         ... -- Atributos que no nos interesan por ahora
         Precio DECIMAL(12,2) NOT NULL CHECK (Precio >= -1), 
         Cantidad INT NOT NULL CHECK (Cantidad >= 1), 
         ...
      );
   ```


   - **Restricciones nulas**:  
   Esto determina si se puede permitir un valor nulo para un atributo en particular. Si se aplica una restricción nula a una columna, garantiza que cada fila de esa columna debe contener un valor.
   ``` sql 
      CREATE TABLE IF NOT EXISTS producto_fuente_de_poder (
         ... -- Atributos que no nos interesan por ahora
         Potencia_Combinada_W_3V INT NOT NULL CHECK (Potencia_Combinada_W_3V >= 0), -- Restriccion de valores nulo junto a restricción de verificación
         ... 
      );
   ```
- **Definida por el usuario**:   
   Son específicas de la lógica comercial o las reglas que pertenecen al caso de uso particular de la base de datos.  
   Por ejemplo, una restricción definida por el usuario puede requerir que el salario de un empleado no supere una cierta cantidad o que la edad de un cliente sea mayor de 18 años. Estas reglas se pueden adaptar a los requisitos específicos de una aplicación determinada.   
   ``` sql 
      -- Tabla que relaciona aquellos productos que vienen en kit
      CREATE TABLE IF NOT EXISTS relacion_conjunto_producto (
         IdProducto INT NOT NULL REFERENCES producto(IdProducto),
         IdProductoIncluido INT NOT NULL REFERENCES producto(IdProducto),
         ... -- Atributos que no nos interesan por ahora
         PRIMARY KEY (IdProducto, IdProductoIncluido),
         CONSTRAINT chk_no_auto_referencia CHECK (IdProducto <> IdProductoIncluido) -- No tiene sentido decir que el producto con id 1 viene con el id 1
      );
   ``` 

- **De la Entidad**:  
   Esto se refiere a la unicidad de las filas dentro de una tabla, normalmente aplicada mediante el uso de claves primarias.   
   La clave principal identifica de forma única un registro en una tabla y la integridad de la entidad garantiza que no existan claves duplicadas, manteniendo así la distinción de cada registro.    
   También entra aquí la restricción de unicidad (cada valor solo puede existir una vez).
   ``` sql 
      -- Clave primaria simple
      CREATE TABLE IF NOT EXISTS tipo_sociedad_empresa (
         IdSociedad SERIAL PRIMARY KEY,
         ... -- Atributos que no nos interesan por ahora
      );

      -- Clave primaria compuesta 
      CREATE TABLE IF NOT EXISTS tipo_partido (
         IdPartido INT NOT NULL,
         IdProvincia INT NOT NULL REFERENCES tipo_provincia(IdProvincia),
         ... -- Atributos que no nos interesan por ahora
         PRIMARY KEY (IdPartido, IdProvincia)
      );
   ``` 

- **Referencial**:  
   Esta restricción garantiza que las relaciones entre las tablas permanezcan consistentes.  
   Cuando una tabla tiene una clave externa que es una referencia a la clave principal de otra tabla, la integridad referencial garantiza que se mantenga esta conexión.   
   Si se elimina o altera un registro al que hace referencia una clave externa, la base de datos tomará acciones definidas como actualizar la clave de referencia o denegar el cambio.
   ``` sql 
      CREATE TABLE IF NOT EXISTS venta (
         IdVenta SERIAL PRIMARY KEY,
         IdFecha_Venta INT NOT NULL REFERENCES tipo_fecha(IdFecha),
         IdFecha_Entrega INT NOT NULL REFERENCES tipo_fecha(IdFecha),
         ... -- Atributos que no nos interesan por ahora
      );
   ``` 

> [!NOTE]   
> Observaremos en la parte práctica del proyecto que hay ocasiones que si bien queremos tener integridad referencial no la queremos a nivel "físico" sino a nivel "lógico".   
> Esto significa que se garantiza que las restricciones se cumplen en los datos pero no es controlado desde la base de datos, sino, durante todo el proceso anterior a la carga de los mismos.     
> Este detalle es importante para distintos modelado de datos de base de datos.  

## **Transacciones**  
En el contexto de bases de datos una transacción es una secuencia de operaciones que se ejecutan como una unidad única y atómica.  
Esto significa que todas las operaciones dentro de una transacción deben completarse con éxito para que los cambios sean permanentes en la base de datos.  
Si alguna operación falla todos los cambios realizados hasta ese momento se revierten dejando la base de datos en su estado original (como si la transacción nunca hubiera ocurrido).

Un ejemplo típico de una transacción es transferir dinero de una cuenta bancaria a otra.  
Esta transacción incluye al menos dos operaciones: debitar una cuenta y acreditar otra. Ambas deben completarse con éxito para que la transacción se considere completa.

> [!NOTE]   
> ¿Nunca te paso (en Argentina) que al pagar con QR en algún local se te desacredite el dinero de tu cuenta pero el dinero no le llega al dueño del local?    
> Luego de unos minutos tu estado de cuenta vuelve al original.    
> El funcionamiento es parecido al descrito aquí.    
> La transacción inicia y pasa las verificaciones iniciales de tu cuenta (no estas bloqueado, tenes saldo, etc) pero a medida que avanza el proceso en algún punto este falla o no se procesa en el tiempo límite establecido y debe volver a su estado original.    
> Claramente a este nivel hay más procesos detrás de camara pero en esencia es el descrito aquí.   

### **Modelos de Transacciones**  
Los Modelos de Transacciones definen cómo las transacciones se manejan y se controlan para garantizar la integridad y la consistencia de los datos.   
Existen varios modelos de transacción cada uno con sus propias características y enfoques.   
Hablaré de los dos modelos principales pero hay más (generalmente orientado a sistemas/base de datos distribuidos).  

### **ACID**   
Es un conjunto de propiedades que garantizan la confiabilidad de las transacciones en un sistema de bases de datos.  
Asegura que las transacciones sean fiables y que los datos no se corrompan incluso en situaciones de alta concurrencia, fallos de sistema, o errores en las operaciones.     
Cada transacción se trata como una operación atómica que mantiene la consistencia del sistema aislandose de otras transacciones y garantizando la durabilidad de los cambios.   
Las transacciones en bases de datos relacionales están diseñadas para cumplir estas propiedades.

Es un acrónimo de:  
1. **Atomicidad** (**A**tomicity):  
   Asegura que todas las operaciones dentro de una transacción se completen exitosamente o, en caso de falla, se reviertan.  
   En otras palabras, una transacción es "todo o nada".

2. **Consistencia** (**C**onsistency):  
   Garantiza que una transacción solo puede llevar a la base de datos de un estado válido a otro estado válido cumpliendo todas las reglas y restricciones (como claves foráneas y restricciones de integridad).

3. **Aislamiento** (**I**solation):  
   Asegura que las transacciones que se ejecutan simultáneamente no interfieran entre sí.  
   Cada transacción debe ejecutarse como si fuera la única en el sistema sin ser afectada por otras transacciones concurrentes.

4. **Durabilidad** (**D**urability):  
   Una vez que una transacción se ha completado con éxito sus efectos persisten en la base de datos incluso en caso de fallos del sistema (por ejemplo, un corte de energía).

> [!NOTE]   
> Un error común es pensar que realizar una acción de actualización de datos puede ser considerada una transacción.     
> Las transacciones ocurren cuando se utilizan las cláusulas establecidas para las mismas.   
> Por ejemplo para iniciar una transacción en distintos motores debe utilizarse las palabras reservadas como:
> - BEGIN
> - START TRANSACTION
> - BEGIN TRANSACTION
> 
> Luego iria el conjunto de sentencias las cuales se quiere garantizar su consistencia, aislacion, durabilidad, etc   
>     
> Para determinar el final de una transacción se utiliza las clausuras (dependen del motor):  
> - Para confirmar cambios:
>     - COMMIT; 
> - Para deshacer cambios:
>     - ROLLBACK; 
> - Crear puntos de guardados:
>     - SAVEPOINT algún_nombre;
>     - ROLLBACK TO SAVEPOINT algún_nombre; (Rollback parcial)

Los casos de usos más comunes del modelo ACID son:
- **Sistemas Bancarios o Contabilidad**: Donde es crucial garantizar que las transacciones financieras se procesen correctamente sin pérdidas ni duplicaciones.
- **Sistemas de Reservas**: Para vuelos, hoteles, etc, cualquier ejemplo donde la consistencia es esencial para evitar la doble reserva de un mismo recurso.

### **BASE**   
Es un enfoque alternativo al modelo ACID más comúnmente utilizado en sistemas NoSQL donde la flexibilidad y escalabilidad a gran escala son más importantes que la estricta consistencia inmediata de los datos.  
Es un acrónimo que representa:  
1. **Básicamente Disponible** (**B**asically **A**vailable):  
   El sistema garantiza que los datos están básicamente disponibles en todo momento aunque no necesariamente con la consistencia más reciente.

2. **Estado Suave** (**S**oft State): El estado del sistema puede cambiar con el tiempo, incluso sin operaciones de entrada, debido a la eventual consistencia.

3. **Consistencia Eventual** (**E**ventual Consistency):  
   El sistema garantiza que eventualmente todas las réplicas de datos convergerán hacia un estado consistente pero no se asegura la consistencia inmediata después de cada transacción.

Los casos de usos para el modelo BASE son:
- **Aplicaciones Web de Alta Escalabilidad**: Como redes sociales y plataformas de comercio electrónico, donde la disponibilidad y la escalabilidad son más importantes que la consistencia inmediata.
- **Sistemas de Recomendaciones**: Donde se necesita alta disponibilidad y la capacidad de manejar grandes volúmenes de datos con baja latencia.
- **Sistemas de Registro de Datos de IoT**: Donde la llegada rápida de datos y la capacidad de escalar horizontalmente son esenciales.

## **Tipos De Sistemas De Bases De Datos**
Los sistemas de bases de datos se pueden optimizar principalmente para dos tipos de cargas de trabajo: procesamiento de transacciones y análisis de datos históricos.  
Según las necesidades que se tengan se diseñará la base de datos aplicando ciertos patrones de diseño junto a decisiones de hardware y configuraciones para lograr el objetivo deseado.

### **OLTP**
Cuando se tiene necesidades de velocidad de transacciones como inserciones, actualizaciones o eliminaciones en tiempo real y que además necesita consistencia inmediata se deberá utilizar un tipo de sistema OLTP (Online Transaction Processing).  

> [!TIP]  
> "Online" significa que el sistema procesa transacciones en tiempo real mientras los usuarios interactúan directamente con la base de datos.

Para lograr esto deberá crearse un esquema donde se utilice una normalización mínima en tercera forma normal (3FN) con índices para búsquedas rápidas con el objetivo de tener alto rendimiento en operaciones simples además que el diseño estará orientado a un modelo para aplicaciones.  
El modelo transaccional deberá ser ACID.  
Desde un punto de vista al hardware deberá utilizarse discos SSD/NVMe para baja latencia, tener memoria suficiente de caché de buffers a la vez que se tiene un CPU con buen rendimiento single-thread.
También deberá administrarse ciertas configuraciones a la base de datos para orientarse a este tipo de carga de trabajo.

> [!NOTE]  
> Además de tener las claves primarias y foráneas deberá aplicarse un correcto índice en aquellas columnas donde se utilizará la cláusula WHERE.   
> No todas las columnas deberán ser candidatas para ser indexadas pero si aquellas que donde: la columna se usa frecuentemente en filtros, la tabla es grande (por ejemplo por lo menos más de 12000 registros) y además/también se detecta que las consultas son lentas al verificarlas con EXPLAIN ANALYZE.

Ejemplo de una arquitectura OLTP Pura
```
   [Aplicación] -> [Base de Datos OLTP (MySQL/PostgreSQL)] -> [Réplicas de lectura]
```

Casos de usos donde se debería utilizar OLTP:
- Aplicaciones bancarias (transferencias, retiros)
- Sistemas de ventas y puntos de venta (POS)
- Sistemas de reservas (hoteles, aerolíneas)
- Registros médicos electrónicos
- Comercio electrónico (pedidos en tiempo real)

### **OLAP**
Por otro lado, cuando el caso de uso está orientado al análisis complejos de grandes volúmenes de datos históricos deberá utilizarse un diseño OLAP (Online Analytical Processing).

> [!TIP]  
> "Online" significa que los usuarios pueden realizar consultas complejas y análisis en tiempo real sobre datos históricos.

Para lograr esto deberá desnormalizar las tablas para tener un esquema dimensional en estrella o copo de nieve (se explica más adelante en [**Tipos de Esquemas**](#tipos-de-esquemas) en el modelado dimensional) y utilizar almacenamiento columnar para aumentar la velocidad de análisis (siempre que sea posible).  
Deberá proveerse índices especializados para aumentar la eficiencia de análisis.  
Por ejemplo utilizar índices bitmap para columnas con baja cardinalidad y si el sistema lo permite índices columnares.  
Otra estrategia necesaria será el particionamiento.   
Por último, la base de datos deberá estar optimizada para poder soportar escaneos completos.   
El modelo transaccional a utilizar será BASE.  

Desde un punto de vista el hardware deberá utilizarse discos HDD en RAID para grandes volúmenes, tener una gran cantidad de memoria RAM y que el CPU posea múltiples núcleos para procesamiento paralelo.
También deberá aplicarse ciertas configuraciones a la base de datos para orientarse a este tipo de carga de trabajo.

Ejemplo de una arquitectura OLAP Pura
```
   [ETL] -> [Data Warehouse (ClickHouse/Hive/Redshift/BigQuery)] -> [Herramientas BI (Apache SuperSet/Tableau/Power BI)]
```

Casos de usos donde se debería utilizar OLTP:
- Business Intelligence y cuadros de mando
- Análisis de tendencias de ventas
- Minería de datos y machine learning
- Reportes ejecutivos consolidados
- Análisis de comportamiento de clientes

## Arquitectura
En términos generales una arquitectura se refiere a la estructura fundamental de un sistema, un proyecto o cualquier tipo de entidad organizada.  
La arquitectura define los componentes principales del sistema y sus relaciones estableciendo cómo se integran y cómo interactúan entre sí para cumplir con los objetivos establecidos.  
La arquitectura puede aplicarse a una variedad de contextos:

- **Arquitectura de Proyectos**:  
Define la estructura general del proyecto como fases, entregables, recursos y relaciones entre diferentes componentes del proyecto.  
Establece cómo se gestionará el proyecto desde su inicio hasta su finalización.

- **Arquitectura de Archivos** (en un proyecto de software):  
Define cómo se organizan y estructuran los archivos y directorios. Incluye la disposición de los archivos fuente, archivos de configuración, documentación y otros recursos.

- **Arquitectura de Software**:  
Se centra en cómo se organizan y estructuran los componentes de software, cómo interactúan entre sí y cómo cumplen con los requisitos funcionales y no funcionales del sistema. Incluye componentes como módulos, interfaces y la comunicación entre ellos.

- **Arquitectura de Sistemas**:  
Describe la organización y la interacción entre hardware y software dentro de un sistema completo. Incluye la disposición de los componentes de hardware, el sistema operativo, el software y las redes.

Ahora en el contexto de un Data Warehouse, la arquitectura define cómo se estructuran y organizan los datos a lo largo de todo el proceso de almacenamiento, procesamiento y análisis. La arquitectura de un Data Warehouse se enfoca en manejar grandes volúmenes de datos, integrarlos desde diversas fuentes y proporcionar un entorno eficiente para consultas analíticas.


## **Modelado De Datos**
Es un marco conceptual que define cómo se estructuran, organizan y manipulan los datos en un SGBD.   
Proporciona reglas y convenciones para representar la información, las relaciones entre datos y las operaciones permitidas.  

El modelado contiene tres tipos de niveles:
- **Conceptual**:  
   Se enfoca en qué datos se necesitan sin preocuparse por cómo se almacenarán.   
   Se usan entidades, relaciones y cardinalidades. Es abstracto y comprensible para el usuario final.
- **Lógico**:  
   Transforma el modelo conceptual en un esquema de base de datos específico pero aún sin detalles de implementación física como índices o particiones.  
   Define las tablas, sus columnas, los tipos de datos, las claves primarias y foráneas.  
- **Físico**:  
   Es la implementación concreta del modelo lógico en el Motor de Base de Datos.  Se añaden índices, particiones, optimizaciones de almacenamiento, etc

### **Modelo Entidad-Relacion**  
Es un modelo conceptual de alto nivel que está basado en una percepción del mundo real que consta de una colección de objetos básicos llamados entidades y de las relaciones entre estos objetos.  
Una entidad es cualquier cosa en el mundo real que es distinguible de otros objetos, por ejemplo "Sucursal", "Producto", "Empleado".  
Las entidades se describen en una base de datos mediante un conjunto de atributos.    
Por ejemplo, la entidad "Sucursal" podría tener atributos como "ID de la Sucursal", "Nombre", "Dirección", etc.   

Podemos decir que tiene """cierta correspondencia"" con el paradigma orientado a objeto, es decir, se abstrae una entidad del mundo real a través de sus atributos internos pero en vez de también abstraer sus "funcionalidades" nos interesa cómo se relaciona con el resto de las entidades.  

> [!NOTE]  
> Se puede llamar modelo ER o DER (Diagrama Entidad Relación).

Existen distintos tipos de entidades:
   - **Fuertes**: Puede identificarse de forma única por sus propios atributos y puede existir de forma independiente.
   - **Débiles**:  
   Depende de otra entidad (la fuerte) para su propia existencia e identificación, requiriendo una relación con la entidad fuerte para poder identificar sus instancias.  
   Las entidades débiles siempre tienen relación muchos a uno con las entidades fuertes.
   
La estructura lógica general de una base de datos se puede expresar gráficamente mediante un diagrama ER que consta de los siguientes componentes básicos:  
- **Rectángulos**: Representan conjuntos de entidades. Pueden ser:
   - **Fuertes**: Se representa solo con el rectángulo.
   - **Débiles**:  Se representa con un rectángulo doble. 
- **Elipses/Ovalo**: Representan atributos. Los atributos pueden ser:   
   - **Simple/Descriptivo**: Se representa con el elipse y indica que el atributo no puede dividirse.
   - **Clave**: El texto interior del elipse se subraya y él mismo identifica la clave primaria.
   - **Compuesto**:   
      Se representa mediante sub-elipses/óvalos saliendo del atributo.    
      Indica que el atributo puede dividirse en partes más pequeñas.    
      Por ejemplo: Nombre Completo podría dividirse en "Nombre" y "Apellido". Su diseño físico indica otra tabla.
   - **Multivaluado**: Se representa con un óvalo doble e indica que puede tener más de un valor (por ejemplo separado por comas).
   - **Derivado**:   
      Se representa con un óvalo punteado.   
      Indica que su valor se puede calcular o derivar de otros atributos.   
      En general no se recomienda utilizar atributos derivados.     
      La idea es usaro solo en casos de uso donde calcular ciertos valores de la entidad padre es costoso y esta no cambia. Es para optimizar.      
      Por ejemplo: La edad se puede calcular en base a la fecha de nacimiento, también puede ser un atributo "Total" que depende de "Cantidad * Precio". 
- **Líneas**: Unen los atributos con los conjuntos de entidades y los conjuntos de entidades con las relaciones. Cada componente se etiqueta con la entidad o relación que representa.   
- **Rombos**: Representan relaciones entre conjuntos de entidades. 
   - **Doble Rombo**: Representan relación entre una entidad Fuerte y débil.
> [!NOTE]  
> (1)
> Según a cuantas entidades se relacionan se denomina relación:
> - Unaria: Se relaciona una entidad consigo misma.
> - Binaria: Se relacionan dos entidades.
> - Ternaria: Se relacionan tres entidades.
> - N-Arias: Se relacionan N entidades.
> 
> (2)    
> Las relaciones pueden contener atributos.   
> (3)    
> Las relaciones Muchos a Muchos deben modelarse a través de una tabla "Puente".


Por ejemplo: modelado de una entidad débil utilizada en la arquitectura CIF del proyecto.
<!-- <p align="center"> <img src="./imagenes/ejemplo_der_parcial_ubicacion_entidad.png"> </p> -->
<p align="center"> <img src="https://i.ibb.co/TxkcZKz5/ejemplo-der-parcial-ubicacion-entidad.png"> </p>

[Link Imagen](https://i.ibb.co/TxkcZKz5/ejemplo-der-parcial-ubicacion-entidad.png)

> [!NOTE]  
> Esta tabla se encarga de contener todas las ubicaciones de las entidades (sucursales, clientes, proveedores, empleados, etc).  

### **Tipos de Relaciones**
Las relaciones en una base de datos describen cómo las entidades están conectadas entre sí.  
Los tipos de relaciones pueden ser:
1. **Relación Uno a Uno (1:1)**:    
   Cada instancia de una entidad A está asociada con una única instancia de una entidad B y viceversa.  
   - **Ejemplo**: Cada empleado tiene un único número de identificación de empleado y cada número de identificación de empleado pertenece a un único empleado.

2. **Relación Uno a Muchos (1:N)**:    
   Una instancia de una entidad A está asociada con muchas instancias de una entidad B pero cada instancia de B está asociada con una sola instancia de A.     
   De misma puede existir la relación de Muchos a Uno (N:1).
   - **Ejemplo**: Un cliente puede comprar muchos productos físicos pero un producto físico puede ser comprado por un cliente.

3. **Relación Muchos a Muchos (M:N)**:    
   Muchas instancias de una entidad A pueden estar asociadas con muchas instancias de una entidad B y viceversa.  
   Como se mencionó anteriormente se utiliza una tabla intermedia para gestionar esta relación.
   - **Ejemplo**: Muchos productos son kits de productos, es decir, un producto X contiene el producto A, B, C, etc.   

> [!NOTE]   
> Veremos los 3 ejemplos mencionados en el modelado relacional de la arquitectura CIF para el almacén de datos corporativo (EDW).   

Visualmente las relaciones se representan de la siguiente manera:

<!-- <p align="center"> <img src="./imagenes/relaciones_y_representacion.png"> </p> -->
<p align="center"> <img src="https://i.ibb.co/svxNHV8L/relaciones-y-representacion.png"> </p>

[Link Imagen](https://i.ibb.co/svxNHV8L/relaciones-y-representacion.png)


Ejemplo de la entidad débil mencionada anteriormente pero ahora de forma completa junto a sus relaciones.
<!-- <p align="center"> <img src="./imagenes/ejemplo_der_CrowsFoot.png"> </p> -->
<p align="center"> <img src="https://i.ibb.co/yntV5JLB/ejemplo-der-Crows-Foot.png"> </p>

[Link Imagen](https://i.ibb.co/yntV5JLB/ejemplo-der-Crows-Foot.png)

### **Modelo Relacional - Normalización de Datos**   
En general el objetivo del diseño de las bases de datos relacionales es la generación de un conjunto de esquemas relacionales que nos permita almacenar la información sin redundancias innecesarias pero que también nos la permita recuperar fácilmente.  
La normalización persigue ese objetivo.  
Podemos definirlo como el proceso de estructurar la base de datos para obtener datos ordenados, reduciendo la redundancia (que de paso también beneficia en el ahorro de espacio), eliminar posibles errores lógicos y mejorando la integridad de los datos.    
Este proceso se realiza a través de lo que se denomina "Formas Normales" (generalmente denominadas FN) cada una con reglas específicas que deben seguirse. 

> [!NOTE]  
> (1)   
> Al generar esta simplificación debe lograrse sin que exista ningún tipo de pérdida de información.  
> (2)  
> Es importante entender la información de la empresa y el contexto de sus datos para modelar las distintas formas normales.   
> Por ejemplo: hay casos donde un atributo en cierto contexto puede dividirse pero en otros no.     
> Esto hace que para una empresa en su caso de uso su tabla no cumpla con la Primera Forma Normal pero en la otra si.   

Este modelo es utilizado para modelar los datos de la arquitectura Corporate Information Factory (CIF) propuesta por Bill Inmon para el almacen de datos empresarial (EDW).

#### **Tipos de Dependencias**
Para llevar a cabo la normalización de datos debe entenderse los siguientes conceptos:   
- **Dependencia Funcional**: Relación entre dos conjuntos de atributos donde un conjunto determina a otro.
   ```
   Otra definición: 
   "Un atributo Y de una relación depende funcionalmente de otro atributo X de la relación si a todo valor de X le corresponde siempre el mismo valor de Y".

   Se denota como: X -> Y y se lee: "X determina funcionalmente a Y".

   Al atributo X se lo denomina "Determinante".
   Al atributo Y se lo denomina "Dependiente".
   Donde para cada valor de X existe exactamente un valor de Y.
   ```
   La forma de detectar una dependencia funcional es si X identifica unívocamente a Y y si al cambiar X, necesariamente cambia Y.   

> [!NOTE]   
> Una dependencia funcional no trivial es aquella donde X -> Y y el atributo Y no es un subconjunto de X.  
> Es decir, si el valor de Y no esta incluido en X se dice que es una dependencia funcional no trivial.  
> Si Y fuera un subconjunto de X entonces se dice que es una dependencia funcional trivial.   

- **Dependencia Parcial**: Un atributo no clave (no forma parte de ninguna clave candidata ni primaria) depende de parte de una clave compuesta.  
   Se determina al detectar que la relación tiene clave primaria compuesta y que existen atributos que dependen de un subconjunto de la clave.

> [!TIP]    
> Otras denominaciones para atributo no clave: atributo no primo y atributo no principal.  

- **Dependencia Transitiva**: Un atributo no clave depende de otro atributo no clave.  
   Se detecta a través de la cadena de dependencias: X -> Y y Y -> Z, entonces transitivamente X -> Z.

- **Dependencia Multivaluada**: Indica que existen múltiples valores para un atributo de forma independiente de otros atributos.
   Se indica de la siguiente manera: X ->-> Y
   ```
   Una dependencia multivaluada X ->-> Y existe cuando para cada valor de X hay un conjunto de valores de Y asociados y este conjunto es independiente de otros atributos en la tabla. 
   Esto implica que Y y Z (otros atributos) son multivaluados e independientes entre sí dado X.
   ```

- **Dependencia de Unión**:  
   Una tabla satisface una dependencia de unión si se puede descomponer en múltiples proyecciones (tablas más pequeñas) y luego recobrar exactamente la tabla original mediante la unión natural de esas proyecciones (tablas), sin pérdida de información ni tuplas adicionales.

#### **Formas Normales y Ejemplo**

#### **Primera Forma Normal (1NF)**
Esta forma es el nivel más básico de normalización.   
Se trata de estructurar los datos en una estructura tabular bidimensional estricta similar a una hoja de cálculo simple, donde la intersección de cada fila y columna contiene exactamente un valor y no un conjunto de ellos.  
De esta forma se pasa de estructuras de datos complejas y anidadas a una forma simple y plana.    

Una tabla cumple con la 1NF si cumple con dos reglas fundamentales:

- **Todos los atributos deben ser atómicos**: Un atributo es atómico si los elementos del dominio son simples e indivisibles.
   ```
   | IdCliente | Nombre_Y_Apellido | 
   |-----------|-------------------|
   |     1     |  Matias Alvarez   |

   "Matias Alvarez" no es atómico y debe ser separado en dos columnas "Nombre" y "Apellido":

   | IdCliente | Nombre | Apellido |  
   |-----------|--------|----------|
   |     1     | Matias | Alvarez  |

   Hay que prestar atención a la naturaleza y contexto de los atributos en si, hay ocasiones en que puede parecer que un valor por contener "varias palabras" NO ES atómico, por ejemplo, las direcciones:

   | IdCliente |  Dirección    | Número |
   |-----------|-------------- |--------|
   |     1     | En la Esquina |   47   |

   En este caso la dirección "En la Esquina" es atómico, no puede dividirse en algo "más chico" ya que es indivisible.  
   ```

- **No debe haber Grupos Repetitivos**: No deben existir conjuntos de columnas que repitan el mismo tipo de información.

   ```
   | IdProducto | Nombre  | Color_1  |   Color_2    |   Color_3    |  
   |------------|---------|----------|--------------|--------------|
   |     1      | HD 4350 | Negro    |     NULL     |     NULL     |

   Tener columnas que "definen/contendrían lo mismo" es redundante y un error. Se debe abstraer en una sola:

   | IdProducto | Nombre  | Color |
   |------------|---------|-------|
   |     1      | HD 4350 | Negro |
   ```

> [!NOTE]     
> Si los productos pueden contener varios colores esta solución no es correcta.     
> Se deberá modelar una nueva tabla.   
> ```
> | IdProducto | Color    |
> |------------|----------|
> |     1      | Negro    |
> |     1      | Plateado |
>  ```
> La tabla inicia solo quedaría con su clave principal y su nombre:  
> ```
> | IdProducto | Nombre  | 
> |------------|---------|
> |     1      | HD 4350 | 
> ```

Luego existen prácticas o recomendaciones:

- **Definir una clave primaria**: Facilita la gestión de los datos y es fundamental para las formas normales siguientes.
   ```
   | Nombre_Y_Apellido | 
   |-------------------|
   |  Matias Alvarez   |

   Debe agregarse una columna que identifique de forma eficiente y correcta: 

   | IdCliente | Nombre_Y_Apellido | 
   |-----------|-------------------|
   |     1     |  Matias Alvarez   |
   ```

- **Independencia del Orden**:
     Debe existir una independencia del orden tanto de las filas como de las columnas esto significa que si los datos cambian de orden no deben cambiar sus significados.
     La tabla debe poder ser ordenada de cualquier manera sin perder información.   
     Es erróneo tener un orden de registros de inserción:
   ```
   |  NumOrden  | IdProducto | Nombre   | Color |
   |------------|------------|----------|-------|
   |     1      |     1      | HD 4350  | Negro |
   |     2      |     2      | HD 7850  | Negro |
   |     3      |     3      | RTX 4080 | Negro |

   En vez de eso debemos tener:

   | IdProducto | Nombre   | Color |
   |------------|----------|-------|
   |     1      | HD 4350  | Negro |
   |     2      | HD 7850  | Negro |
   |     3      | RTX 4080 | Negro |

   Notar que sería indistinto si se tuviera lo siguiente (ya que significa lo mismo): 

   | IdProducto | Nombre   | Color |
   |------------|----------|-------|
   |     1      | RTX 4080 | Negro |
   |     2      | HD 4350  | Negro |
   |     3      | HD 7850  | Negro |

   El orden de inserción de datos no tiene importancia.
   ```

> [!NOTE]  
> Es importante que NumOrden no tenga un sentido en el dominio del negocio (por ejemplo el número de orden de compra de un cliente).   
> Caso contrario NumOrden es importante. 
> Para el ejemplo NumOrden simplemente indica el orden de inserción de cada registro en la base de datos.    

De esta forma se logra eliminar grupos repetitivos transformando las estructuras de datos complejas y anidadas en una forma simple y plana.   
Ahora es "más" fácil de consultar los datos.   
Esto se debe a que es complejo el intentar buscar un valor específico dentro de una celda que contiene una lista separada por comas, por ejemplo.    
En ese caso debería aplicarse funciones de cadena como REGEX o LIKE (junto a uso de comodines) para buscar dentro de valores no atómicos. 
Además, se previenen problemas de inserción, actualización y eliminación causados por la repetición de datos en una misma celda o por la existencia de grupos repetitivos.

#### **Segunda Forma Normal (2NF)**   
La 2NF es el segundo nivel de normalización.   
Su característica fundamental es eliminar dependencias parciales lo que ocurre específicamente cuando la clave primaria es compuesta.    


Para cumplir con esta forma debe cumplirse:  
- **La Primer Forma Normal**.
- **Todos los atributos que no son clave principal deben depender únicamente de la clave principal (no existen dependencias parciales)**.
- 
> [!TIP]   
> Si la tabla tiene una clave primaria simple automáticamente cumple con la 2NF (asumiendo que cumple con 1NF).

   ```
   Observemos ahora una tabla que determina los distintos pedidos de compras de productos:

   | IdPedido | IdProducto |  Nombre   | Color | Cantidad | Precio |  Total |
   |----------|------------|-----------|-------|----------|--------|--------|
   |     1    |     1      |  RTX 4060 | Negro |     1    | 600000 | 600000 |
   |     2    |     2      |  HD 4350  | Azul  |     2    | 35000  | 70000  |
   |     3    |     3      |  HD 7850  | Verde |     3    | 50000  | 150000 |

   Podemos determinar que:
   La PK es (IdPedido, IdProducto)

   Las dependencias COMPLETA son:
   (IdPedido, IdProducto) -> Cantidad
   (IdPedido, IdProducto) -> Total # Dato derivado de Precio*Cantidad

   Las dependencias PARCIALES son:
   IdProducto -> Nombre
   IdProducto -> Color
   IdProducto -> Precio

   Es decir: El nombre, precio y color depende DEL PRODUCTO y no del tipo de PEDIDO al existir estas dependencias parciales nuestra tabla no cumple con la segunda forma normal.

   La solución es crear las siguiente dos tablas:

   tbl_producto:

   | IdProducto |  Nombre   | Color | Precio |
   |------------|-----------|-------|--------|
   |     1      |  RTX 4060 | Negro | 600000 |
   |     2      |  HD 4350  | Azul  | 35000  |
   |     3      |  HD 7850  | Verde | 50000  |

   tbl_detalle_pedido:

   | IdPedido | IdProducto | Cantidad |
   |----------|------------|----------|
   |     1    |     1      |    1     |
   |     2    |     2      |    2     |
   |     3    |     3      |    3     |
   ```

> [!NOTE]  
> El campo Total fue eliminado por ser un dato derivado (Cantidad * Precio).  
> Debe calcularse en la consulta o aplicación.  
> Es correcto agregarlo solo cuando se necesita registrar el precio al momento del pedido (por posibles cambios futuros).

Al aplicar la 2NF se elimina la redundancia de datos que dependen solo de una parte de la clave facilitando las actualizaciones y asegurando la consistencia.     
En el ejemplo, los datos de productos ahora se almacenan una sola vez y no se repiten en cada pedido.   

#### **Tercera Forma Normal (3NF)**
Esta Forma Normal soluciona problemas específicos que la Segunda Forma Normal (2NF) deja intactos (y por ende la 1NF también).      
La idea es eliminar todas las dependencia transitiva separándolas en otras tablas.  

Para que una tabla cumpla con la 3NF debe:
- **Cumplir con la Segunda Forma**.
- **No debe existir ninguna dependencia funcional transitiva de los atributos no clave respecto a la clave primaria** (ningún atributo no clave debe depender de otro atributo no clave).

   ```
   Por ejemplo siguiendo el ejemplo tbl_producto donde le agregamos el atributo "CodigoColor" para ejemplificar la 3NF.

   | IdProducto |  Nombre   | Color | CodigoColor | Precio |
   |------------|-----------|-------|-------------|--------|
   |     1      |  RTX 4060 | Negro |     NEG     | 600000 |
   |     2      |  HD 4350  | Azul  |     AZU     | 35000  |
   |     3      |  HD 7850  | Verde |     VER     | 50000  |


   Dependencias Funcionales:
   IdProducto -> Nombre, Color, CodigoColor, Precio  
   Color -> CodigoColor # Aca detectamos la dependencia Transitiva. Color es Determinante de CodigoColor pero Color es Dependiente de IdProducto.

   El problema nace que si el codigo color cambiara hay que actualizar todos los productos con ese color.
   Para solucionar la dependencia transitiva movemos el atributo dependiente a una nueva tabla.

   Tabla: tbl_color   
   | IdColor | Color | CodigoColor |
   |---------|-------|-------------|
   |    1    | Negro |     NEG     |
   |    2    | Azul  |     AZU     |
   |    3    | Verde |     VER     |

   Tabla: tbl_producto   
   | IdProducto |  Nombre  | IdColor | Precio |
   |------------|----------|---------|--------|
   |     1      | RTX 4060 |    1    | 600000 |
   |     2      | HD 4350  |    2    | 35000  |
   |     3      | HD 7850  |    3    | 50000  |
   ```

De esta forma todos los atributos dependen de la clave primario y cualquier inserción o actualización solo se hace en un único lugar.  

#### **Forma Normal de Boyce-Codd (BCNF)**
La Forma Normal de Boyce-Codd (BCNF) es una versión más estricta de la Tercera Forma Normal (3NF) que elimina todas las dependencias funcionales donde el determinante no es una superclave candidata.  
Se considera una extensión de la 3NF para manejar casos especiales donde existen múltiples claves candidatas compuestas que se superponen.

> [!NOTE]  
> BCNF es más estricta que 3NF.  
> Toda tabla en BCNF está automáticamente en 3NF pero no viceversa.  
> Para la mayoría de casos BCNF es el nivel óptimo de normalización para eliminar redundancias.

Para que una tabla cumpla con BCNF, debe satisfacer:
- **Estar en Tercera Forma Normal (3NF)**.
- **Todo determinante debe ser una clave candidata** (X -> Y donde X es una clave candidata)

   ```
   Asumamos para este ejemplo que tenemos la tabla:

   | IdProducto | IdProveedor | IdSucursal | CategoriaPrecio |
   |------------|-------------|------------|-----------------|
   |     1      |      1      |     1      |    Mayorista    |
   |     1      |      1      |     2      |    Mayorista    |
   |     2      |      2      |     1      |    Minorista    |
   |     2      |      2      |     3      |    Minorista    |

   Donde la idea del modelo es que: 
   Un proveedor suministra un producto a múltiples sucursales.
   Para cada producto y proveedor la categoría de precio (que puede ser mayorista o minorista) es fija e independiente de la sucursal.

   Tenemos que:

   Clave Primaria: (IdProducto, IdProveedor, IdSucursal)

   Dependencias Funcionales:
   (IdProducto, IdProveedor, IdSucursal) -> CategoriaPrecio  (tenemos una dependencia trivial porque CategoriaPrecio es subconjunto de la clave primaria)
   (IdProducto, IdProveedor) -> CategoriaPrecio  (es una depenedncia no trivial)

   La dependencia (IdProducto, IdProveedor) -> CategoriaPrecio viola BCNF porque (IdProducto, IdProveedor) no es una clave candidata.  
   Esto causa redundancia ya que la categoría de precio se repite para cada sucursal para el mismo producto y proveedor.  
   Ahora si la categoría de precio cambia para un par producto-proveedor se debería actualizar múltiples registros lo que podría generar anomalías de actualización.

   Para solucionar esto debemos dividir la tabla para eliminar la dependencia que viola BCFN

   Tabla: tbl_proveedor_producto donde la PK es (IdProducto, IdProveedor)
   | IdProducto | IdProveedor | CategoriaPrecio |
   |------------|-------------|-----------------|
   |     1      |      1      |    Mayorista    |
   |     2      |      2      |    Minorista    |
   

   Tabla: tbl_suministro_sucursal donde la PK es (IdProducto, IdProveedor, IdSucursal)
   | IdProducto | IdProveedor | IdSucursal |
   |------------|-------------|------------|
   |     1      |      1      |      1     |
   |     1      |      1      |      2     |
   |     2      |      2      |      1     |
   |     2      |      2      |      3     |

   ```

De esta forma BCNF garantiza que no existan dependencias funcionales donde el determinante no sea clave candidata, eliminando así toda redundancia causada por dependencias funcionales.  
Se evitan anomalías de inserción, actualización y eliminación.

#### **Cuarta Forma Normal (4NF)**
Para cumplir con 4NF una tabla debe:
- **Estar en Forma Normal de Boyce-Codd (BCNF)**.
- **No tener dependencias multivaluadas no triviales**.

   ```
   Asumamos para este ejemplo que tenemos la tabla:

   | IdEmpleado |   Sector   |   Cargo    |
   |------------|------------|------------|
   |     1      |   Ventas   |  Gerente   |
   |     1      |   Ventas   |  Analista  |
   |     1      |  Marketing |  Gerente   |
   |     1      |  Marketing |  Analista  |
   |     2      |     TI     | Consultor  |
   |     2      |     TI     |  Analista  |

   Donde la idea del modelo es que: 
   Un empleado puede trabajar en múltiples sectores (Ventas, Marketing, TI, etc).
   Un empleado puede tener múltiples cargos (Gerente, Analista, Consultor, etc).
   Los sectores y los cargos son independientes entre sí (no están directamente relacionados).

   Clave Primaria: (IdEmpleado, Sector, Cargo)

   Notemos que existe una dependencia multivaluada no trivial. 

   IdEmpleado ->-> Sector
   IdEmpleado ->-> Cargo. 

   Esto significa que los sectores y los cargos son independientes pero se combinan en una sola tabla creando redundancia artificial. 
   Para cada sector de un empleado se repiten todos sus cargos y viceversa generando una explosión combinatoria de registros.  

   Para solucionar este problema se divide la tabla en dos.

   Tabla: tbl_empleado_sector 
   | IdEmpleado |   Sector   |
   |------------|------------|
   |     1      |   Ventas   |
   |     1      |  Marketing |
   |     2      |     TI     |

   Tabla: tbl_empleado_cargo 
   | IdEmpleado |   Cargo    |
   |------------|------------|
   |     1      |  Gerente   |
   |     1      |  Analista  |
   |     2      | Consultor  |
   |     2      |  Analista  |
   ```
Al separar las dependencias multivaluadas independientes se evita la explosión combinatoria de registros (matemáticamente pasamos de tener N*M registros en la primera tabla a N+M (cada una) al dividirlas).  
Ahora las actualizaciones son más simples. Agregar un nuevo sector a un empleado requiere solo un registro en tbl_empleado_sector sin afectar sus cargos.

> [!TIP]   
> La 4NF es particularmente útil en escenarios con atributos multivaluados independientes.  
> Su aplicación reduce drásticamente el espacio de almacenamiento y mejora el rendimiento en operaciones de lectura/escritura.    
> Debe aplicarse sólo cuando existan dependencias multivaluadas genuinas no para atributos multivaluados relacionados entre sí.  

#### **Quinta Forma Normal (5NF)**
La Quinta Forma Normal es el nivel más ALTO de normalización y aborda las dependencias de unión (en inglés: join dependencies) que no están implícitas en las claves candidatas de la tabla.   
Una tabla está en 5NF si:
- **Está en Cuarta Forma Normal (4NF)**.
- **No tiene dependencias de unión no triviales**, lo que significa que toda dependencia de unión está implícita en las claves candidatas.

> [!NOTE]  
> Es principalmente teórica y se aplica en casos muy específicos donde existen dependencias de unión complejas.  
> Es importante para aquellos sistemas donde la integridad de datos dependa de múltiples relaciones interdependientes. 
> En general no se alcanza la 5NF ya que las anteriores forma normales son suficientes para los casos de usos necesarios del modelo.

   ```
   Asumamos para este ejemplo que tenemos la tabla:
   Donde la idea del modelo es que: 
   Un empleado puede trabajar en múltiples proyectos.
   Un empleado puede tener múltiples habilidades.
   Cada proyecto requiere múltiples habilidades específicas.
   Un empleado solo puede asignarse a un proyecto si posee las habilidades requeridas por ese proyecto.

   Dada la tabla: 

   | IdEmpleado | IdProyecto | IdHabilidad |
   |------------|------------|-------------|
   |     1      |     1      |      1      |
   |     1      |     1      |      2      |
   |     1      |     2      |      1      |
   |     2      |     1      |      3      |
   |     2      |     3      |      3      |

   Clave Primaria: (IdEmpleado, IdProyecto, IdHabilidad)

   Notamos que existe una dependencia de unión no trivial ya que la tabla puede ser descompuesta en tres proyecciones:

   Empleados-Proyectos: (IdEmpleado, IdProyecto)
   Empleados-Habilidades: (IdEmpleado, IdHabilidad)
   Proyectos-Habilidades: (IdProyecto, IdHabilidad)

   La union natural de estas tres proyecciones debe recrear exactamente la tabla original sin tuplas adicionales.  
   Esto indica que la tabla original contiene información redundante sobre qué habilidades son requeridas por qué proyectos y qué habilidades poseen qué empleados.

   Para llevarla a 5NF debemos descomponer en tres tablas específicas

   Tabla: tbl_empleado_proyecto 

   | IdEmpleado | IdProyecto |
   |------------|------------|
   |     1      |      1     |
   |     1      |      2     |
   |     2      |      1     |
   |     2      |      3     |

   Tabla: tbl_empleado_habilidad 

   | IdEmpleado | IdHabilidad |
   |------------|-------------|
   |     1      |      1      |
   |     1      |      2      |
   |     2      |      3      |

   Tabla: tbl_proyecto_habilidad 

   | IdProyecto | IdHabilidad |
   |------------|-------------|
   |    1       |      1      |
   |    1       |      2      |
   |    1       |      3      |
   |    2       |      1      |
   |    3       |      3      |
   ```

La 5NF asegura que los hechos sobre múltiples dominios se almacenen de manera independiente eliminando la redundancia implícita en las dependencias de union.
Se garantiza la consistencia ya que las asignaciones son consistentes con las reglas del negocio y se permiten consultas más específicas sobre relaciones individuales.

#### **Utilidad de Normalización y uso de FK**
Imaginemos que todavía no se normalizó una tabla que contiene miles de millones de registros.  
La misma contiene el atributo "Color" y nos damos cuenta que para 10 millones de registro almacenamos de forma erronea el valor "aSul" cuando el correcto es "Azul".    
Para resolver esto se debe utilizar una sentencia de actualización (clausura UPDATE junto a un filtro que busque "aSul") en toda la tabla generando un gasto de recursos importante sumado que al momento de actualizar debe bloquearse momentáneamente la tabla para corregir todos los valores.   
Si se hubiera normalizado se tendría una tabla llamada tbl_color donde solo hubiera bastado con buscar el registro y actualizar "aSul por "Azul" y este cambio no hubiera afectado el rendimiento en la tabla tbl_producto ya que la misma almacena la FK "IdColor" y solo hubo que actualizar "un lugar" en vez de "millones".   

También existe otro detalle:    
Almacenar un tipo de dato INT ocupa 4 bytes de forma constante (BIGINT, su versión mayór, ocupa 8 bytes siempre) pero un tipo VARCHAR ocupa: 1 byte más N (donde N es la longitud total de la cadena almacenada), esto hace que si tuviéramos una entidad que almacena millones de registros repetidos de una cadena de longitud 250 tendríamos ~251 bytes por cada registro (de esa columna) y ahora imaginemos que el Id correspondiente a este valor seria 47 tendríamos 4 bytes por cada registro de esa entidad.   
Si volcamos este ejemplo para 10 millones de registros en la tabla usando la versión en cadena ocuparía 2,510,000,000 bytes que es equivalente a 2.51 GB contra su versión entera que es 40,000,000 bytes equivalentes a 0.04GB.

> [!NOTE]   
> (1)   
> Un detalle a mencionar es el cálculo en byte de una cadena depende del tipo de encoding.  
> ASCII ocupa siempre un byte para cada tipo de carácter, por otro lado, UTF-8 ocupa de 1 a 4 bytes (aunque en general/promedio es 1 a menos que se utilicen "emojis" o ciertos caracteres especiales/modernos).  
> Existen varios tipos con distinta forma (en memoria) de representar cada carácter.
>
> (2)   
> Si bien no quiero "complicar" o "alargar" la explicación de por que es mejor almacenar una FK entera además de ahorrar espacio es que se mejora la velocidad de inserción (sobre todo si la columna cuenta con autoincremento haciendo que se almacene secuencialmente), se mejora la velocidad de consulta JOIN ya que comparar enteros a nivel de CPU es mucho más sencillo que comparar cadenas (donde se compara longitudes y además cada carácter para determinar la equidad) y por último entra conceptos importante como la paginación de datos y el Buffer Pool que resumiendolo de manera sencilla al usar fks enteras permite almacenar más información en la ram para acceder a la misma de una forma rápida en vez de tener que buscarla en el disco.

### **Modelo Dimensional**  
Es un enfoque diseñado específicamente para facilitar el análisis de datos y la generación de informes con la contra de que puede haber redundancia de datos y menos flexibilidad para cambios en los requisitos de datos.  
Este modelo es utilizado para modelar los datos en la arquitectura multidimensional propuesta por Ralph Kimball y en los Data Marts (digamos por ahora que simplemente es una base de datos de análisis orientado a temas específicos de una empresa).  

Los datos se almacenan en esquemas denominados:
   - **En Estrella (Star Schema)**
   - **Copo de nieve (Snowflake Schema)**  
   - **Constelación (Constellation Schemes)**
   
> [!NOTE]  
> En líneas posteriores se explican los mismos.

#### **Estructura Dimensional**
El modelo dimensional utiliza estructuras denominadas tablas de hechos y tabla de dimensiones.

#### **Tablas de Hechos**  
Contiene las métricas, medidas y datos cuantitativos que se desean analizar.  
Estas métricas son normalmente numéricas y pueden incluir cosas como ventas, ingresos, cantidades, o cualquier otra medida que se quiera evaluar.  

Una tabla de Hecho contendrá:
1. **Datos Cuantitativos**: Datos numéricos y calculables como: las ventas totales, costos, márgenes de ganancia, etc
2. **Granularidad**: Es el nivel de detalle de los datos almacenados.  
   Por ejemplo, una tabla de hechos puede registrar datos a nivel diario, mensual o por transacción.   
   Cuanto menor es la granularidad más detallado es el dato.

   La decisión del grano es importante ya que un grano detallado (como el de transacción, que sería grano fino) puede generar grandes volúmenes de datos y afectar el rendimiento de las consultas con el beneficio de que da más información.   
   Por otro lado, un grano más grueso permite tener datos agregados pero se perderá información.
   Debe equilibrarse el nivel de detalle con las necesidades de rendimiento, almacenamiento, necesidades de la empresa y compresión de los usuarios finales. 

3. **Claves Foráneas (FK)**:  
   Hacen referencia a las tablas de dimensiones.  
   Estas claves permiten unir la tabla de hechos con las dimensiones correspondientes para proporcionar contexto adicional a las medidas.

4. **Medidas Agregadas**: Serían  sumas, promedios, máximos, mínimos, etc para facilitar el análisis a diferentes niveles como por producto, región, o período de tiempo. Es opcional.

Por ejemplo, si se tiene una tabla de hechos de Venta (nombre: fact_venta) la misma podría 
- Modelarse los atributos: 
   - SKProducto, SKCliente, SKFecha, Monto, Cantidad # NOTA: Se utilizan claves subrogadas en este modelado.
   
- Y no deberia Modelarse como:
   - IdVenta, Nombre_Cliente, Fecha, Nombre_Producto, Tipo_Producto, etc ya que no se estaría teniendo datos cuantitativos sino datos descriptivos.  

Además de no contener atributos descriptivos las tablas de hechos no contiene/utilizan claves primarias.  
Los registros son típicamente una combinación de varias claves foráneas y medidas sin un solo campo o conjunto de campos que actúe como un identificador único.  
En lugar de una clave primaria única los registros se identifican de manera única a través de la combinación de claves foráneas y medidas.  
Esto permite un mejor rendimiento de las consultas y al almacenamiento eficiente de datos a gran escala.  
> [!NOTE]  
> En algunos libros se mencionan ciertos casos donde se puede definir una PK compuesta por todas las FK (aunque esto depende del gestor de la base de datos y necesidades del proyecto) pero no es la normalidad.

#### Tipos de tablas de hechos   
1. **Transaccionales**  
   Almacenan datos a nivel de transacción individual.  
   Cada fila en la tabla representa una transacción única que ha ocurrido en el sistema.  
   Estas tablas permiten un análisis detallado y granular de las transacciones pero son menos eficientes para grandes volúmenes de datos en comparación con los otros tipos de tablas de hechos.
   Se utilizan cuando se necesita realizar análisis detallados que involucren la revisión de cada transacción individual como: auditorías, análisis de comportamiento de clientes o seguimiento de ventas específicas.    
2. **de Capturas Periódicas**:   
   Registran el estado de los datos en intervalos regulares de tiempo.   
   En lugar de registrar cada transacción capturan un resumen de los datos en momentos específicos que pueden ser diariamente, semanalmente o mensualmente, etc.    
   Se utilizan cuando se necesita realizar análisis que se beneficien de ver datos agregados a intervalos regulares como análisis de tendencias y reportes periódicos.  También cuando la granularidad a nivel de transacción no es necesaria y se busca simplificar el análisis.  
   Optar por este tipo de tabla simplifica el almacenamiento y mejora el rendimiento en consultas que necesitan datos agregados periódicamente a diferencia de las tablas de transacciones que pueden ser excesivas en términos de volumen de datos.   
3. **de Capturas Acumuladas**:  
   Mantienen un registro acumulado de los datos hasta cierto momento.   
   A diferencia de las tablas de capturas periódicas que capturan datos en intervalos específicos las tablas acumuladas registran el total acumulado hasta un punto en el tiempo.  
   Se utilizan cuando se necesita analizar el rendimiento total hasta un momento dado como el total acumulado de ventas hasta la fecha o el inventario total disponible.  
   Es ideal para informes que requieren datos acumulativos ya que facilita la visión general de tendencias y el rendimiento acumulado.   

> [!NOTE]  
> Por convicción se utiliza el prefijo fact_{nombre_tabla} para referirse a las tablas de hechos.

#### **Tablas de Dimensiones**  
Proporciona contexto y detalles descriptivos sobre las entidades relacionadas con las métricas de la tabla de hechos.  
Estas tablas ayudan a interpretar y segmentar las medidas almacenadas en la tabla de hechos.  

Una tabla de Dimensiones contendrá:   
1. **Clave Primaria**:  
   Cada tabla de dimensiones tiene una Primary Key que se utiliza como referencia en la tabla de hechos.  
   Esta PK se convierte en una clave foránea en la tabla de hechos.  
   Nuevamente, es importante entender que se utiliza la clave subrogada (SK) como clave primaria y no las claves naturales o del negocio.
2. **Datos Descriptivos**:  
   Información descriptiva que agrega contexto a las medidas.  
   Por ejemplo, una tabla de dimensiones de productos puede incluir atributos como nombre del producto, categoría, marca, etc
3. **Jerarquías** (Opcional):  
   A menudo se incluyen jerarquías que permiten hacer agregaciones en diferentes niveles.  

> [!TIP]  
> A diferencia del modelo normalizado los atributos de las dimensiones tienden a estar desnormalizados.    
> De esta forma se evita hacer JOINs que aumenten la complejidad de la consulta.   
> Recuerden que el objetivo de este modelo es facilitar el análisis.     

#### **Tipos de tablas de dimensiones**  
1. **Conformadas**:   
Son dimensiones que se utilizan de manera consistente a través de múltiples tablas de hechos.   
Tienen una estructura uniforme que permite su uso en diferentes contextos.   
Gracias a esto facilitan el análisis integrado y comparativo entre diferentes áreas del negocio y aseguran que los datos sean consistentes y comparables a través de distintos hechos.    
2. **Desconformadas**:    
Son dimensiones que no se utilizan de manera consistente a través de diferentes tablas de hechos.    
Cada dimensión puede tener una estructura o definición diferente según el contexto.    
Sirven a las necesidades específicas de cada tabla de hechos y estan menos estandarizadas y consistentes en comparación con las dimensiones conformadas.   
3. **Junk**:   
Son dimensiones que combinan múltiples atributos menores o "basura" que no justifican una dimensión por separado.   
Agrupan atributos que no tienen suficiente importancia para ser una dimensión propia.  
De esta forma reducen la cantidad de dimensiones pequeñas en el modelo por ejemplo pueden incluir flags, indicadores o categorías menores.    
4. **Degeneradas**:   
Son dimensiones que no tienen una tabla propia sino que están incluidas directamente en la tabla de hechos como un campo.  
Normalmente son claves que no requieren descripciones adicionales.   
No tienen una tabla de dimensiones asociada ya que su información es simple y directa y permiten facilitar el diseño al evitar la creación de tablas adicionales.  

> [!NOTE]   
> Por convicción se utiliza el prefijo dim_{nombre_tabla} para referirse a las tablas de dimensiones.

#### **Tipos de Esquemas**
Ahora que explique los tipos de tablas me parece correcto explicar los esquemas mencionados:  
- **En Estrella (Star Schema)**:  
Se contiene una estructura de una tabla de Hechos en el medio y alrededor (como una estrella) las tablas de dimensiones.  
- **Copo de nieve (Snowflake Schema)**:  
Es una variante más normalizada del esquema estrella.  
En este esquema las tablas de dimensiones se dividen en sub-tablas más detalladas creando una estructura más parecida a un copo de nieve.   
Al normalizarse las tablas (generando jerarquías) se debe implementar JOINs que pueden hacer más lentas las consultas.   
- **Constelación (Galaxy Schema)**:  
Combina múltiples esquemas estrella en un solo modelo.   
Este enfoque es útil cuando se tienen múltiples temas de análisis que se superponen o comparten dimensiones comunes (conformadas).    

<!-- <p align="center"> <img src="./imagenes/ejemplo_esquema_dimensional.png"> </p> -->
<p align="center"> <img src="https://i.ibb.co/mVGXtrYC/ejemplo-esquema-dimensional.jpg"> </p>

[Link Imagen](https://i.ibb.co/mVGXtrYC/ejemplo-esquema-dimensional.jpg)

#### **Orden De Creación Del Modelo Dimensional**
Kimball define los siguientes pasos para crear un modelo dimensional:  

1. **Identificar el proceso de negocio**
2. **Declarar el grano**
3. **Identificar las dimensiones**
4. **Identificar los hechos**

#### **Estrategia de gestión de cambios: Slowly Changing Dimensions**   
El Slowly Changing Dimensions (SCD) es un conjunto de estrategias para gestionar cambios en los atributos de una dimensión a lo largo del tiempo.  
La misma provee distintas técnicas para decidir cómo registrar cambios en los datos de las dimensiones cuando estos evolucionan (por ejemplo cuando se realiza un cambio de nombre de una sucursal o proveedor).  
El objetivo de estas técnicas es preservar la integridad histórica de los datos.  

Existen siete diferentes tipos de SCD cada uno con una estrategia para manejar la evolución de los datos:
- **Tipo 1**: Sobrescribe los datos antiguos con los nuevos valores. No existe un historial. 
   ```
   Por ejemplo asumamos la tabla cliente utilizada en el ejemplo de 1NF: 

   | ClienteSK | Nombre_Y_Apellido | 
   |-----------|-------------------|
   |     1     |  Matias Alvarez   |

   Ahora el id cambia su nombre por: "Matias A".

   | ClienteSK | Nombre_Y_Apellido | 
   |-----------|-------------------|
   |     1     |     Matias A      |

   Simplemente se actualiza en el lugar.   
   La desventaja de esta estrategia es que no hay forma de saber que existía antes o cuando cambió el valor.
   ```
- **Tipo 2**:  
   Crea registros históricos para cada cambio manteniendo la historia completa.  
   La estrategia es crear un nuevo registro con nueva SK cuando cambia un atributo.  
   Para llevar a cabo esto deberemos tener también la clave natural de la entidad cambiante, columna de tiempo que explique el inicio y final de vigencia del registro y si se requiere un indicador booleano del registro actual (es decir, que indica que es la última versión).

   ```
   Para esta estrategia agregamos tres atributos: FechaCreacion, FechaModificacion y Vigente.

   | ClienteSK | ClienteNK | Nombre_Y_Apellido |  FechaCreacion   | FechaModificacion | Vigente |
   |-----------|-----------|-------------------|------------------|-------------------|---------|
   |     1     |     47    |  Matías Alvarez   | 2047-04-07 00:47 |  9999-12-31 00:00 |    1    |

   Ahora si modificamos el nombre se insertará un nuevo registro y se modificaran los datos de FechaModificacion y Vigente.

   | ClienteSK | ClienteNK | Nombre_Y_Apellido |  FechaCreacion   | FechaModificacion | Vigente |
   |-----------|-----------|-------------------|------------------|-------------------|---------|
   |     1     |     47    |  Matías Alvarez   | 2047-04-07 00:47 |  2047-04-07 00:48 |    0    |
   |     2     |     47    |     Matías A      | 2047-04-07 00:48 |  9999-12-31 00:00 |    1    |

   De esta forma podremos saber en cualquier momento todos los cambios que existan para cualquier atributo.   
   El lado desventajoso es que si tenemos miles de cambios para miles de registros estas tablas se vuelven gigantescas.   
   ```

- **Tipo 3**:  
   Mantiene una cantidad limitada de historial generalmente sólo el valor actual y el anterior.   
   Nuevamente es necesaria una columna de fecha de cuando se realizó el cambio.  
   ```
   Ahora el esquema contendrá las columnas: Nombre_Actual, Nombre_Anterior y FechaModificacion .
   | ClienteSK | ClienteNK |   Nombre_Actual   | Nombre_Anterior |  FechaModificacion  |
   |-----------|-----------|-------------------|-----------------|---------------------|
   |     1     |     47    |  Matías Alvarez   |       NULL      |   2047-07-04 00:47  |

   Si el nombre cambia a "Matías A" se actualiza la fila:

   | ClienteSK | ClienteNK |  Nombre_Actual  | Nombre_Anterior |  FechaModificacion  |
   |-----------|-----------|-----------------|-----------------|---------------------|
   |     1     |     47    |    Matías A     |  Matías Alvarez |   2047-07-04 00:48  |

   Notar que no se inserta un nuevo registro.    
   Si bien esto ahorra espacio a N cambios notaremos el siguiente problema:
   Vuelvo a actualizar el valor Nombre_Actual:

   | ClienteSK | ClienteNK |  Nombre_Actual  | Nombre_Anterior |  FechaModificacion  |
   |-----------|-----------|-----------------|-----------------|---------------------|
   |     1     |     47    | Alvarez Matías  |     Matías A    |   2047-07-04 00:49  |

   ¿Qué valor estaba antes de Matías A?   
   A diferencia del SCD tipo 2 no puedo construir la historia de todos los cambios.  
   ```

- **Tipo 4**:  
   Mantiene la versión histórica de los datos en una tabla separada.  
   La tabla de dimensiones principal tiene solo la versión actual (SCD tipo 1).   
   La tabla de historial tendrá como columnas aquellos campos que pueden ser cambiantes y columnas de fechas que establece el inicio y final del valor cambiante.

   ```
   Ahora tendremos dos tablas:
   1. Tabla de dimensión con una estrategia SCD de tipo 1.

   | ClienteSK | ClienteNK |  Nombre_Actual  | 
   |-----------|-----------|-----------------|
   |     1     |    47     |    Matías A     |

   Ahora actualizamos el nombre a "Alvarez Matías"

   2. Tabla Historial con una estrategia SCD de tipo 2.
   | HistorialSK | ClienteNK |   Nombre_Actual   |  FechaCreacion   | FechaModificacion | Vigente |
   |-------------|-----------|-------------------|------------------|-------------------|---------|
   |       1     |     47    |  Matías Alvarez   | 2047-04-07 00:47 |  2047-04-07 00:48 |    0    |
   |       2     |     47    |     Matías A      | 2047-04-07 00:48 |  2047-04-07 00:49 |    0    |
   |       3     |     47    |  Alvarez Matías   | 2047-04-07 00:49 |  9999-12-31 00:00 |    1    |
   ```

- **Tipo 5**:  
   Estrategia diseñada para manejar atributos que cambian con alta frecuencia.  
   La idea es tener una tabla que es denominada "mini dimensión" y la de la dimensión principal que utilizará una estrategia SCD de tipo 1 o 2.  
   La tabla de mini dimensión almacena solo los atributos que cambian frecuentemente usando rangos de fechas o versiones para manejar el historial.  
   Un detalle importante es que esta nueva tabla maneja su propia clave subrogada por ende deberá tenerse en la tabla de hechos un campo que haga referencia a la SK de la dimensión y la SK de la mini dimensión.  
   La ventaja de este enfoque es que se optimiza el rendimiento al evitar inflar la dimensión principal con registros históricos permitiendo rastrear cambios frecuentes sin afectar los datos maestros. Por último reduce la redundancia al no repetir datos estables.  
   La desventaja es que requerirá realizar joins adicionales para obtener datos completos y cuando se realice actualizaciones de datos (a través de ETL y cargas incrementales) se deberá sincronizar ambas tablas.  

   ```
   Ahora tendremos las tablas:

   1. Dimensión Principal Cliente (se usa SCD Tipo 1)

   | ClienteSK | ClienteNK | Nombre_Actual  | Edad |
   |-----------|-----------|----------------|------|
   |     1     |    47     | Matías Alvarez |  27  |

   2. Mini Dimensión para atributos frecuentes 

   | CategoriaSK | IngresosBrutosARS | Categoria |
   |-------------|-------------------|-----------|
   |       1     |     8992597,87    |     A     |
   |       2     |     13175201,52   |     B     |
   |       3     |     18473166,15   |     D     |
   |       4     |     22934610,05   |     E     |
   |       ...   |      ...          |    ...    |      

   Tabla de Hechos de Ventas - (Notar que incluye FK a ambas dimensiones)

   | FechaSK | ClienteSK | CategoriaSK | MontoVentaUSD |
   |---------|-----------|-------------|---------------|
   |    47   |     1     |      2      |     $47       |

   Si el cliente cambia de categoria entonces la tabla de Hecho actualizará la FK de CategoriaSK.
   ```

- **Tipo 6**:  
   Usa una combinación de los métodos Tipo 1, Tipo 2 y Tipo 3 en una sola tabla de dimensiones.  
   Se podría decir que es un enfoque híbrido que permite el rastreo histórico completo (SCD tipo 2), acceder rápidamente al valor actual (SCD tipo 1) y realizar comparaciones con valores anteriores sin joins adicionales (gracias al usar un enfoque del SCD tipo 3).    
   Es necesario tener los campos que definan una clave subrogada como clave primaria, una clave natural como identificador del negocio, valor actual y anterior, fecha de inicio y fin de cada cambio y un campo como flag para facilitar la búsqueda de versión activa.   
   Se utiliza cuando se necesita visiones histórica y actual de forma concurrente y con alto rendimiento en la consulta.
   ```
   Imaginemos que inicialmente tenemos:
   | ClienteSK | ClienteNK | NombreHistorico |   NombreActual  |   FechaCreacion   | FechaModificacion | Vigente |
   |-----------|-----------|-----------------|-----------------|-------------------|-------------------|---------|
   |     1     |     47    |  Matías Alvarez |  Matías Alvarez |  2047-04-07 00:47 |  9999-12-31 00:00 |    1    |

   Ahora actualizamos el Nombre "Matías Alvarez" por "Matías A":

   | ClienteSK | ClienteNK | NombreHistorico |  NombreActual |   FechaCreacion   | FechaModificacion | Vigente |
   |-----------|-----------|-----------------|---------------|-------------------|-------------------|---------|
   |     1     |     47    |  Matías Alvarez |  Matías A     |  2047-04-07 00:47 |  2047-04-07 00:48 |    0    |
   |     2     |     47    |  Matías A       |  Matías A     |  2047-04-07 00:48 |  9999-12-31 00:00 |    1    |

   y nuevamente volvemos a cambiar el nombre:

   | ClienteSK | ClienteNK | NombreHistorico |  NombreActual   |   FechaCreacion   | FechaModificacion | Vigente |
   |-----------|-----------|-----------------|-----------------|-------------------|-------------------|---------|
   |     1     |     47    |  Matías Alvarez |  Alvarez Matias |  2047-04-07 00:47 |  2047-04-07 00:48 |    0    |
   |     2     |     47    |  Matías A       |  Alvarez Matias |  2047-04-07 00:48 |  2047-04-07 00:49 |    0    |
   |     3     |     47    |  Alvarez Matias |  Alvarez Matias |  2047-04-07 00:49 |  9999-12-31 00:00 |    1    |

   Podemos notar que podemos conseguir todos los valores cambiados a través de "NombreHistorico" y que "NombreActual" refleja la última versión.
   Si queremos obtener el último registro simplemente filtramos por Vigente = 1. 
   La contra es que debemos actualizar siempre NombreActual después de cada actualización y siempre tendremos redundancia en el atributo.  
   ```

- **Tipo 7**:  
   Combina características de SCD Tipo 6 donde se tendrá la dimensión con un SCD Tipo 1 (sobrescritura) y un Tipo 2 (historial completo) pero en vez que este en una misma tabla ahora lo que se quiere es mantener una tabla de dimensión "actual" (usando SCD tipo 1) y otra de "historial completo" (de tipo 2) que estén vinculadas entre sí.  
   De esta forma se puede realizar consultas rápidas sobre el estado actual y tener un historial detallado sin afectar el rendimiento de las consultas diarias.  
   Nuevamente la tabla de hecho deberá tener las SK de ambas tablas (la de la dimensión actual para consultas actuales y la otra para análisis históricos).  
   ```
   Tabla de la dimensión Actual con estrategia SCD tipo 1 (tiene la última versión)
   | ClienteSK | ClienteNK |   Nombre_Actual   |
   |-----------|-----------|-------------------|
   |     1     |    47     |   Alvarez Matías  |

   Tabla de Dimensión Histórica (SCD Tipo 2) (donde realizamos el análisis histórico)
   | HistorialSK | ClienteNK |      Nombre     |   FechaCreacion   | FechaModificacion | Vigente |
   |-------------|-----------|-----------------|-------------------|-------------------|---------|
   |      1      |    47     | Matías Alvarez  |  2047-04-07 00:47 |  2047-04-07 00:48 |    0    |
   |      2      |    47     | Matías A        |  2047-04-07 00:48 |  2047-04-07 00:49 |    0    |
   |      3      |    47     | Alvarez Matías  |  2047-04-07 00:49 |  9999-12-31 00:00 |    1    |

   Notar que usando la clave natural para identificar correctamente al cliente.

   Tabla de Hechos (notar que contiene ambas claves foráneas)
   | FechaSK | ClienteSK | HistorialSK | MontoVenta |
   |---------|-----------|-------------|------------|
   |    1    |     1     |      1      |    $100    |
   |    2    |     1     |      2      |    $150    |
   |    3    |     1     |      3      |    $150    |


   Para consultas actuales: simplemente hago JOIN con la dimensión actual usando ClienteSK.
   Para análisis histórico hago JOIN con la dimensión histórica usando HistorialSK.
   ```

En general de todas las estrategias habladas la que más se utiliza es la del tipo 2 pero nuevamente depende del caso de uso que se tenga.

> [!NOTE]   
> (1)  
> Cuando se habla de columnas de fecha para determinar que una fecha es la última versión se utilizan valores como '9999-12-31'.  
> También se puede utilizar un valor como NULL pero no es recomendable dado que se tiene que tener cuidado al realizar las consultas.  
> Si se tiene un sistema heredado donde no se puede utilizar el valor de fecha mencionado se puede utilizar el valor '31/12/2999' o el valor máximo permitido por el tipo de dato de la columna.      
> (2)  
> También existe el "tipo 0" donde no se registran los cambios ya que se se mantienen los valores originales para siempre.  

Este modelo es utilizado para modelar los datos en la arquitectura multidimensional propuesta por Ralph Kimball.

### **Modelo Data Vault**  
El Data Vault es una metodología de modelado de datos diseñada para entornos de Data Warehouse modernos especialmente útil en escenarios de integración de datos complejos, gobernanza y escalabilidad.  
Combina lo mejor de los modelos normalizados (generalmente tercera forma normal) y dimensional pero con un enfoque único en rastreabilidad, flexibilidad y adaptabilidad.  
Es altamente recomendable en entornos donde los datos provienen de múltiples fuentes y donde la agilidad para adaptarse a cambios es crucial.  
Debe tenerse en cuenta que la implementación de este modelo puede ser compleja y costosa sumado a la posible curva de aprendiza del equipo encargado de la misma, se debe realizar una inversión en las herramientas necesarias como también en capacitar al personal.    
Actualmente contiene dos versiones.  

Este modelo es utilizado para modelar los datos en la arquitectura (del mismo nombre) Data Vault propuesto por Dan Linstedt.  

### **Estructura**
La estructura del mismo está basado en el uso de Hub, Link y Satellites.

#### **Hubs** (Centros)  
Son las tablas que representan las entidades clave de negocio.   
Se almacenan las llaves únicas de las entidades como "Cliente", "Producto" o "Empleado", junto con información de auditoría y metadatos de carga.  
Un Hub contiene:  
   - **Clave primaria**: La clave natural o clave del negocio que identifica de manera única a una entidad.  
      - En versiones mas modernas (denominado Data Vault 2.0) se utiliza una llave hash como clave primaria generada a partir de la clave natural para mejorar la distribución de datos y evitar colisiones en sistemas distribuidos.  
   - **Fecha de carga**: Marca cuándo se insertó o actualizó el dato en el Hub.  
   - **Fuente de datos**: Identifica el origen del dato (sistema o aplicación).  

Tipos de Modelados de Hubs a lo largo del tiempo:
- **Básico**:  
   La versión más básica, contiene una PK (de clave natural o clave de negocio) y las columnas de metadata.  
   Con el pasar de los años se detectó que usar esta PK puede generar problemas de rendimiento en joins especialmente si es una clave compuesta larga.   
   Actualmente este tipo quedó como una forma conceptual y ha sido cambiado por el Hub con Clave secuencial/Hash Key.
- **Con Clave Subrogada**:  
   Fue la evolución de la versión anterior. En vez de utilizar como clave primaria la clave natural o del negocio agrega una clave subrogada con el objetivo de mejorar el rendimiento de los joins al usar una clave numérica (simple y corta) sumado que separa la clave de negocio de la clave técnica.  
   Con el pasar del tiempo se detectó que realizarlo de esta forma es un error.  
   La generación de claves secuenciales crea un cuello de botella en entornos de carga masiva en paralelo (por ejemplo en patrones ELT) ya que se debe consultar una secuencia central para obtener el siguiente valor, serializando el proceso al estar impidiendo que múltiples procesos inserten en la misma tabla de forma paralela y eficiente.
- **De Negocio**:   
   La última actualización a esta estructura.   
   En la versión 2.0 se crean dos tipos de capas de procesamiento de datos el "Raw Vault" (la capa base) que almacena datos tal cual vienen de las fuentes (crudos) y el "Business Vault" que aplica reglas de negocio integradas.    
   De esta forma se proporciona una vista de los datos ya limpias, integrada y lista para el consumo, manteniendo los datos crudos y auditables en el Raw Vault.

> [!NOTE]   
> Para completar un poco el por qué de la evolución de la clave natural a la clave hash quería agregar que cualquier proceso ELT al leer un registro de forma independiente y en paralelo puede calcular el hash de la clave de negocio o natural (según sea modelado) sin generar un cuello de botella.  
> Esto se debe a que el hash es determinístico (aplicar la función siempre devuelve el mismo valor) y puede comprobar de forma masiva y paralela si ese hash ya existe en la tabla.  
> De esta forma se aumenta el rendimiento en entornos Big Data y cloud.

#### **Links**  
Son las tablas que modelan las relaciones entre diferentes Hubs.  
Cada Link representa una relación de negocio entre dos o más entidades, por ejemplo, una tabla de Link podría representar las relaciones entre "Clientes" y "Ventas".  
Un Link contiene:  
   - **Llaves foráneas**: Las claves naturales o hash de los Hubs relacionados.
   - **Fecha de carga**: Cuándo se insertó la relación.
   - **Fuente de datos**: Origen de la relación en los sistemas fuente.

Tipos de Modelados de Links:
- **Básico**:  
   Representa una relación entre dos o más Hubs.  
   Su clave primaria es la combinación de las claves primarias (o Hash Keys) de los Hubs que conecta.   
   Es extremadamente flexible.   
   Captura relaciones complejas de forma simple pero por sí solo no almacena el contexto de la relación, esta debe ser almacenada en un satellite (la próxima estructura a explicar que describe lo sucedido). 
- **Transaccional**:  
   Una versión obsoleta y errónea.  
   Básicamente se usaba para modelar transacciones sin clave de negocio (no había hub) y esto generaba que no se pudiera trazar los casos donde por ejemplo había varias compras de un cliente. Se registraba lo que compraba en cada transacción pero no se podía seguir quien fue el que lo realizó ya que no existía una clave para saberlo.  
- **De Referencia**:  
   Otra versión obsoleta de los links.   
   La idea era modelar tablas de referencia pequeñas y estáticas que tenían que ser unidas a un Satélite.  
   Se recomienda que para estos casos se realice en una capa aparte donde se crea una tabla con enfoque dimensional no histórico (es decir, SCD de tipo 1) de esta forma se simplifica el modelo y las consultas.  
   A capa me refiero a la capa de negocio (que propone la versión 2.0 de data vault) o de data marts.   
- **Link-on-Link**:  
   Modela relaciones pero entre links.   
   Fue una práctica realizada en ciertos entornos pero es un error de modelado.   
   Si se necesita modelar una relación entre relaciones el modelo debe ser replanteado, normalmente identificando un Hub que falta en el diseño o desnormalizando la relación de otra manera.
- **Con Hash Key**:  
   La última evolución de modelado para links.    
   Utiliza una clave hash como clave primaria.    
   Este hash se genera a partir de la concatenación de las hash keys de los Hubs padres. Se utiliza en la versión 2.0.

> [!NOTE]   
> Cuando me refiero a estrategía obsoleta me refiero que era un estilo de modelado usado en data vault 1.0.   

#### **Satellites**  
Son tablas que contienen los atributos descriptivos de las entidades representadas en los Hubs o de las relaciones en los Links.  
Los Satellites almacenan los detalles adicionales como nombres, descripciones, direcciones, etc.

> [!NOTE]   
> Voy a utilizar su nombre en inglés y no en español.   

Un satellite contiene:  
   - **Llave foránea**: La clave del Hub o Link al que está asociado.  
   - **Atributos descriptivos**: Los valores que describen la entidad o relación.  
   - **Fecha de carga**: Cuándo se insertó o cambió el dato.  
   - **Indicador de fin de registro** (si aplica): Para gestionar cuándo un registro deja de ser válido (aunque ya no tan utilizado cuando se modela con la versión más moderna).  

Tipos de Modelados de Satellites:
- **Básico**: Almacena los atributos descriptivos de un Hub o Link. 
- **De Efectividad**:  
   Un tipo especializado de satellite que solo se adjunta a un Link.   
   Su propósito es registrar la validez temporal de una relación.    
   Es la forma de modelar una dimensión de tipo 2 sobre una relación.    
   Añade complejidad al modelo y a las consultas pero permite modelar la historicidad de las relaciones. 
- **De Registro de Carga**:  
   Satélite especial que almacena metadatos técnicos sobre el proceso de carga de su padre (Hub o Link) en lugar de datos de negocio.   
   Es para auditoría, control de calidad y monitorización del ETL/ELT.
- **Enlazado a otro Satélite**:  
   Es un Anti patrón.    
   Algunos modelos lo usaban para detallar datos de otros satélites.    
   Si un atributo depende de otro atributo deben estar en el mismo satellite o se debe reevaluar el diseño.
- **De Negocio**:  
   Al igual que el Hub de Negocio, existe en la capa Business Vault.   
   Contiene atributos que han sido derivados, calculados, limpiados o integrados aplicando reglas de negocio.
- **Para Unstructured Data**:  
   Extensión de DV 2.0 para la era del Big Data.    
   Es un satellite diseñado para almacenar y gestionar el historial de datos semi-estructurados (JSON, XML) o no estructurados.   
<!-- <p align="center"> <img src="./imagenes/ejemplo_modelo_data_vault.png" width="550" height="350"> </p>  -->
<p align="center"> <img src="https://i.ibb.co/j9F3zjjM/ejemplo-modelo-data-vault.png" width="550" height="350"> </p> 

[Link Imagen](https://i.ibb.co/j9F3zjjM/ejemplo-modelo-data-vault.png)

> [!NOTE]  
> Esta estructura puede encontrarse en ciertos lugares como "hub and spoke".   
> No es técnicamente correcta ya que si bien existe un centro (hub) que centraliza y coordina diversos radios (spokes) el término spoke puede referirse a capas de negocios derivadas como data marts o a los satellites.   
> Se recomienda siempre mencionar las estructuras por sus nombres para evitar ambigüedades (hub, links y satellites). 


### **Data Vault 2.0**
Con el paso del tiempo (2013) Dan Linstedt y Michael Olschimke actualizaron el modelo de Data Vault bajo el nombre Data Vault 2.0 donde ahora ya no era solo un modelo de datos si no una metodología completa bajo una arquitectura en capas.    
Esta nueva versión nace como respuesta directa a las limitaciones que presentaba su predecesora en un panorama de datos en rápida transformación caracterizado por el auge del big data, la computación en la nube y los requisitos de procesamiento en tiempo real.  
Se introducen capas y estructuras auxiliares que no existían en su primera versión permitiendo de esta forma adaptarse a los cambios en los tipos de datos, manejar de forma eficiente los grandes volúmenes de datos, ofrecer capacidades de procesamiento en tiempo real y por último permite la gobernanza de datos.

La evolución de Data Vault de 1.0 a 2.0 es la historia de la simplificación y la adaptación a las tecnologías modernas.   
Se abandonaron prácticas complejas y problemáticas (Links transaccionales, Links-on-Link, Satélites encadenados) en favor de un modelo más puro y escalable impulsado por el uso de Hash Keys y una clara separación entre datos crudos (Raw Vault) y datos de negocio integrados (Business Vault).

Para esta nueva versión se rige las siguientes "reglas":
- **Uso obligatorio de clave Hash**:  
Como se mencionó en la explicación de la estructura hub el utilizar como clave subrogada un hash (que puede ser MD5, SHA, etc) permite mejorar el rendimiento, la escalabilidad y la trazabilidad de los datos a la vez que permite la carga en paralelo al eliminar la necesidad de búsquedas de claves durante la carga.  
Por último facilita la integración con sistemas no relacionales como NoSQL.   

- **Arquitectura en Capas**:  
   Ahora se crean capas que cumplen con roles y funciones específicas:
   - **Raw Vault**: Almacena los datos de origen originales en estado crudo, preservando su integridad y trazabilidad.
   - **Business Vault**: Repositorio para reglas y transformaciones específicas del negocio, donde los datos se optimizan para requisitos comerciales preciso.
   - **Capas de presentación**: Ofrecen capacidades analíticas y de reporting para los usuarios finales.

- **Integración de metodologías integrales y buenas prácticas**: Se deberán incorporar metodologías integrales como:
   - **CMMI** (Capability Maturity Model Integration):  
   Marco para medir y mejorar la madurez de los procesos de gestión de datos de la organización.   
   Establece procesos estandarizados para la ingesta, transformación y entrega de datos a la vez que implementa métricas para evaluar el rendimiento de estos procesos.
   - **TQM** (Total Quality Management):  
   Garantiza la excelencia en los resultados.   
   Se implementa a través de principios específicos aplicados al ciclo de vida completo de los datos.
   - **Scrum y enfoques ágiles**:  
   Se promueve el desarrollo iterativo e incremental con sprints cortos que entreguen valor tangible al negocio de forma continua.
   - **SDLC** (Software Development Life Cycle):  
   Un ciclo de vida de desarrollo bien definido pero ágil que es específico para los proyectos de data warehousing.

- **Eliminación de la integridad referencial**:   
Los Links y los Satellites no utilizan las restricciones de integridad referencial.  
Esto es para obtener desacoplamiento, carga eficiente y tolerancia a la falta de datos.  
Ahora las tablas pueden ser modificadas de manera independiente a la vez que se facilita el manejo de datos históricos y cambiantes.  
Si se utilizase restricciones referenciales se introduciría una dependencia rígida entre las tablas, lo que complicaría este desacoplamiento.  
Al eliminar la necesidad de verificar las relaciones entre tablas mediante FK se reduce la sobrecarga en el proceso de carga de datos, lo cual es crucial para la eficiencia en sistemas de gran volumen.  
Por ejemplo: imaginemos que se recibe una transacción de venta antes de registrar el cliente. Las FK no permitirían este comportamiento porque exigirían que las relaciones existan en todo momento.    
Por lo tanto se pasa de imponer la integridad referencial a nivel físico a nivel lógico donde se asegura mediante procesos ETL y mecanismos de validación de datos en vez de que lo haga el gestor de la base de datos.   

### **Pilares Fundamentales**
Bajo estas "reglas" Dan Linstedt define los tres pilares fundamentales:
- **Modelado** (Modeling):  
   Se refiere al patrón de diseño específico basado en Hubs, Links y Satellites.
- **Metodología** (Methodology):  
   Se refiere a incorporar prácticas ágiles y de calidad para guiar todo el ciclo de vida del desarrollo.
- **Arquitectura** (Architecture):  
   Se refiere a la infraestructura tecnológica y cómo se disponen los componentes para soportar el modelo y la metodología.   
   El objetivo es proporcionar una base tecnológica escalable y de alto rendimiento que soporte las cargas de trabajo ELT (Extraer, Cargar, Transformar) modernas, en contraste con el enfoque ETL más tradicional.

> [!NOTE]  
> Algunas personas mencionan dos pilares extras:   
> - Implementación: que se referiría a las mejores prácticas específicas para poner en marcha el sistema: automatización de generación de código, herramientas, manejo de metadatos, etc (Aunque esto se considera parte de la Metodología y la Arquitectura)
> - Cultura/Gobernanza: Que se referiría al cambio organizacional necesario, la definición de roles, responsabilidades y procesos de gobierno de datos. 
> Al final es solo una interpretación práctica que desglosa componentes cruciales de los pilares principales para facilitar su comprensión y aplicación, pero no la definición original de Dan Linstedt sobre los pilares fundamentales.

### **Estructuras Agregadas**

#### **Tablas PIT** (Point-In-Time)
Son estructuras de performance denormalizadas que capturan el estado histórico de múltiples satellites asociados a un hub en puntos temporales específicos.      
Actúan como índices temporales que permiten reconstruir el estado completo de una entidad en cualquier momento histórico sin necesidad de complejas uniones temporales.

La ventaja es que generan un gran rendimiento ya que simplifica consultas complejas al evitar las uniones entre varios satellites esto lo hace ideal para cubos OLAP y herramientas BI.  
Por otro lado agrega complejidad adicional al ETL ya que debe darse mantenimiento durante carga de datos y si los satellites bases llegaran a cambiar deben reconstruirse.

No debe usarse en casos de 
- Datos en tiempo real.
- Entidades con pocos satellites o sin necesidades históricas.
- Ambientes con restricciones extremas de almacenamiento.

#### **Tablas Bridge**
Conectan múltiples hubs a través de links para crear estructuras de negocio complejas.
Son esencialmente vistas materializadas de relaciones complejas en el Data Vault.  

De esta forma se simplifica vistas de negocio para usuarios finales sumado a que reduce errores al intentar crear joins complejos.  
Es ideal para agregaciones y dashboard.

Como desventajas esta el alto costo de mantenimiento durante ETL, sus dependencia estricta de hubs/links base y su consumo significativo de almacenamiento.

> [!NOTE]   
> Puede volverse obsoleta si cambian las relaciones base.

No debe usarse para relaciones raramente consultadas, entidades con alta volatilidad estructural y cuando el overhead ETL supera los beneficios.

#### **Metadata Vault**  
Es un mini data vault completo dedicado a metadata. Es utilizada para gobierno, control y monitoreo.   
Permite tener una visibilidad completa del sistema de datos, del linaje de datos automático y auditable y monitoreo proactivo de calidad y performance.   
Agrega complejidad adicional de modelado, puede volverse grande requiriendo gestión propia y si no se diseña inicialmente bien habrá problemas de rendimiento.

#### **Orden de creación Data Vault 2.0**
El orden de construcción para estas nuevas estructuras es la siguiente:
- Empezar con el Data Vault base (Hubs, Links, Satellites).
- Agregar PITs según necesidades de reporting histórico.
- Implementar Bridges críticos del negocio.
- Construir el Metadata Vault paralelamente.

## **Tipos De Cargas**
Hay varios tipos de formas o estrategias para cargar datos a una base de datos.

### **Cargas Completas**
Las cargas completas (o full) son aquellas donde se carga completamente una o varias tablas independientemente de si ya existían los datos previamente.    
De esta forma se garantiza consistencia y una limpieza automática de datos (posiblemente) obsoletos.    
Los problemas de esta estrategia son fáciles de suponer: consumen más tiempo y recursos, no hay historial de cambios a menos que se maneje con alguna estrategia diseñada y muy posiblemente afecte al rendimiento de la base de datos (origen -por descarga- y destino -por la carga-).  

El flujo es sencillo:
```
  Datos nuevos -> Truncar la tabla -> Cargar los datos -> [Voler a repetir]
```
En general hay un conjunto de buenas prácticas para llevar a cabo esta estrategia de carga de la mejor manera, por ejemplo, debe analizarse en que momento hay bajo uso del sistema para no afectar tanto al rendimiento al momento de la carga, cuando haya grandes volúmenes de datos a insertar deberá particionarse y se debería utilizar operaciones de tipo bulk (procesos que realizan múltiples acciones como inserción, actualización, eliminación de forma conjunta), por último se recomienda mantener un backup de la versión a eliminar por cualquier caso de falla, error, o necesidad.

Los casos de usos generales es cuando se tiene datasets pequeños (< 1GB), los datos cambian completamente de forma frecuente, no hay capacidad técnica de implementar la estrategia de carga incremental o se prefiere un sistema simple en vez de eficiente.


### **Cargas Incrementales**
La cargas incrementales (o delta) es otro enfoque totalmente distinto, ahora lo que importa es transferir aquellos datos nuevos o que cambiaron desde la última ejecución.     
De esta forma aumentamos la eficiencia al tener menos volúmenes de datos que transferir, que a su vez hace que tengamos ejecuciones más rápidas con menos impacto en el sistema de origen y destino.    
Por último, dado que sabemos que datos cambian podemos conservar un historial de cambios.      
Estas ventajas general les siguen las siguientes desventajas: la complejidad de implementación y mantenimiento, la gestión correcta de metadatos de auditoría y al existir distintas estrategias puede haber mayór o menor complejidad si el sistema no lo soporta naturalmente.

El flujo es el siguiente:
```
  [REGISTRO] -> existe? -> [NO] -> Se almacena.
                        |
                        -> [SI] -> ¿Hubo algún cambio? -> [NO] -> Se descarta.
                                                       |
                                                       -> [SI] -> Se actualiza el cambio o se almacena el registro entero.
```

Existen varias formas de llevar a cabo esta estrategia de detección de cambios:   
- **A través de Timestamps**:   
   Se agrega o agregan atributos de tipo Timestamp que explican cuando se creó y/o cuando se modificó el registro.   
- **A través de CDC**:   
   Se detectan cambios a través de triggers o logs transaccionales. El sistema debe soportarlo.
  
> [!NOTE]   
> Si le interesa ver un proyecto donde se trabaja con logs transaccionales, puede visitar "Sistemas de Replicación MySQL Enterprise: Alta Disponibilidad, Escritura y Automatización Avanzada".    
> En este proyecto se trabaja con el BinLog y con GTID en MySQL.     
> Se genera un marco teórico-práctico de todas las topologías (maestro-esclavo, maestro-maestro, circular y grupo de replicación) posibles junto a los distintos niveles de sincronización.       
> Se posee de un gestor que permite escalar los nodos, cambiar topologías y nivel de sincronización, gestionar backups de cambios, entre otras opciones.    
> A futuro presentaré un proyecto pendiente de terminar sobre replicación utilizando CDC con Debezium y Kafka en bases de datos como Cassandra, SQL Server, entre otros.      

- **A través de Claves**:    
   - **Primaria**: Se compara si una clave primaria no fue almacenada en el sistema de destino.   
   - **Hash**:   
      Calcula hash del nuevo registro (generalmente basado en los atributos cambiantes) y compara con la versión almacenada.   
      Generalmente se utilizan algoritmos como MD5 o SHA256.

> [!TIP]  
> En la parte práctica se utiliza la estrategia basada en claves hash con el algoritmo SHA256.  

A diferencia de las cargas completas se debe utilizar cuando haya una cantidad de datos mayor a 1GB, los datos se actualicen diariamente o por hora, incluso si el rendimiento es prioridad en los sistemas de destino o origen y si también es necesario mantener el historial de todos los cambios.  

Por último, generalmente la mejor opción es un enfoque híbrido donde se combina la eficiencia de las incrementales con la consistencia periódica de cargas completas.   

## **Data Warehouse**  
Un almacén de datos es un sistema de almacenamiento de datos diseñado para permitir la agregación, análisis y reporting de datos provenientes de múltiples fuentes.  
Se centra en la consolidación de datos a través del tiempo proporcionando una visión histórica y coherente de la información para el análisis de negocios y la toma de decisiones.  
Se considera un componente fundamental de la inteligencia empresarial.  

#### **Diferencias entre Data Warehouse y Sistema Gestor de Bases de Datos**

| Característica | **Base de Datos** | **Data Warehouse** |
| :--- | :--- | :--- |
| **Tipo Sistema** | **OLTP (Operacional)** | **OLAP (Analítico)** |
| **Propósito Principal** | **Ejecutar operaciones diarias**.<br/>Soporta procesos transaccionales en tiempo real (crear, leer, actualizar, eliminar). | **Analizar tendencias y apoyar la decisión**.<br/>Consolida datos históricos para consultas complejas y reportes. |
| **Orientación** | **Orientada a Aplicaciones/Procesos**.<br/>Diseñada para funciones específicas de negocio. | **Orientada a Temas/Sujetos**.<br/>Organizada alrededor de conceptos de negocio. |
| **Perspectiva Temporal** | **Datos Actuales**.<br/>Se enfoca en el "ahora". Muestra el estado actual de la operación. | **Datos Históricos**.<br/>Almacena grandes volúmenes de datos históricos para analizar tendencias en el tiempo. |
| **Volatilidad de los Datos** | **Volátil**.<br/>Los datos se actualizan y modifican constantemente. Es un estado en constante cambio. | **No Volátil**.<br/>Los datos se cargan (load) y no se modifican. Son de solo lectura (read-only). |
| **Modelado de Datos** | **Modelo Relacional Normalizado (3NF/BCNF)**.<br/>Busca eliminar redundancias para optimizar las escrituras y garantizar la integridad. Muchas tablas interrelacionadas. | **Modelo Dimensional Desnormalizado**.<br/>Busca optimizar la lectura con estructuras intuitivas (Esquemas en Estrella/Copo de Nieve). Menos tablas y más legibles. |
| **Fuentes de Datos** | **Fuente Única**.<br/>Generalmente, una sola aplicación o sistema operacional alimenta la base de datos. | **Múltiples Fuentes Integradas**.<br/>Consolida y armoniza datos de diversas fuentes operativas y externas (mínimo 3-5, a menudo muchas más). |
| **Tipo de Consultas** | **Transacciones Cortas y Simples**.<br/>Consultas de lectura/escritura puntuales. | **Consultas Analíticas Largas y Complejas**.<br/>Consultas de solo lectura que agregan y escanean grandes volúmenes de datos. |
| **Usuario Típico** | **Usuarios Operativos**.<br/>Cajeros, agentes de call center, personal de entrada de datos. | **Usuarios Analíticos**.<br/>Analistas de negocio, ejecutivos, científicos de datos. |
| **Representación Visual** | **Laberinto de Tablas**.<br/>Un diagrama de relaciones muestra una red compleja de tablas normalizadas. | **Esquema en Estrella**.<br/>Un diagrama muestra unas pocas tablas de hechos rodeadas por tablas de dimensiones. |


### **Arquitectura De un Data Warehouse**  
La forma de estructurar y organizar los datos a lo largo de todo el proceso de almacenamiento, procesamiento y análisis en un Data Warehouse es el siguiente: 

<!-- <p align="center"> <img src="./imagenes/ejemplo_arquitectura_dw.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/rGJ4GPJs/ejemplo-arquitectura-dw.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/rGJ4GPJs/ejemplo-arquitectura-dw.png)

Podemos observar que tenemos las capas:
1. **Fuente de Datos**:   
   De donde sacamos la información.   
   Generalmente serán sistemas transaccionales, ERP, CRM, archivos planos, etc.
2. **ETL (Extract, Transform, Load)**:  
   Procesos que extraen, transforman y cargan datos en el almacén de datos.
3. **Data Warehouse**:  
   Es donde se almacenan los datos consolidados basados en algún modelo de datos.  
   El almacén de datos tendrá distintas capas o flujos:  
   - **Área de preparación**: Donde se almacenan inicialmente las tablas donde se verifican y posiblemente pasarán por una última transformación.
   - **Tablas Finales**:  
      Donde se almacenan los registros finales. 
      Utilizará un modelo de datos específico como dimensional, normalizado, data vault, etc.  
   - **Vistas**: Almacena la definición de distintas consultas con la ventaja que se genera dinámicamente cada vez que se accede a ellas.
4. **Data Marts**:   
   Subconjuntos de datos específicos para áreas particulares del negocio.   
   Generalmente serán base de datos columnares OLAP.  
   Su modelo de datos es de tipo dimensional.    
5. **Herramientas de BI (Business Intelligence)**:    
   Distintas herramientas que permiten la visualización y análisis de datos.

### **Historia del Almacenamiento de Datos y la Toma de Decisiones**  
Antes de profundizar en los tipos de almacenes de datos y cómo modelarlos es fundamental entender cómo su uso se ha consolidado con el tiempo.  
En las décadas posteriores a la aparición de las bases de datos (1960) y la accesibilidad de las empresas a la computación junto con el desarrollo de los discos duros, las organizaciones comenzaron a crear y gestionar sus propias bases de datos.    
Esta acumulación masiva de información planteó una nueva oportunidad: aprovechar estos datos para obtener una ventaja competitiva.  
Esto llevó al desarrollo de sistemas y tecnologías dedicados al análisis y presentación de datos para apoyar la toma de decisiones.

<!-- <p align="center"> <img src="./imagenes/historia_del_datawarehouse.png"> </p> -->
<p align="center"> <img src="https://i.ibb.co/SXzy5Z7L/historia-del-datawarehouse.png"> </p>

[Link Imagen](https://i.ibb.co/SXzy5Z7L/historia-del-datawarehouse.png)

### **Surgimiento de los Sistemas de Apoyo a la Decisión (DSS)**  
En la década de 1970 se introdujo la idea de los Sistemas de Apoyo a las Decisiones (Decision Support Systems - DSS).   
Estos sistemas proporcionaban herramientas y tecnologías para analizar y presentar datos facilitando de esta forma la toma de decisiones empresariales.  

### **Inicio de la Era del Almacenamiento de Datos**  
A medida que las empresas acumulaban más y más datos empezaron a aparecer distintas dificultades para la gestión y el análisis de la misma.    
Esto marcó el inicio de la era del almacenamiento de datos en la década de 1980.   
Un desarrollo clave durante este periodo fue el Procesamiento Analítico en Línea (OnLine Analytical Processing - OLAP).   
Los usuarios de sistemas OLAP podían realizar análisis ad hoc y explorar datos a través de diferentes dimensiones para obtener nuevos conocimientos.    
Ahora las empresas podían sacar valores a grandes cantidades de datos.

### **Almacenamiento de Datos y los Pioneros: Inmon y Kimball**  
A finales de la década de 1980 y principios de los 90 Bill Inmon definió formalmente el concepto de almacenamiento de datos.   
Inmon propuso que un almacén de datos debía ser un lugar centralizado para almacenar todos los datos de una organización estructurando la misma de manera que permitieran análisis históricos y estratégicos.  
Él abogaba por un enfoque top-down donde se construía un almacén de datos centralizado y normalizado para luego derivar los datos a data marts específicos (como se mencionó antes son almacenes de datos más pequeños sobre un dominio en específico) para diferentes necesidades de negocio.

> [!TIP]    
> En líneas posteriores mencionaré los distintos enfoques de construcción de los data warehouse así como los distintos tipos de los mismos.

Poco después Ralph Kimball introdujo un enfoque alternativo a través del método bottom-up donde se construían primero data marts específicos para áreas de negocio que luego se integraban en un almacén de datos más amplio.  
Kimball hizo hincapié en la desnormalización de los datos organizándose en modelos dimensionales compuestos por tablas de hechos y tablas de dimensiones facilitando las consultas y generando análisis más rápidos.

> [!NOTE]  
> Si bien se le atribuye a Kimball el modelado dimensional el concepto de tablas de hechos y dimensiones es un concepto que ya existía antes.  

### **Avances en Tecnología y Procesamiento de Datos**  
A lo largo de las décadas de 1990 y 2000 las tecnologías de integración de datos, limpieza y gestión de calidad evolucionaron significativamente permitiendo un procesamiento de datos más preciso y eficiente.   
Este periodo también vio la adopción de distintas bases de datos como columnares y en memoria que mejoraron considerablemente la velocidad y eficiencia del procesamiento de grandes volúmenes de datos.

### **El Surgimiento del Big Data**  
A partir de los 2000 la explosión de datos llevó a la necesidad de nuevos enfoques para su gestión y análisis.  
Surgió un nuevo concepto "el Big Data" que se caracterizaba por las "3 V's": 
- **Volumen** (grandes cantidades de datos)
- **Velocidad** (la rapidez con la que se generan y procesan los datos) 
- **Variedad** (diversidad de tipos de datos).

> [!NOTE]  
> Hoy en día se puede encontrar que ya no se utiliza las 3V's si no que se agregan dos más:  
> - "Veracidad" que se refiere a la calidad y fiabilidad de los datos, asegurando que sean precisos y confiables   
> - "Valor" que se refiere a la capacidad de extraer información útil y significativa de los datos para la toma de decisiones.   
> Incluso se puede encontrar otras características como:  
> "Visualización", "Vulnerabilidad", "Volatilidad", etc.

Pero en esta era los almacenes de datos empresariales o dimensionales comenzaron a mostrar limitaciones frente al Big Data.  
En 2006 Google introdujo MapReduce que era un modelo de programación que permitía procesar grandes volúmenes de datos a través del escalado horizontal, es decir, utilizando múltiples servidores menos potentes en lugar de un único servidor potente.  
Este enfoque condujo al desarrollo del ecosistema Hadoop que se convirtió en la base para el procesamiento de Big Data aunque posteriormente fue superado en popularidad por tecnologías como Apache Spark.

> [!NOTE]   
> Puede revisar mi proyecto de migración de datos a un ecosistema Hadoop a través de distintas herramientas y enfoques.  
> Se utiliza Apache Hadoop 3 con 3 nodos, Apache Hive, Apache Hue, Apache Sqoop, Apache NiFi y Python.

##### **NoSQL y la Informática en la Nube**  
El aumento del Big Data también impulsó el desarrollo de bases de datos NoSQL que permiten almacenar y procesar grandes volúmenes de datos no estructurados o semiestructurados con una consistencia eventual y una mayor tolerancia a fallos en entornos distribuidos.

Finalmente, la informática en la nube revolucionó la manera en que las empresas gestionan su infraestructura tecnológica.  
La posibilidad de acceder a recursos de TI bajo demanda (pagando solo por lo que se usa) permitió a las empresas escalar sus operaciones de manera más flexible y eficiente sin los altos costos asociados a la compra y mantenimiento de hardware propio.  

> [!TIP]   
> Aunque puede volverse caro con el tiempo.  
> No necesariamente no mantener hardware propio es la mejor decisión (obviando casos donde por ley se tenga la obligación de mantener un data center propio).  
> Puede encontrar en la red distintas personalidades relevantes hablando de esto.  

Servicios en la nube como AWS, Azure y Google Cloud se convirtieron en estándares de la industria ofreciendo versiones cloud de casi cualquier servicio necesario para una empresa.

Hoy en día la combinación de Big Data, NoSQL y la informática en la nube sigue transformando la manera en que las organizaciones almacenan, procesan y extraen valor de sus datos marcando un continuo avance en la historia del almacenamiento de datos y la toma de decisiones.

## **Tipos de Data Warehouse**

### **Data Mart**
Un mercado de datos es un sistema de almacenamiento de datos que contiene información específica de la unidad de negocio de una organización.  
Contiene una parte pequeña y específica de los datos que la empresa almacena en un sistema de almacenamiento más grande.  
Las empresas los utiliza para analizar la información específica de cada departamento de manera más eficiente brindando datos resumidos que las partes interesadas clave pueden utilizar para tomar decisiones informadas rápidamente. 
A menudo se emplean técnicas de modelado dimensional como el esquema de estrella o el esquema de copo de nieve, para estructurar los datos de una manera simplificada y optimizada. 
Implementar un data marts es más barato económicamente y en tiempo que implementar un almacén de datos.

> [!NOTE]  
> Un almacén de datos puede tener un alcance departamental, por ejemplo de ventas, donde el mismo contendrá toda la información histórica de ventas de la empresa.   
> Un data mart dependiente de un DW de alcance departamental (ventas) podría contener la información de ventas regionales.

Arquitectura de un Data Mart:  
- **Fuentes de datos**:  
Sistemas o bases de datos de los que se extraen los datos para completar el almacén de datos.    
Estas fuentes pueden incluir bases de datos operativas, sistemas transaccionales, hojas de cálculo u otros repositorios de datos externos.  
Veremos en la siguiente sección que dependiendo de donde venga los datos se define la dimensión arquitectónica del mercado de datos.  
- **Procesos ETL**: Los datos extraidos del sistema fuente son transformados a un formato de tipo dimensional y cargados.
   - **Modelo Dimensional**: Dado su propósito de análisis el modelo utilizado debe ser dimensional.
- **Almacenamiento de datos**: Se utiliza cualquier gestor de base de datos relacional generalmente OLAP de tipo columnar.

### **Diseño de Data Marts**
Para abordar la creación de un Data Marts se utilizan ciertos criterios de diseños que guían las decisiones técnicas y funcionales del mismo.  
Algunas personas también hablan de estos criterios como si fueran categorías o un marco multidimensional interrelacionados.  
Seguir este abordaje permite definir el diseño inicial, seleccionar las tecnologías necesarias y generar una correcta comunicación con el usuario final/empresarial para el uso del mercado de datos.

Dicho esto si lo viéramos como dimensiones a diseñar nos encontraríamos con:  
- **Dimensión Arquitectónica** (Por su relación con el Data Warehouse): Define cómo se integra en el ecosistema de datos corporativo.
    - **Independiente**:  
      Cada unidad de negocio o departamento crea y gestiona su propio mercado de datos sin depender de un almacén de datos centralizado.   
      Este enfoque ofrece autonomía y agilidad a las unidades individuales, permitiéndoles adaptar el data mart a sus necesidades específicas.    
      Sin embargo, puede generar redundancia de datos, inconsistencia y falta de definiciones estandarizadas en toda la organización.
         <!-- <p align="center"> <img src="./imagenes/ejemplo_data_mart_independiente.png" width="550" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/cKsBBWfZ/ejemplo-data-mart-independiente.png" width="550" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/cKsBBWfZ/ejemplo-data-mart-independiente.png)
    - **Dependiente**:  
      El data mart depende de un almacén de datos centralizado como fuente de datos.    
      Esto garantiza una versión única de la verdad y promueve la coherencia e integridad de los datos.    
      El almacén de datos actúa como depósito central y de él se derivan los mercados de datos, lo que garantiza un enfoque unificado y estandarizado para la gestión de datos. Sin embargo, este control centralizado a veces puede resultar en una capacidad de respuesta más lenta a las necesidades únicas de las unidades de negocios individuales.  
        <!-- <p align="center"> <img src="./imagenes/ejemplo_data_mart_dependiente.jpg" width="550" height="350"> </p> -->
        <p align="center"> <img src="https://i.ibb.co/1tDKWyRS/ejemplo-data-mart-dependiente.jpg" width="550" height="350"> </p>

        [Link Imagen](https://i.ibb.co/1tDKWyRS/ejemplo-data-mart-dependiente.jpg)
    - **Híbrido**:   
      Este enfoque combina las dos implementaciones anteriores.    
      Mantiene un almacén de datos centralizado para los datos empresariales centrales, lo que garantiza coherencia y gobernanza.  
      Al mismo tiempo, las unidades de negocio individuales tienen la flexibilidad de crear mercados de datos independientes para abordar sus necesidades analíticas específicas.    
      Este modelo híbrido busca lograr un equilibrio entre el control centralizado y la flexibilidad descentralizada, proporcionando una base estandarizada y al mismo tiempo permitiendo la personalización a nivel departamental.  
        <!-- <p align="center"> <img src="./imagenes/ejemplo_data_mart_hibrido.jpg" width="550" height="350"> </p> -->
        <p align="center"> <img src="https://i.ibb.co/MkwZZmnz/ejemplo-data-mart-hibrido.jpg" width="550" height="350"> </p>

        [Link Imagen](https://i.ibb.co/MkwZZmnz/ejemplo-data-mart-hibrido.jpg)

 > [!TIP]  
 > La elección del enfoque correcto depende de las prioridades organizacionales, los requisitos de gobernanza de datos (que garantizan la calidad, coherencia y el cumplimiento de datos) y la necesidad de agilidad para responder a los diversos requisitos de las unidades de negocios.   
 > Si bien el enfoque independiente ofrece flexibilidad, el enfoque dependiente garantiza la coherencia y el modelo híbrido apunta a lograr un equilibrio armonioso entre los dos fomentando tanto la agilidad como la gobernanza.

- **Dimensión de Granularidad** (Por nivel de detalle):
    - **Atómico**:  
    Se centra en almacenar datos a nivel nivel granular conservando el máximo detalle posible con el objetivo de proporcionar una visión más específica y detallada de la información.  
    Normalmente sigue un modelo normalizado (3FN) o de estrella (Star Schema).  
    Es ideal para análisis ad-hoc, minería de datos, análisis de transacciones individuales, investigación de fraudes, etc  
    También es llamado en algunos libros como "operacional" o "detallado".
    - **Agregado**:   
    Se centra en almacenar datos resumidos o consolidados facilitando el análisis de grandes volúmenes de datos a un nivel alto.  
    Los datos en un data mart agregado suelen estar preprocesados para consultas rápidas y eficaces.  
    Dado este objetivo se utiliza cubos OLAP y se tiene a tener métricas pre-calculadas (totales, promedios, conteos).

> [!NOTE]  
> En la práctica los sistemas suelen implementar ambos tipos en un formato de cascada.

    ```
        [Fuentes Operacionales]
            ↓ ETL
        [Data Mart Atómico] ← Conserva todos los detalles
            ↓ Procesamiento
        [Data Mart Agregado] ← Optimizado para reporting
            ↓
        [Dashboards/BI Tools]
    ```
    Por ejemplo para el flujo anterior de una empresa de venta minorista podríamos tener:    
    - Data Mart Atómico que registra cada venta individual con SKU, hora exacta, descuentos aplicados.    
    - Data Mart Agregado que proporciona ventas por día/tienda/categoría para el cuadro de mando.
   
- **Dimensión Funcional** (Área del negocio): ¿Para qué área de negocio se usará el data mart?
    - **Financiero**: Se necesitará: Métricas de ingresos, gastos, ROI.
    - **Ventas/Marketing**: Se necesitará: Análisis de campañas, conversiones.
    - **RRHH**: Se necesitará: Rendimiento de empleados, rotación.
    - **Logística**: Se necesitará: Tiempos de entrega, optimización de rutas.
- **Dimensión Tecnológica** (Tecnología de implementación): ¿Qué herramientas soportan nuestro caso de uso?
    - **SQL-based**: Usa motores relacionales entonces se podría utilizar soluciones como MySQL, SQL Server, etc
    - **OLAP**: Buscamos tener análisis multidimensional entonces debemos utilizar cubos multidimensionales en soluciones como SSAS, Mondrian, etc
    - **NoSQL**: Se podría utilizar soluciones como MongoDB, Cassandra para datos no estructurados.
    - **Cloud**: Buscamos tener escalabilidad automática entonces alguna de estas opciones podrían ser Snowflake, Redshift o BigQuery, entre otros.
- **Dimensión Geográfica**:
    - **Global**: Consolidado para toda la organización.
    - **Regional**: Ejemplo: "Data Mart de Ventas LATAM".
    - **Local**: Para una sola sucursal o departamento.
- **Dimensión De Modelado**:
    - **Estrella** (Star Schema): Hechos + dimensiones (ej: ventas -> producto, tiempo, ubicación).
    - **Copo de nieve** (Snowflake): Dimensiones normalizadas.
- **Dimensión de usuario Final**: 
    - **Operacional**: Para equipos de campo (ej: ventas).
    - **Táctico**: Para mandos medios (ej: gerentes).
    - **Estratégico**: Para alta dirección (ej: dashboard CEO).

Para elegir las dimensiones/clasificación correcta debemos centrarnos en:
1. Objetivos del negocio: ¿Qué problemas resolverá el Data Mart? (Determinamos la dimensión funcional).
2. ¿De donde vendrán mis datos? (determinamos la dimensión arquitectónica).
3. ¿Que tipo de granularidad necesito? (determinamos la dimensión de granularidad).
4. Recursos técnicos: ¿Qué tecnología está disponible? (determinamos la dimensión tecnológica).
5. Modelar los datos: ¿Qué es mejor? ¿usar un modelo en estrella o de copo de nieve?.

Por ejemplo, imaginemos que obtenemos un caso de uso de un Data Mart para monitorear campañas digitales en tiempo real. Una solución de diseño que se puede proveer es la siguiente:
- **Arquitectura**: Híbrida (Almacén de datos junto/sumado a la API de Google Ads)
- **Granularidad**: Atómico (necesitamos todos los datos por clic/impresión)
- **Tecnología**: Google BigQuery + Dataflow (streaming)
- **Modelo**: Podríamos utilizar un modelo estrella junto a las dimensiones de campaña (dim_campaña) y de tiempo por segundo (dim_tiempo_segundo)
- **Usuario**: Debe estar enfocado para el equipo de marketing digital.

### **Enterprise Data Warehouse (EDW)**
Como se mencionó brevemente en el apartado de ["Historia"](#almacenamiento-de-datos-y-los-pioneros-inmon-y-kimball) Bill Inmon a principios de los años 90 comenzó a desarrollar y promover la idea del Data Warehouse como una solución para integrar y consolidar grandes volúmenes de datos procedentes de distintas fuentes dentro de una organización.  
Su enfoque inicial se centraba en la construcción de un "Data Warehouse Corporativo" que sería una base de datos centralizada diseñada para proporcionar una visión única y coherente de los datos.

> [!TIP]  
> Recordar que el alcance de un almacen de datos puede ser departamental o corporativo cuando hablamos de un alcance corporativo (junto a mas detalles) es cuando nos referimos al EDW, caso contrario es un almacen de datos (DW).

Inmon creía que el almacén de datos debía ser una sola fuente de verdad para toda la empresa construida sobre un enfoque de diseño [top-down](#método-top-down), lo que implica que el Data Warehouse se construye primero y luego se crean los Data Marts según las necesidades específicas de las distintas áreas de la empresa.

De esta forma se obtiene un repositorio de datos centralizado que combina datos de diversas fuentes dispares incluidos sistemas operativos, bases de datos externas, hojas de cálculo, archivos planos y cualquier fuente de datos que la empresa consuma (departamentos organizacionales, divisiones comerciales o áreas funcionales, etc).

Este sistema de almacenamiento se vuelve un activo altamente valioso.  
Permite tomar decisiones basadas en datos facilitando la planificación estratégica respaldando el seguimiento del desempeño y aumentando la eficacia operativa mediante la centralización e integración de los datos.

Inicialmente puede parecer no tan diferente a la definición de un data warehouse pero la diferencia radica en el alcance, complejidad y escala de los datos como también la forma de modelar, gobernar y gestionar la calidad los mismos, junto al tipo de infraestructura necesaria para cada uno.   
Desde un punto de vista de alcance un EDW abarca toda la información de la empresa requiriendo que se tengan muchas fuentes de datos a integrar (bases de datos, ERP, CRM, IOT, etc).  
Este alcance hace que se tenga una escala gigante de datos, posiblemente de terabytes que deben ser gobernados a través de estándares de gobernanza corporativa, metadatos unificados y políticas de seguridad centralizadas.   
Desde el lado de un Data warehouse los controles de calidad y gobernanza pueden ser específicos solo para el dominio que cubre.  
La forma de modelar los datos desde un EDW requiere un enfoque de modelos normalizado, híbridos (normalizados junto a dimensionales) o Data Vault para manejar complejidad empresarial y los cambios frecuentes contra un almacén de datos (que en general) utiliza un modelo dimensional.  
Desde el punto de vista de infraestructura requerimos infraestructura escalable (clusters o arquitecturas MPP que dividen el procesamiento de datos entre múltiples nodos permitiendo el análisis rápido de grandes conjuntos de datos) y alta disponibilidad. En un DW puede ser suficiente optar por servidores como SQL Server o entornos cloud básicos para satisfacer la necesidad de la empresa.
Intuitivamente un EDW es muchísimo más caro que realizar un DW y como es un proyecto estratégico lleva mucho más tiempo su implementación (de uno a tres años contra un mínimo de 3 a 6 meses de un almacén de datos).

Aquellas multinacionales, bancos, telecomunicaciones y sectores altamente regulados son candidatos perfectos para utilizar el almacén de datos corporativo.

### **Operational Data Store (ODS)**
Es una base de datos central que sirve como depósito intermedio para integrar y almacenar datos transaccionales en tiempo real o casi en tiempo real de varios sistemas operativos dentro de una organización.
A diferencia de un almacén de datos que es más histórico y analítico, el ODS se enfoca en operaciones actuales y de corto plazo.

Por ejemplo:   

Imaginemos una empresa minorista que opera tanto en línea como en tiendas físicas.  
Para gestionar sus necesidades contendrá sistemas operativos que incluyen plataformas de:
- Ventas en línea,
- Sistemas de puntos de venta en las tiendas,
- Gestión de inventario ,
- Herramientas de gestión de relaciones con los clientes (CRM).     

Estos sistemas generan un flujo constante de datos transaccionales relacionados con las compras de los clientes, los niveles de inventario y las ventas.  
Para facilitar la toma de decisiones y la generación de informes operativos en tiempo real la empresa implementa un ODS.   

De esta forma se consolidan datos de diversas fuentes operativas proporcionando una visión unificada y actual de métricas comerciales clave.    
Esto permite a la empresa:
- Evaluar rápidamente la disponibilidad de productos en todas las tiendas,
- Analizar las tendencias de ventas,
- Actualizar rápidamente los perfiles de los clientes en función de las compras recientes.    

De esta forma se mejora la agilidad de la empresa para responder a las demandas del mercado y optimizar las operaciones diarias a través de la integración y accesibilidad en tiempo real de los datos operativos.

> [!NOTE]  
> También sirve como área de preparación para integrar y consolidar datos de múltiples sistemas transaccionales a la vez que proporcionan una representación más sencilla de los datos operativos sin las estructuras complejas y los modelos dimensionales utilizados en los sistemas analíticos.    
> Por ende suele realizarse procesos básicos de transformación y limpieza de datos para garantizar la calidad y coherencia de los datos.  
> Esto implica estandarizar formatos de datos, resolver conflictos de datos y aplicar reglas básicas de validación de datos a la vez que optimizan el rendimiento de las consultas para informes y análisis operativos.   

## **Cuadro Resumen de Almacen de Datos vs Almacen De Datos Corporativo Vs Mercado De Datos**
| Característica | **Data Warehouse (DW)** | **Enterprise Data Warehouse (EDW)** | **Data Mart** |
| :--- | :--- | :--- | :--- |
| **Propósito y Alcance** | **Almacén centralizado para reporting y análisis**. <br/>Puede ser departamental o de alcance medio. | **Fuente única de la verdad para toda la organización**. <br/>Alcance corporativo completo, integrando todos los dominios de negocio. | **Almacén especializado para un área de negocio o departamento específico**. |
| **Orientación** | **Orientado a temas**. <br/>Puede estar limitado a un conjunto de temas relacionados. | **Orientado a temas corporativos**. <br/>Diseñado para proveer una visión integrada y unificada de toda la empresa. | **Orientado a un tema específico**. <br/>Altamente enfocado en las necesidades analíticas de un grupo de usuarios. |
| **Granularidad de los Datos** | **Puede contener datos detallados (granulares) y agregados**. | **Contiene datos granulares históricos**. <br/>Se almacena el detalle de las transacciones para permitir drill-down desde cualquier perspectiva. | **Generalmente contiene datos agregados y resumidos**. <br/>Optimizado para las consultas específicas de su dominio. A veces puede tener granularidad detallada. |
| **Modelado de Datos** | **Generalmente Dimensional (Kimball)**. <br/>Modelo en estrella o copo de nieve para facilitar el análisis. | **Generalmente Normalizado en su capa central**. <br/>Modelo 3NF para integrar datos sin redundancias. También puede usar un modelo dimensional en capas de presentación. | **Siempre Dimensional**. <br/>Estructura altamente desnormalizada (esquema en estrella) para máximo rendimiento en consultas específicas. |
| **Fuentes de Datos** | **Múltiples fuentes**. <br/>A menudo dentro de un mismo dominio o departamento. | **Todas las fuentes operacionales y externas relevantes** de la empresa. | **Pocas fuentes**. <br/>Recordemos que pueden ser Dependiente, Independiente o Híbrido.|
| **Tiempo de Implementación** | **Meses**. | **Años**. <br/>Proyecto estratégico de largo plazo y alto costo. | **Semanas o pocos meses**. <br/>Ágil y de menor complejidad. |
| **Usuario Típico** | **Analistas de departamento y managers**. | **Analistas corporativos, data scientists, alta dirección**. <br/>Cualquier usuario que necesite una visión transversal de la empresa. | **Usuarios departamentales especializados**. |
| **Complejidad y Costo** | **Medio**. | **Muy Alto**. <br/>Requiere gran inversión en hardware, software y gobernanza de datos. | **Bajo a Medio**. <br/>Más económico y fácil de gestionar. |


## **Métodos de Construcción de un Data Warehouse**
La construcción de un Data Warehouse puede abordarse mediante diferentes metodologías: Top-Down y Bottom-Up.  
Cada método tiene sus propias características, ventajas y desafíos y la elección entre ellos puede depender de las necesidades específicas de la organización y de su infraestructura existente.

### **Método Top-Down**
Este enfoque fue popularizado por Inmon donde él define que debe iniciarse con la creación de una estructura de Data Warehouse Corporativa (EDW) integral antes de desarrollar componentes más específicos como los Data Marts.

Al crear el EDW con un modelo normalizado permite reducir la redundancia y mejorar la integridad de los datos obteniendo una consolidación más efectiva y una visión uniforme de la información empresarial.  
Como los datos ya fueron procesados a través de un ETL previo cuando se carguen los distintos Data Marts extraen los datos ya limpios (y en la cantidad necesaria) con un modelo optimizado para consultas y análisis.   
Además facilita la escalabilidad ya que es fácil expandirse a medida que se incorporan nuevos datos y necesidades analíticas.  

El problema es que (posiblemente) lleve más tiempo desarrollar el EDW completo antes de ver resultados útiles.  

> [!NOTE]  
> Podrá observar esto en la parte práctica de la arquitectura CIF.

Realizar este enfoque debe seguir un buen diseño planificado sumado a que deberá afrontarse gastos iniciales además de tiempo antes de lograr obtener el EDW junto a los Data Marts finalizados.

### **Método Bottom-Up**
Este enfoque podríamos decir que es la versión inversa al Top-Down.  
Fue promovida por Ralph Kimball donde el enfoque está en la construcción de Data Marts específicos para áreas funcionales o temas de interés y luego estos Data Marts se integran en un Enterprise Data Warehouse.

> [!TIP]  
> Muchas veces este EDW es de tipo lógico en vez de físico, es decir, se unen los datos de los Data Marts para obtener todo el EDW pero no se crea realmente.

De esta forma ya se contiene pequeños almacenes que están optimizados para las necesidades reales de los usuarios o departamentos a través de un modelado dimensional y cada uno puede (o pudo) tener procesos ETL distintos para manejar los datos de fuentes especificas.

Dicho esto tenemos las ventajas de tener soluciones analíticas más rápidas al centrarse en áreas específicas, podemos agregar nuevos data marts a medida que surgen nuevas áreas de interés y al tener constantes evaluaciones y ajustes durante el desarrollo se tendrá menor riesgo inicial.  
Pero posiblemente exista redundancia en los distintos data marts.   
Nuevamente, debe haber una planificación cuidadosa ya que si no la integración final puede ser complicada y puede llevar a una visión fragmentada de los datos.

La siguiente tabla define que enfoque utilizar según el modelo de datos usado:  

| Enfoque del modelo | Estructura de datos                           | Enfoque de diseño |
|--------------------|-----------------------------------------------|-------------------|
| Modelado Inmon     | Tablas en 3NF                                 | Top-Down          |
| Modelado Kimball   | Hechos y Dimensiones                          | Bottom-Up         |
| Data Vault         | Hub, Links y satelites                        | Top-Down          |

## **Evolución de los almacenes de datos**  
### **Data Lake**
Un Data Lake es un repositorio centralizado que permite a las organizaciones almacenar grandes volúmenes de datos sin procesar y no estructurados a escala.  
A diferencia de las bases de datos o almacenes de datos tradicionales que imponen una estructura antes de que se ingieran los datos un Data Lake permite el almacenamiento de diversos tipos de datos como: texto, imágenes, vídeos sin la necesidad de esquemas o modelos de datos predefinidos.   

> [!TIP]   
> De este modo pasamos de una estrategia ETL a una estrategia ELT.  

Puede manejar grandes volúmenes de datos a costos relativamente bajos aprovechando tecnologías de almacenamiento distribuido a su vez que permite a los usuarios acceder a datos sin necesidad de transformarlos previamente lo que facilita el análisis ad hoc.

Ejemplos de Data Lake cloud:
- Amazon S3 (usado como Data Lake en AWS)
- Azure Data Lake (parte de la suite de Azure)
- Google Cloud Storage (utilizado para almacenar datos en Google Cloud)

Usos típicos de Data Lake:
- **Streaming** (procesar flujo de datos continuos)
- **Almacenar información IoT**
- **Inteligencia de negocios y análisis**
- **Data Science**

### **Data Swamp** (Pantano de datos)
Es un término que describe una situación en la que un repositorio de datos como un Data Lake ha perdido su estructura, organización y calidad convirtiéndose en un almacén desordenado y difícil de gestionar.    
Se puede decir que es la anti-evolución de un Data Lake ya que su información está desorganizada sin una gobernanza adecuada y clara, lo que hace casi imposible extraer valor de los datos.  
Es el resultado de la acumulación de datos sin control ni supervisión adecuada.

Para evitar que un Data Lake se convierta en un pantano de datos hay que implementar buenas prácticas de gobernanza de datos:
- **Estándares de Calidad de Datos**: Definir y aplicar estándares de calidad para los datos que ingresan al repositorio.
- **Catalogación y Metadata**: Asegurar que todos los datos estén bien documentados con metadatos adecuados.
- **Gestión de Acceso y Seguridad**: Controlar quién puede cargar, modificar y acceder a los datos.
- **Mantenimiento Regular**: Revisar y limpiar periódicamente los datos para asegurar que siguen siendo relevantes y útiles.
- **Estrategia Clara de Ingesta y Procesamiento**: Definir procesos claros para la ingesta y transformación de datos para mantener la coherencia y la utilidad del repositorio.

### **Data Lake House**
Un Data Lake House es una arquitectura que combina elementos de los Data Lakes y los almacenes de datos tradicionales.    
La idea es proporcionar la flexibilidad de un Data Lake con la estructura y las características de gobernanza de un almacén de datos.   
De esta forma se combina el almacenamiento de datos estructurados, semiestructurados y no estructurados en un solo repositorio mientras se implementa transacciones ACID para garantizar la consistencia de los datos similar a los almacenes de datos tradicionales.   
A diferencia de un Data Lake puro, un Data Lake House está optimizado para consultas y análisis de alto rendimiento.

Ejemplos de Data Lake House:
- **Databricks Lakehouse Platform**
- **Delta Lake** (en la plataforma Apache Spark)
- **Google BigLake**

### **Transformación de Datos**  
En la construcción de arquitecturas de Data Warehouse como CIF (Corporate Information Factory), Arquitectura Multidimensional y Data Vault es esencial abordar varios procesos fundamentales en el manejo de datos para garantizar la calidad y utilidad de los datos en el sistema.   

- **Limpieza de Datos**:  
   Es el proceso de identificar y corregir o eliminar datos incorrectos, incompletos, duplicados o irrelevantes en un conjunto de datos.  
   La calidad de los datos es crucial para obtener información precisa y confiable en un Data Warehouse.

- **Integración de Datos**  
   Es el proceso de combinar datos provenientes de múltiples fuentes para crear un único conjunto coherente de datos en el Data Warehouse.  
   La integración efectiva asegura que los datos estén unificados y disponibles para el análisis y la toma de decisiones.

- **Enriquecimiento de Datos**:  
   Implica mejorar la calidad y valor de los datos mediante la adición de información adicional o contexto.  
   Este proceso proporciona una visión más completa y detallada de los datos aumentando su utilidad para el análisis.

- **Formateo de Datos**:  
   Se refiere a la organización y estructuración de los datos para que sean adecuados y efectivos para su uso en el Data Warehouse.  
   El formateo asegura que los datos se ajusten a los requisitos del sistema y sean fácilmente accesibles y utilizables.

Estos procesos garantizan que los datos sean precisos, coherentes y útiles y en conjunto en un Data Warehouse genera que este sea robusto y efectivo.

## **Arquitecturas para Data Warehouse**
A medida que las empresas se expanden y sus operaciones generan volúmenes masivos de datos, la necesidad de estructuras sólidas y efectivas para recopilar, almacenar y analizar estos datos se vuelve crítica.   
Las arquitecturas de Data Warehouse se han desarrollado para atender estas demandas proporcionando marcos sólidos que organizan y optimizan el flujo de datos desde sus fuentes hasta los usuarios finales.

Existen múltiples enfoques arquitectónicos para el diseño e implementación de un Data Warehouse cada uno con sus propias filosofías, objetivos y estructuras subyacentes.   
Por eso es que no fue casualidad que haya hablado de los modelos de datos normalizados, dimensionales y de data vault ya que estos modelos son los que le dan significado a tres de las arquitecturas de Data Warehouse más conocidas:  

- **Corporate Information Factory (CIF)**:  
   Los datos se organizan en un repositorio centralizado y detallado de datos históricos a través del Enterprise Data Warehouse (EDW) con una estructura rigurosa que facilita la consistencia y gobernanza de los datos.
- **Multidimensional Architecture (MdA)**:  
   Se organizan los datos de manera dimensional optimizada para el análisis rápido y eficiente mediante la creación de tablas de hechos y dimensiones brindando a los usuarios finales la capacidad de realizar consultas multidimensionales.    
- **Data Vault**:  
   Se organizan los datos para un esquema altamente flexible diseñado para manejar grandes volúmenes de datos y permitir adaptabilidad ante los cambios constantes en las fuentes de datos manteniendo a su vez una auditoría rigurosa de cada cambio.

Estas arquitecturas aunque comparten el objetivo común de almacenar y organizar datos para su análisis difieren significativamente en su estructura y filosofía.  

### **Corporate Information Factory (CIF)**  
Es un enfoque integral para la gestión y análisis de datos dentro de una organización.  
Desarrollado por Bill Inmon, se enfoca en centralizar y estructurar los datos para apoyar la toma de decisiones empresariales.  
Está diseñado para servir como una arquitectura flexible que puede adaptarse a los diferentes requisitos de análisis y reporte de una empresa, integrando datos de múltiples sistemas operacionales en un Enterprise Data Warehouse (EDW).  
La filosofía subyacente es que las organizaciones necesitan una fuente confiable de información empresarial y esto se logra a través de una estructura formal que garantice la calidad, consistencia y disponibilidad de los datos.

Al ser una arquitectura robusta y centralizada para consolidar los datos de toda la empresa el mantenimiento será costoso ya que dependerá de ETLs complejos (justo a su infraestructura) y con toda seguridad necesitará de personal técnico especializado.  
Recuerde que si bien el EDW puede manejar cambios moderados es lento para cambios rápidos o frecuentes (o de procesos de negocios).  
Si bien es cierto que un modelo normalizado permite cierta escalabilidad de cambios el esquema de la misma es bastante rígido.
Por último implementar un CIF de principio a fin es altamente costoso monetariamente, en tiempo y en complejidad.  
Debe ser totalmente necesario para la empresa recurrir a esta arquitectura.

Debe utilizarse en empresas donde es necesario consolidar datos de múltiples áreas funcionales y generar reportes corporativos completos.  
Por ejemplo: Una multinacional con sistemas ERP, CRM y operaciones de ventas en múltiples regiones.  
No debe utilizarse en entornos que requieren adaptabilidad rápida y en empresas pequeñas o medianas con recursos limitados. 

<!-- <p align="center"> <img src="./imagenes/arquitectura_CIF.png" width="550" height="350">  </p> -->
<p align="center"> <img src="https://i.ibb.co/zTdpnZ2b/arquitectura-CIF.png" width="550" height="350">  </p>

[Link Imagen](https://i.ibb.co/zTdpnZ2b/arquitectura-CIF.png)


#### **Capas De La Arquitectura CIF**   
- **Fuentes de datos** (Data Sources):  
   Algo que tienen en común todas las arquitectura es que contienen una capa de fuentes de datos (puede variar el nombre pero tienen el mismo fin) que  incluyen todos los sistemas operacionales y aplicaciones que generan datos dentro de una organización como sistemas ERP, CRM, bases de datos de transacciones, hojas de cálculo y aplicaciones de terceros.  
   Estas fuentes son heterogéneas y producen datos en diferentes formatos y estructuras.  
   El desafío principal es integrar estos datos dispares en un solo entorno centralizado para su análisis y consulta.  
   CIF permite la integración tanto de datos estructurados (bases de datos relacionales) como no estructurados (documentos, correos electrónicos).  
   Se utiliza un proceso de ETL para estandarizar estos datos y prepararlos para su almacenamiento en el EDW.  

- **Área de preparación** (Staging Area):  
   Aquí es donde los datos provenientes de las fuentes de datos son limpiados, transformados y preparados para su carga en el EDW.  
   Es una capa intermedia que asegura que los datos se estandaricen antes de su almacenamiento definitivo.  
   Como mencioné en la sección anterior [**Transformación de Datos**](#transformación-de-datos) se procesan los datos a través de:
   - **Validación**: Se verifica la calidad y completitud de los datos.
   - **Estandarización**: Diferentes formatos y tipos de datos son normalizados para asegurar la consistencia.
   - **Transformación**:  Se aplican reglas de negocio para transformar los datos en un formato que sea útil para su análisis posterior.  

   Esto garantiza que los datos lleguen limpios y consistentes al EDW minimizando errores y redundancias.

- **Enterprise Data Warehouse** (EDW):  
   Se crea el repositorio centralizado donde los datos históricos y actuales se almacenan en un formato (normalmente) normalizado en 3NF o BCNF.        
   Recordemos que los datos en el EDW son integrados, consistentes y accesibles para los sistemas de reportes.
  
> [!TIP]  
> Aunque el EDW utilice un modelo normalizado el EDW puede ser optimizado para soportar consultas OLAP complejas.  

- **Metadatos**:  
   Contienen información sobre los datos en el EDW y en las capas circundantes.  
   Ayudan a la administración del DW y facilitan la accesibilidad de la información para los usuarios.  
   Debe proveer información sobre: 
   1. **Estructura de datos**: Tablas, columnas y tipos de datos.
   2. **Reglas de transformación**: Qué reglas de negocio se aplicaron durante la transformación de los datos.
   3. **Historial de cambios**: Cuándo y cómo se modificaron los datos.  

- **Entrega de datos** (Data Delivery):   
   La capa encargada de distribuir los datos a los usuarios finales y sistemas de reporte.  
   Incluye dashboards, reportes analíticos y consultas OLAP y ad hoc que extraen datos desde el EDW.

- **Operational Data Store** (ODS):   
   Aunque no siempre es necesario se puede implementar un ODS para acceder a los datos operaciones que se actualizan en tiempo real.  
   Depende completamente de las necesidades de la empresa que implementa esta arquitectura.

#### **Fases de desarrollo en la arquitectura CIF**  
Viendo la arquitectura tenemos las siguientes fases de desarrollo:

1. Preguntas Generales.
   - ¿Cuáles son nuestros sistemas fuentes?   
      - ¿Tenemos control sobre ellos?
      - ¿Cada cuanto se actualizan los datos? 
      - ¿Qué estado tienen? 
      - ¿Hay que cambiar mucho su esquema?
      - ¿Cuanto crecen nuestros datos cada dia?
   - ¿Cuánta inversión en infraestructura tenemos?
      - ¿Que infraestructura de hardware tenemos que implementar?
         - ¿Cuántas peticiones debemos soportar?
         - ¿Cuantas replicas se necesitan para asegurar disponibilización?
         - ¿Podemos escalar cuando sea necesario?
3. Se define:
   - Herramienta de canalización .
   - Estrategias para la transformación de datos.
4. Diseño del EDW.
   - ¿Modelo a utilizar? 
      - 3NF.
      - Data Vault.
5. Diseño de Data Marts.
   - ¿Procesos de negocios?
   - ¿Granularidad?
   - ¿Dimensiones?
   - ¿Hechos?
6. Implementación del EDW y Data Marts.
7. Infraestructura de distribución de datos.
8. Cargamos los datos.

A nivel de flujo observaremos algo como lo siguiente:

```
[Sistema Fuente]
   | <- Extracción 
   |
   |-> [Transformación]
         |  <- Validación, Limpieza, Estandarización y Transformación
         |
         | -> [Almacenamiento de datos]
               | <- EDW
               | <- Metadatos 
               |        | -> Estructura, Reglas de transformación y Cambios  
               | 
               | -> [Data Marts]
               |        |
               |-----> [Acceso a los datos] 
               |        |                             
               |-----> [Entrega de datos]  
```
Podemos denominar el flujo como:
1. **Ingesta de datos** (Getting Data In): Los datos se extraen de las fuentes operacionales.
2. **Limpieza y transformación** (Cleaning and Transformation): Los datos se normalizan, limpian y transforman para garantizar su consistencia.
3. **Almacenamiento de datos** (Data Storage): Los datos se almacenan en el EDW, organizados en un modelo relacional, a menudo en tercera forma normal (3FN).
4. **Acceso a los datos** (Data Access): Los usuarios acceden a los datos a través de herramientas de consulta, informes, OLAP, o minería de datos.
5. **Entrega de datos** (Data Delivery): Los datos son presentados a los usuarios finales mediante informes o dashboards según las necesidades de negocio.

### **Multidimensional Architecture (MdA)**  
La Multidimensional Architecture (MdA) es un enfoque propuesto por Ralph Kimball donde se utiliza un modelado de tipo dimensional.   
La filosofía clave es que los datos deben ser estructurados en torno a las preguntas de negocio que los usuarios desean responder.   
Esto se logra a través de la creación de estructuras de datos dimensionales generalmente organizadas en esquemas estrella o copo de nieve donde los datos se optimizan para consultas rápidas y eficientes.    
Utiliza el enfoque Bottom Up, que como mencione, indica que los data marts serán de tipo independientes y terminarán alimentando el Data Warehouse (que puede ser -o tiende- a ser de tipo lógico, y no físico pero que igualmente puede implementarse).

La arquitectura es adecuada para empresas medianas que necesitan un análisis rápido y flexible de datos en áreas funcionales específicas (ventas, marketing, etc). Ideal cuando la rapidez en la obtención de insights es crucial.    
A diferencia de la arquitectura CIF es más sencilla de mantener debido a su enfoque en Data Marts específicos y dimensionados.     
Sin embargo, su mantenimiento a largo plazo puede complicarse cuando hay muchas dimensiones y relaciones especialmente si se necesita integrar nuevas fuentes de datos.  
También es más adaptable a cambios frecuentes pero debe tenerse en cuenta que los cambios en las dimensiones pueden requerir importantes actualizaciones en las tablas de hechos y las dimensiones relacionadas.     
Por ejemplo: si la empresa introduce una nueva estructura de ventas las dimensiones relacionadas (como regiones de ventas) tendrían que actualizarse.

Por último es más económico y menos complejo que CIF pero esto puede aumentar a medida que se integran muchos Data Marts o si las dimensiones son complicadas.

<!-- <p align="center">   <img src="./imagenes/arquitectura_MdA.png" width="550" height="350"> </p> -->
<p align="center">   <img src="https://i.ibb.co/1tfTzGbX/arquitectura-Md-A.png" width="550" height="350"> </p>

[Link Imagen](https://i.ibb.co/1tfTzGbX/arquitectura-Md-A.png)

#### **Capas De La Arquitectura MdA**   
- **Fuente de datos**:    
   Al igual que en CIF, las fuentes de datos en MdA provienen de sistemas operacionales.     
   Pero la diferencia radica en que el enfoque multidimensional se centra en extraer datos relevantes para análisis específicos descartando datos que no sean críticos para el negocio.    
   La integración de los datos se basa en las preguntas de negocio que los usuarios quieren responder.   

- **Back Room (Cuarto trasero)**:    
   Se realiza la extracción, transformación y carga (ETL) de los datos.  
   Los datos de las fuentes se integran y organizan en tablas de hechos y dimensiones.  

- **Front Room (Cuarto frontal)**:    
   Representa las herramientas de acceso y entrega de datos, tales como reportes OLAP, dashboards y consultas ad-hoc.  
   Es donde los usuarios finales interactúan con los datos organizados en cubos multidimensionales y se pueden realizar consultas rápidas y análisis interactivo.

   - **Enterprise Data Warehouse Bus Architecture**    
      Es un marco clave dentro del enfoque multidimensional.  
      Define cómo los datos se organizan, integran y distribuyen a través de una serie de estructuras comunes que permiten que los datos sean reutilizados y compartidos entre diferentes áreas del negocio.  
      La idea central es crear una estructura modular basada en Data Marts que se puedan interconectar mediante dimensiones conformadas comunes.  
      El mismo es una representación estructurada de las diferentes áreas de negocio que necesitan datos para análisis organizadas en torno a "procesos de negocio" específicos.  
      Estos procesos pueden ser ventas, compras, etc y para cada proceso de negocio se crean tablas de hechos y dimensiones que capturan datos relevantes.  
      Las dimensiones conformadas son la clave de esta arquitectura ya que permiten que los Data Marts (creados para diferentes departamentos o áreas del negocio) compartan dimensiones comunes, asegurando la consistencia de los datos en toda la organización.

      Componentes:   
      1. **Data Marts**:  
         Cada Data Mart se construye para un área específica del negocio y contiene tablas de hechos y dimensiones relevantes para esa área.   
         Los Data Marts deben compartir dimensiones conformadas.  
      2. **Dimensiones conformadas**:  
         Estas dimensiones son utilizadas en múltiples Data Marts para garantizar la consistencia y coherencia en los datos.   
         Ejemplos típicos son las dimensiones de tiempo, cliente o producto.
      3. **Tablas de Hechos**:  
         Contienen los datos cuantitativos que son el centro del análisis (ventas, transacciones, ingresos, etc).   
         Estas tablas se relacionan con las dimensiones.
      4. **Bus de Datos**:  
         Es el mecanismo que conecta los diferentes Data Marts a través de las dimensiones conformadas permitiendo la integración y compartición de datos a lo largo de diferentes procesos de negocio.  

   - **Enterprise Data Warehouse Bus Matrix**  
      Es una herramienta fundamental en la planificación de la EDW Bus Architecture.    
      Es un documento o diagrama que mapea los procesos de negocio de una organización con las dimensiones conformadas que serán compartidas entre los distintos Data Marts.     
      Este mapeo ayuda a visualizar qué áreas del negocio comparten qué datos y cómo se estructuran los datos a lo largo del almacén de datos corporativo.
      Es una tabla de dos entradas que en una dimensión incluye los procesos de negocio (ventas, inventarios, compras, etc) y en la otra dimensión las dimensiones conformadas (tiempo, producto, cliente, proveedor, etc).     
      Cada celda de la matriz indica si un proceso de negocio utiliza una dimensión específica.     
      Esto proporciona una visión clara de las interrelaciones entre las áreas de negocio y ayuda en la planificación de los Data Marts.

      La Bus Matrix garantiza que el diseño del Data Warehouse esté alineado con las necesidades del negocio y que los Data Marts compartan dimensiones de manera coherente facilitando la escalabilidad y evitando redundancias innecesarias.   

      Existen distintos tipos de bus de matrices (Bus Matrix):  

      1. **Detailed Implementation Bus Matrix**:    
         Es una versión detallada de la matriz inicial que se enfoca en la implementación técnica.    
         Se definen las tablas de hechos y dimensiones a nivel de diseño físico identificando las relaciones entre tablas, las claves y las estructuras de almacenamiento.     
         Incluye detalles técnicos como el esquema de las bases de datos y las herramientas de ETL que serán utilizadas.    
      2. **Opportunity/Stakeholder Matrix**:    
         Vincula las oportunidades de negocio y las áreas de interés de los stakeholders con los procesos de negocio y las dimensiones relevantes.    
         Es útil en la fase de análisis de requerimientos para alinear los objetivos del negocio con el diseño del Data Warehouse.     
         Muestra qué áreas del negocio pueden beneficiarse más de ciertos procesos analíticos.     
      3. **High-Level Bus Matrix**:    
         Es una versión simplificada de la matriz utilizada en las primeras etapas de diseño para identificar los procesos de negocio principales y las dimensiones conformadas más relevantes.     
         Proporciona una visión general del diseño sin entrar en los detalles técnicos.   
      
#### **Fases de desarrollo en la arquitectura MdA**
1. **ETL**: Los datos se extraen de las fuentes, se limpian y se transforman para su carga en tablas de hechos y dimensiones.    
2. **Almacenamiento de datos** (Data Storage): Los datos se almacenan en un formato dimensional organizados para consultas rápidas y análisis multidimensional.  
3. **Acceso a los datos** (Data Access): Los usuarios acceden a los datos mediante herramientas OLAP que permiten realizar análisis complejos.  
4. **Presentación de datos** (Data Presentation): Los datos son entregados a los usuarios a través de interfaces interactivas, reportes y dashboards optimizados para análisis visual y rápido.  

### **Data Vault**  
El Data Vault es un enfoque de modelado de datos orientado al almacenamiento y gestión de grandes volúmenes de datos en ambientes complejos y de rápido cambio.  
Recordemos que luego de su "actualización" en 2013 pasó a volverse más que un modelo y se constituyó como una arquitectura.  
La filosofía central de Data Vault es ofrecer un modelo flexible, escalable y auditable que permita adaptarse a cambios en las fuentes de datos sin afectar la estructura central. 

La estructura de los datos ya no pasa por formas normales o hechos y dimensiones, sino que se divide los datos en: hubs, links y satellites permitiendo así un enfoque altamente granular y adaptable. 

Esta arquitectura se utiliza en entornos donde hay alta volatilidad de datos, se requiere de flexibilidad y de preservación del historial de datos.  
Puede ser costosa inicialmente debido a la necesidad de modelar hubs, links y satélites pero el costo a largo plazo es menor debido a su capacidad para manejar cambios sin grandes modificaciones (nuevas fuentes de datos, sistemas o requisitos de negocio pueden incorporarse rápidamente sin alterar la estructura existente).   
Proporciona una funcionalidad sólida para entornos donde la auditabilidad y la historia completa de los datos son críticas.  
Es ideal para empresas con sistemas complejos que cambian rápidamente.   

Por ejemplo una institución financiera que necesita auditar el historial completo de transacciones bancarias y cambios en el tiempo.  

<!-- <p align="center">   <img src="./imagenes/arquitectura_data_vault.png" width="1000" height="400"> </p> -->
<p align="center">   <img src="https://i.ibb.co/DPpGK0rd/arquitectura-data-vault.png" width="1000" height="400"> </p>

[Link Imagen](https://i.ibb.co/DPpGK0rd/arquitectura-data-vault.png)

#### **Capas De La Arquitectura Data Vault**   
- **Área de preparación**:  
   Similar a las otras arquitecturas se extraen de las fuentes, se limpian y se preparan para su carga en el Vault aunque sigue un enfoque en la preservación del contexto y la auditabilidad.    
- **Data Vault**
   - **RAW Vault**:   
   Los datos se almacenan en su forma más cercana al origen preservando su historia y sin perder detalle.     
   Los hubs almacenan las entidades principales, los links gestionan las relaciones entre las entidades y los satellites contienen los atributos descriptivos de las entidades.

> [!NOTE]   
> Si bien utiliza la estructura Hub, Link y Satellites los datos almacenados en los mismos no son modificados.

   - **Business Vault**:   
      Usando la capa RAW los datos son refinados para un uso más directo en el análisis, es decir, son limpiados, transformados y enriquecidos con reglas de negocios. 

- **Capas De Presentación**: Ofrecen capacidades analíticas y de reporting para los usuarios finales.
   - **Data Marts**: Son las estructuras de datos que se construyen a partir del Business Vault o directamente del RAW Vault organizados en modelos dimensionales o altamente especializados para consultas de negocio específicas.

#### **Fases de desarrollo en la arquitectura Data Vault**
- **Extracción de datos** (Data Extraction): Los datos son extraídos de las fuentes operacionales y enviados al área de preparación.
- **Creación y Almacenamiento en RAW Vault** (RAW Vault Storage): Los datos son almacenados en hubs, links y satellites, preservando su historia y auditabilidad.
- **Creación y Procesamiento del Business Vault** (Business Vault Processing): Se aplican reglas de negocio para enriquecer los datos y hacerlos más accesibles para los usuarios.
- **Creación de Data Marts** (Data Marts Creation): Se construyen Data Marts a partir del Business Vault, a menudo utilizando modelado dimensional o esquemas optimizados para análisis OLAP.
- **Entrega de datos** (Data Delivery): Los datos son presentados a los usuarios finales a través de consultas específicas, dashboards y reportes.

Siguiendo estas fases se asegura la flexibilidad, capacidad de expansión y la posibilidad de auditar cualquier cambio en los datos desde su origen.    


### **Tabla comparativa entre las arquitecturas** 

| Aspecto                       | CIF                          | Arquitectura Multidimensional   | Data Vault                           |
|-------------------------------|------------------------------|---------------------------------|--------------------------------------|
| Mantenimiento                 | Alto                         | Moderado                        | Alto al inicio, menor luego          |
| Volatilidad                   | Moderada                     | Alta                            | Muy Alta                             |
| Costes de Implementación      | Alto                         | Medio                           | Medio-Alto                           |
| Funcionalidad                 | Visión corporativa unificada | Análisis departamentales rápidos| Integración y historización completa |
| Flexibilidad                  | Baja a Moderada              | Alta                            | Muy Alta                             |
| Complejidad                   | Alta                         | Moderada                        | Alta                                 |


## **Parte Práctica**
Luego de toda la sección teórica podemos ponernos manos a la obra.   
En las siguientes líneas hablaré sobre decisiones de diseño, implementaciones a nivel de servicios, modelados y arquitecturas como del gestor del proyecto para que se pueda ejecutar todo sin necesidad de tener que hacer algo más que escribir una línea de ejecución.   
También habrá ejemplos de uso para las plataformas de bases de datos Adminer y Dbeaver.  

### **Tecnologías**
Para la parte práctica del proyecto se utilizarán las siguientes tecnologías:
- **Docker** (28.2.2) : Necesario para desplegar los servicios.
- **Bash** (5.2.21) : Necesario para el gestor del proyecto. Los contenedores utilizan bash 5.2.X y no tienen problema con los scripts para el mismo.   
- **Bases de Datos**:
   - **MySQL** (8.4.3)
   - **PostgreSQL** (17.5)
   - **ClickHouse** (25.6.2.5)
- **Para gestionar las BD**
   - **Adminer** (5.3.0)
   - **DBeaver Cloud** (25.1.3)

> [!TIP]   
> Utilizo versiones exactas para evitar problemas de cambios en versiones futuras.  
> Puede observar en mis proyectos que en los Dockerfiles o en docker-compose (casi) nunca utilizo la versión "latest" de una imagen sino una versión específica.     
> Para este proyecto realmente no tiene tanto sentido pero para otros si.     
> Por ejemplo, en la idea inicial del proyecto utilice Apache NiFi 1.28 que ya no tenía algunos procesadores que utilice en la versión 1.27.    
> Si usara la imagen latest y cargara el template que tenía sentido en la versión 1.27 esta no funcionará y podría dar una mala imagen del proyecto o incluso de mi perfil técnico.   

El proyecto fue probado en Ubuntu 24.04.3 y en Windows 10 a través de WSL 2.   
Mi sistema cuenta con 32GB de RAM DDR4 y procesador i5 7400.  
Asumo que con 8GB de RAM no debería tener problema de correr los 5 servicios a la vez.  
Si su procesador es un poco lento podría modificar el gestor del proyecto y subir aquellos lugares que contiene un comando "sleep" unos 10 o 15 segundos más.

#### **Decisiones Tecnologicas y De Diseño**
Cuando empecé a idear y diseñar el proyecto la primera opción (y más lógica) fue realizar la arquitectura completa de procesamiento, almacenamiento y visualización.  
La idea era que todas las capas de bases de datos recibieran cargas incrementales (y completa si se deseaba) y fueran canalizadas por Apache NiFi.  
El flujo general sería el siguiente:
1. Descargar los datos del sistema fuente.
   <!-- <p align="center"> <img src="./imagenes/flujo_descargar_sistema_fuente_nifi.png" width="auto" height="auto">  </p> -->
   <p align="center"> <img src="https://i.ibb.co/vxDMjhLc/flujo-descargar-sistema-fuente-nifi.png" width="auto" height="auto">  </p>

   [Link Imagen](https://i.ibb.co/vxDMjhLc/flujo-descargar-sistema-fuente-nifi.png)
2. Aplicar Atributos necesarios a cada FlowFile: nombre de tabla/s de destino, tipo de carga (completa/incremental), sistema fuente, etc.
   <!-- <p align="center"> <img src="./imagenes/aplicando_propiedades_sistema_fuente_nifi.png" width="auto" height="auto">  </p> -->
   <p align="center"> <img src="https://i.ibb.co/6c8XWHMn/aplicando-propiedades-sistema-fuente-nifi.png" width="auto" height="auto">  </p>

   [Link Imagen](https://i.ibb.co/6c8XWHMn/aplicando-propiedades-sistema-fuente-nifi.png)

> [!NOTE]      
> Notar que se utilizan grupos para modularizar cada flujo.    
> En este caso estamos procesando el grupo de sistema fuente en su grupo MySQL.

3. Canalizar estos archivos a MinIO (servicio de buckets tipo Amazon S3 que permite almacenamiento local) a un bucket denominado "Raw_Data".
   <!-- <p align="center"> <img src="./imagenes/ejemplo_bucket_cif_raw_data_minio.png" width="auto" height="auto">  </p> -->
   <p align="center"> <img src="https://i.ibb.co/LdNZ2q4p/ejemplo-bucket-cif-raw-data-minio.png" width="auto" height="auto">  </p>

   [Link Imagen](https://i.ibb.co/LdNZ2q4p/ejemplo-bucket-cif-raw-data-minio.png)
4. Procesar los dataset (podría usarse los scripts python, nifi, etc).
5. Almacenar los Dataset procesados en un bucket llamado "transformed_data".
   <!-- <p align="center"> <img src="./imagenes/ejemplo_csv_transformados_para_cargar_bucket_cif_edw_minio.png" width="auto" height="auto">  </p> -->
   <p align="center"> <img src="https://i.ibb.co/vvLmF6mm/ejemplo-csv-transformados-para-cargar-bucket-cif-edw-minio.png" width="auto" height="auto">  </p>

   [Link Imagen](https://i.ibb.co/vvLmF6mm/ejemplo-csv-transformados-para-cargar-bucket-cif-edw-minio.png)
6. Una vez detectado que hay nueva información (usando el procesador ListS3, por ejemplo) canalizar la carga a la respectiva base de datos (capa EDW o Data Mart según el enfoque de construcción de cada arquitectura).
   <!-- <p align="center"> <img src="./imagenes/ejemplo_flujo_segun_tipo_carga_nifi.png" width="auto" height="auto">  </p> -->
   <p align="center"> <img src="https://i.ibb.co/wFLqG14r/ejemplo-flujo-segun-tipo-carga-nifi.png" width="auto" height="auto">  </p>

   [Link Imagen](https://i.ibb.co/wFLqG14r/ejemplo-flujo-segun-tipo-carga-nifi.png)

> [!NOTE]    
> En este punto entra la importancia del punto 2.  
> Según el valor del atributo se enruta a un grupo especificado, por ejemplo, no es lo mismo una carga completa que una carga incremental donde hay pasos extras e incluso puede descartarse los datos a insertar.  

Se debe tener ciertas consideraciones según el enfoque de carga, por ejemplo:
- **Carga Completa**:  
   Dado que el EDW de una arquitectura CIF usa un modelo 3NF donde la integridad referencial es imprescindible es más fácil deshabilitar temporalmente la misma como también el autoincremento (las carga completa ya viene con su ID definido) para eso se debe cambiar la variable session_replication_role (PostgreSQL) a réplica y luego de la carga a default.   
   <!-- <p align="center"> <img src="./imagenes/ejemplo_carga_completa_cif_edw_apache_nifi.png" width="auto" height="auto">  </p> -->
   <p align="center"> <img src="https://i.ibb.co/DPhdCTWd/ejemplo-carga-completa-cif-edw-apache-nifi.png" width="auto" height="auto">  </p>

   [Link Imagen](https://i.ibb.co/DPhdCTWd/ejemplo-carga-completa-cif-edw-apache-nifi.png)

- **Carga Incremental**:  
   Cuando se detecta que un registro ya existe debe calcularse el valor hash de los atributos cambiantes y verificar si el hash definido para ese registro es distinto en la base de datos.  
   Si son distintos significa que el nuevo registro tiene uno o nuevos valores y debe actualizarse.  
   Caso contrario se debe descartar (va directamente a un funnel con un TTL de pocos segundos para que se elimine el registro).  
   El valor hash a calcular es una función creada en la base de datos que es idéntica a la utilizada para calcular el hash en el proceso ETL.

> [!NOTE]   
> En los dos tipos de carga debe tenerse en cuenta que:  
> (1)   
> Las arquitecturas cuentan para cada capa (EDW/Data Marts) con tablas historicas, de metadata, SCD, etc y deben tenerse en cuenta a la hora de insertar, actualizar o eliminar datos.    
> Toda información debe almacenarse.     
> (2)   
> El orden de carga es importante (aunque se deshabilite la integridad referencial).

El proyecto avanzo bastante por esa dirección pero me di cuenta que estaba siendo redundante con otros proyectos:
1. **Capa ETL**: Ya realice dos proyecto donde se realiza todo el procesamiento de dataset de forma completa y es cargada a un Almacén de datos (dimensional).
2. **Capa de Visualización**: Nuevamente, en estos dos proyecto se realizo una capa de visualización usando Apache Superset.
3. **Canalización con Apache NiFi**:    
   Si bien tendría sus modificaciones no quería realizar nuevamente una idea "parecida".  
   Lo único en lo que hubiera diferido seria que en este proyecto se manejan carga incrementales a través de NiFi (se verifica si ya existe el registro y luego calcular el hash para ver si hubo cambios, según el modelo se tiene los campos HashVal y HashDiff con SHA256 calculado) y según como sea necesario actualizar los datos o descartarlos.  

Por último quería evitar que se perdiera el punto central del proyecto: 
- El diseño y implementación de las distintas arquitecturas a través de los modelados correspondientes:  
 El proyecto hubiera sido un gran proyecto pero demasiado grande por lo que me pareció que lo mejor sería usar otro/s proyectos como parte necesaria para este.

Dado todo esto opte eliminar:
- **Capa de Canalización de datos** (Apache NiFi).
   <!-- <p align="center"> <img src="./imagenes/ejemplo_flujo_cif_edw_apache_nifi.png" width="auto" height="auto">  </p> -->
   <p align="center"> <img src="https://i.ibb.co/fVndSQtL/ejemplo-flujo-cif-edw-apache-nifi.png" width="auto" height="auto">  </p>

   [Link Imagen](https://i.ibb.co/fVndSQtL/ejemplo-flujo-cif-edw-apache-nifi.png)
- **Capa de Transformación de datos**: Que realmente no es "eliminada", se utiliza la capa de procesamiento y transformación de otro proyecto.   
- **Capa de almacenamiento de área de preparación** (MinIO).
   <!-- <p align="center"> <img src="./imagenes/ejemplo_minio_inicio_sesion.png" width="auto" height="auto">  </p> -->
   <p align="center"> <img src="https://i.ibb.co/KZQZ4HF/ejemplo-minio-inicio-sesion.png" width="auto" height="auto">  </p>

   [Link Imagen](https://i.ibb.co/KZQZ4HF/ejemplo-minio-inicio-sesion.png)
   <!-- <p align="center"> <img src="./imagenes/ejemplo_buckets_minio.png" width="auto" height="auto">  </p> -->
   <p align="center"> <img src="https://i.ibb.co/gMqjdPjr/ejemplo-buckets-minio.png" width="auto" height="auto">  </p>

   [Link Imagen](https://i.ibb.co/gMqjdPjr/ejemplo-buckets-minio.png)

- **Capa de visualización** (Apache Superset).

> [!TIP]   
> Las capa de canalización, transformación y visualización pueden extrapolarse de los proyectos:
> - Plataforma de Datos Empresarial: Pipeline E2E, ETL Vectorizado, Orquestación Airflow, DW Dimensional y BI
> - Enterprise Data Factory: ETL Automatizado Y Análisis Dimensional

Mantuve las decisiones de bases de datos: 
- **MySQL** para el sistema fuente (los datos totalmente crudo).
   - La decisión fue fácil MySQL es un SGDB sencillo y liviano de tipo OLTP.   
     Funciona perfectamente como base de datos operativa.   
- **PostgreSQL** para modelar los EDW de las arquitecturas CIF y Data Vault. 
   - La decisión radica en su modelo transaccional ACID y su robustez en integridad referencial, es flexible y muy estable. Por último es open-source.  
   A nivel de candidato estaba MSSQL (Express) pero ya fue utilizada en los proyectos mencionados.    
- **ClickHouse** para modelar las capas de Data Marts de todas las arquitecturas. ClickHouse es una base de datos OLAP de tipo columnar.
   - Opciones Candidatas:
      - **DuckDB**:  
      Base de datos embebida de único nodo sin concurrencia para uso local (tipo Sqlite pero OLAP y columnar).  
      La descarté dado que si bien para la cantidad de datos que maneja el proyecto y el tamaño de la misma no tiene sentido en una arquitectura de análisis "real" usar este tipo (no es un servidor).    
      - **Apache Druid**:  
      Fue realmente mi primera idea pero es muchísimo más pesado que ClickHouse y hay que hacer algunas configuraciones extras sumado a que se debe iniciar una cierta cantidad de nodos para que funcione bien. En todos mis proyectos intento que se puedan realizar la parte práctica de la forma más simple para los casos de usos definidos y esperados. Por último es más común encontrar entornos que utilizan ClickHouse que Apache Druid. 

> [!NOTE]  
> Si bien para la implementación de Almacenes de Datos hubiera sido más eficiente realizarlo en algún servicio cloud siempre realizo mis proyecto en imágenes docker gratuitas (oficiales o creadas propias a través de los binarios oficiales).    
> Esto es útil en dos partes:   
> 1) Evitar configuración de credenciales para ejecutar el proyecto.
> 2) Evitar posibles gastos de almacenamiento, ejecución, etc.   
> 3) Cualquiera puede ejecutarlos gracias a Docker.   

Una vez definida las tecnologías queda la decisión del por que de las dos plataformas de gestión de bases de datos.  
Para revisar todas las bases de datos e interactuar con las mismas DBeaver Cloud es suficiente pero es un poco más "compleja" de interactuar que Adminer.   
Visualmente también puede parecer algo compleja, se podría decir que hay mucha información en pantalla.  
Su ventaja radica en que se puede manejar múltiples bases de datos desde la misma WebUI sin necesidad de estar abriendo y/o cerrando conexiones (o pestañas con conexiones a otras bases de datos). Es rápido, potente y muy completo.  
Por otro lado Adminer es visualmente simple, práctico y liviano pero no puede gestionar la base de datos de ClickHouse (solo puede gestionar MySQL, PostgreSQL, SQL Server y Oracle DB) limitando bastante las opciones.   
Crear una conexión solo se necesita elegir el tipo de base de datos a conectarse, el nombre de host y las credenciales de inicio de sesión.  

> [!NOTE]   
> Si bien entregar un entorno completamente automatizado es una de las características de mis proyectos no pude automatizar las conexiones para cada base de datos.   
> Se deberá configurar cada conexión al momento de utilizarse.   
> Estos detalles son explicados en la sección ["Conectarse usando las plataformas de base de datos"](#conectarse-usando-las-plataformas-de-base-de-datos)

> [!TIP]   
> Otra característica de mis proyectos es que no solo me interesa llegar a candidatos tecnicos si no a cualquier que este interesado en este mundo como también poder ser un "intento de ayuda".   
> Para mi es importante que cualquier pueda ejecutar los proyectos sin gastos y de una forma "simple" y automatizada, sin complicaciones.  
> Muchos de los proyectos que realice fue porque quería aprender y no había realmente proyectó completos de utilidad que explicaran cada parte de lo realizado, no eran simples y incluso no eran técnicos, solo un conjunto de archivos con un conjunto de órdenes de ejecución en el README.md.   
> No estoy de acuerdo con esa metodología así fue como nacieron estos proyectos y el porque tienden a "ser más largos" que los proyectos promedios en la red.

### **Estructura De Carpetas Del Proyecto**
``` python
.
├── data # Carpeta que contiene los datos del proyecto
│   ├── datasets
│   │   ├── sistema_fuente_mysql # Dataset para MySQL
│   │   └── transformed_data # Dataset transformados
│   │       ├── Data_Marts 
│   │       │   ├── CIF_y_Data_Vault # Comparten los mismos Data Marts
│   │       │   │   ├── Dimensiones
│   │       │   │   └── Hechos
│   │       │   └── MdA
│   │       │       ├── Dimensiones
│   │       │       └── Hechos
│   │       └── EDW
│   │           ├── CIF
│   │           │   ├── Auditoria
│   │           │   ├── Cargas_Incrementales
│   │           │   ├── Catalogos
│   │           │   ├── Entidades_Debiles
│   │           │   ├── Entidades_Fuertes
│   │           │   ├── Hechos
│   │           │   ├── Relaciones
│   │           │   └── SubClases
│   │           └── DV
│   │               ├── RAW_LAYER # Capa RAW
│   │               │    ├── Hubs
│   │               │    ├── Links
│   │               │    └── Satelites
│   │               └── BUSINESS_LAYER # Capa Business
│   │                    ├── Hubs
│   │                    ├── Links
│   │                    └── Satelites
│   └── services # Se almacena todo lo necesario para cada servicio
│       ├── clickhouse
│       │   └── scripts # Carpeta que contiene scripts.
│       ├── mysql
│       │   ├── conf # Contiene archivos de configuración necesarios
│       │   └── scripts
│       │       ├── bash
│       │       └── sql
│       └── postgresql
│           └── scripts
│               ├── bash
│               └── sql
│                   └── docker-entry # Carpeta con script a iniciarse al momento de ejecutar por primera vez el contenedor
│                       ├── data_vault # Para Data Vault
│                       └── edw # Para EDW de CIF
├── dockerfiles # Contiene los DockerFile para construir cada servicio
│   ├── clickhouse
│   ├── mysql
│   └── postgres
│       ├── data_vault # Para Data Vault
│       └── edw # Para CIF
├── Documentacion # Contiene la documentación para la capa de análisis (Data Marts) y EDW. Son archivos MarkDown.
│   ├── CIF
│   ├── Data Vault
│   └── MdA
├── imagenes # Contiene las imágenes usadas en el README
├── docker-compose.yml # Define la creación de los servicios
├── conf.dat # Archivo que solo contiene un flag de si el proyecto ya fue instalado.
└── gestor_proyecto.sh # Script gestor del proyecto
```

### **Credenciales Del Proyecto**
En caso que necesite verificar o interactuar con alguno de los servicios se deja una lista de todas las credenciales necesarias:  
- **MySQL**:
   - usuario: **root** , contraseña: **Mysql_p4ssw0rd2024** , Privilegios: Todos.
- **PostgreSQL**: (para ambos contenedores: "postgres_edw" y "postgres_dv") 
   - usuario: **postgres** , contraseña: **p4ssw0rdPostgres**. Privilegios: Todos.
   - usuario: **nifi** , contraseña: **Postgresql_p4ssw0rd_n1f1!** Privilegios: Conexión, consulta e inserción tablas EDW.
   - usuario: **visualizacion** , contraseña: **visualizacion_p4ssw0rd!** Privilegios: Conexión y consulta tablas EDW.
- **ClickHouse** (para cualquiera de las 3 bases de datos):    
   - usuario: **clickhouse** , contraseña: **Cl1ckH0use.PWD** Privilegios: Todos.
   - usuario: **nifi** , contraseña: **Clickhouse_p4ssw0rd_n1f1!** Privilegios: Conexión, consulta e inserción tablas EDW.
   - usuario: **visualizacion** , contraseña: **visualizacion_p4ssw0rd!** Privilegios: Conexión y consulta de tablas EDW.

### **Gestor Del Proyecto**
Como todos los proyectos previstos se realiza un script encargado de gestionar el mismo.   
Se encuentra realizado en bash.   

Es importante que utilice el gestor y no realice la ejecución del proyecto manualmente.    
El gestor se encarga de cargar correctamente el sistema fuente en mysql, caso contrario, debe tener en cuenta algunos detalles que puede visualizar en el script gestor en la función "_iniciar_contenedor".   

> [!TIP]  
> La decisión de utilizar bash está basada en la experiencia con otros proyectos armando distintos caso de usos de gestores.  
> A lo largo de todos los proyectos tuve varios casos de usos como:
> - Gestionar solo comandos bash.
> - Gestionar archivos de configuración sumado a puntos de control.
> - Gestores dinámicos para escalamiento de nodos.
> - Creación y Restauración de backups.
> - Gestionar objetos y cache.
> - Gestionar comando Bash junto a necesidades provistas solo por un lenguaje (como Python).
> 
> Dado que no hay que hacer nada "especial" no tiene sentido realizarlo en Python.   
> > [!NOTE]   
> > Hablo de Python o Bash porque en un ecosistema unix (aunque utilices Windows, todos los proyectos requieren que utilices WSL) son los lenguajes predeterminados que vienen con el sistema.  
> > De esta forma se resuelve un problema sin tener que instalar y configurar mas cosas.  
> > Pero la elección del lenguaje de scripting o programación depende del o los casos de usos.
>
> Por ejemplo, en el proyecto "Sistemas de Replicación MySQL Enterprise: Alta Disponibilidad, Escritura y Automatización Avanzada" utilice Bash junto a un archivo de configuración llamado "conf.dat".  
> Este proceso fue tedioso, complejo y generando "muchas líneas" de código.    
> Al final de ese proyecto se llega a la conclusión de que fue totalmente innecesario. Se pudo haber simplificado usando Py+Sqlite3.  
> Pero ¿por qué utilice esa estrategia? bueno, esa decisión se basaba en que ya lo había utilizado en el proyecto de migración a un ecosistema hadoop ("Infraestructura Big Data: Cluster Hadoop & Estrategías De Migración Multi-Herramienta") el mismo también tenia un archivo de configuración pero el caso de uso era mas simple.  
> El primer proyecto mencionado gestiona la creacion y eliminacion del proyecto de forma coherente (no lo construye si ya fue creado y no lo desinstala si no fue creado), backups, escala nodos, gestiona las distintas topologías, niveles de sincronización entre otros detalles, en ejecución gestiona los nodos, etc.    
> El segundo además de las gestiones de crear, iniciar, etc, simplemente gestiona flags como: si el proyecto había sido creado, eliminado, nombres de servicios, que servicios ya habían generado la migración, datos de rutas de interés, etc.       
> Por ejemplo este segundo proyecto no gestiona dinámicamente los nodos, había que configurarlo a mano simplificando mucho el desarrollo del gestor (de aca nace el porque quise implementar el escalado dinámico en la replicación).     
> 
> Dicho todo esto, no tiene sentido usar otra cosa que no sea bash para este caso de uso.  

La ubicación se encuentra en la carpeta raíz del proyecto bajo el nombre "gestor_proyecto.sh".  
> [!NOTE]   
> El gestor utiliza el archivo de configuración "conf.dat" que simplemente contiene una propiedad llamada "INSTALADO"
> Si lo abre podra ver que tiene solo dos opciones: 
> - INSTALADO=0 # (todavía no se construyeron los servicios a través del gestor)
> - INSTALADO=1 # (se construyeron los servicios)

Antes de utilizarlo debe darle permisos de ejecución a través de la terminal:
``` bash
  $ cd $UBICACION_RAIZ_DEL_PROYECTO # Debe estar en la carpeta raíz del proyecto.
  $ chmod +x gestor_proyecto.sh
```

> [!NOTE]  
> El símbolo $ debe ignorarse. Es una forma de explicitar que es un comando que debe aplicarse a la terminal.

El script permite:
- Instalar el proyecto.
- Iniciar uno o todos los servicios.
   <!-- <p align="center"> <img src="./imagenes/ejemplo_inicio_servicio_gestor_proyecto.png" width="auto" height="auto"> </p> -->
   <p align="center"> <img src="https://i.ibb.co/dsHXHk3B/ejemplo-inicio-servicio-gestor-proyecto.png" width="auto" height="auto"> </p>

   [Link Imagen](https://i.ibb.co/dsHXHk3B/ejemplo-inicio-servicio-gestor-proyecto.png)

- Apagar uno o todos los servicios.
   <!-- <p align="center"> <img src="./imagenes/ejemplo_apagar_servicio_gestor_proyecto.png" width="auto" height="auto"> </p> -->
   <p align="center"> <img src="https://i.ibb.co/CK3ShGHB/ejemplo-apagar-servicio-gestor-proyecto.png" width="auto" height="auto"> </p>

   [Link Imagen](https://i.ibb.co/CK3ShGHB/ejemplo-apagar-servicio-gestor-proyecto.png)

- Desinstalar el proyecto (elimina todos los volúmenes).
- Ver URL de las WebUI (adminer y Dbeaver Cloud).
   <!-- <p align="center"> <img src="./imagenes/ejemplo_url_web_ui_gestor_proyecto.png" width="auto" height="auto"> </p> -->
   <p align="center"> <img src="https://i.ibb.co/KpNNJfyX/ejemplo-url-web-ui-gestor-proyecto.png" width="auto" height="auto"> </p>

   [Link Imagen](https://i.ibb.co/KpNNJfyX/ejemplo-url-web-ui-gestor-proyecto.png)

- Ver información de los contenedores (nombre, puertos, credenciales, etc).
   <!-- <p align="center"> <img src="./imagenes/ejemplo_info_contenedores_gestor_proyecto.png" width="auto" height="auto"> </p> -->
   <p align="center"> <img src="https://i.ibb.co/sJ6xz8nL/ejemplo-info-contenedores-gestor-proyecto.png" width="auto" height="auto"> </p>

   [Link Imagen](https://i.ibb.co/sJ6xz8nL/ejemplo-info-contenedores-gestor-proyecto.png)

Ejemplos de uso (ejecutando desde la raíz del proyecto):
``` bash
   # Muestra la ayuda.
   $ ./gestor_proyecto.sh
   $ ./gestor_proyecto.sh ayuda

   # Instala el proyecto pero no inicia ningún servicio.
   $ ./gestor_proyecto.sh instalar

   # Instala el proyecto e inicia todos los servicios.
   $ ./gestor_proyecto.sh instalar_iniciar

   # Inicia un servicio específico.
   $ ./gestor_proyecto.sh iniciar_servicio clickhouse

   # Inicia todos los servicios.
   $ ./gestor_proyecto.sh iniciar_servicio ALL

   # Apaga un servicio específico.
   $ ./gestor_proyecto.sh apagar_servicio postgres_edw

   # Apaga todos los servicios.
   $ ./gestor_proyecto.sh apagar_servicio ALL

   # Desinstala el proyecto completamente (junto a cualquier dato y almacenamiento).
   $ ./gestor_proyecto.sh desinstalar

   # Muestra la URLs para Adminer & Dbeaver Cloud.
   $ ./gestor_proyecto.sh ver_urls_webui

   # Muestra la información de los contenedores.
   $ ./gestor_proyecto.sh ver_info_contenedores
```

> [!TIP]  
> Los nombre clave de los servicios para utilizar las funciones de iniciar o apagar son:
> - **mysql**: Sistema fuente.
> - **clickhouse**: Data marts.
> - **postgres_edw**: EDW de la arquitectura CIF.
> - **postgres_dv**: EDW de la arquitectura Data Vault.
> - **adminer**: Plataforma para gestionar las base de datos. (Excepto ClickHouse)
> - **dbeaver**: Plataforma para gestionar la base de datos.
> - **ALL**: Palabra clave para establecer todos los servicios mencionados.

### **Conectarse usando las plataformas de base de datos**
#### **Adminer**
Para ingresar a adminer diríjase a: http://localhost:10002/ o http://<tu_ip_local>:10002/.   
> [!TIP]  
> Recuerde que puede obtener la URL a través del gestor. Ejecute en la raíz del proyecto:   
> ./gestor_proyecto.sh ver_urls_webui   
> 
> Si desea obtener su ip local de forma manual debe ejecutar el siguiente comando en la terminal:    
> hostname -I | awk '{print $1}'  

Al iniciar se encontrará con el siguiente login:
<!-- <p align="center"> <img src="./imagenes/login_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/9Hyp9Shq/login-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/9Hyp9Shq/login-adminer.png)

- **Motor**: Puede elegir a que tipo de motor conectarse (SQL Server, MySQL, Oracle DB o PostgreSQL).
- **Servidor**: Debe escribir el nombre de host (definido en docker-compose.yml).
- **Usuario**: Ingrese el usuario de la base de datos.
- **Contraseña**: Ingrese la contraseña del usuario.
- **Base de Datos**: Nombre de la base de datos a conectarse. Es opcional.

Por ejemplo, supongamos que se quiere conectar a MySQL:  
Los valores a ingresar son (ignorar las comillas dobles):
- **Motor**: "MySQL/MariaDB"
- **Servidor**: "mysql" 
- **Usuario**: "root"
- **Contraseña**: "Mysql_p4ssw0rd2024"
- **Base de Datos**: "" (vacío para este ejemplo pero puede ingresar directamente a la db "sistema_fuente")
<!-- <p align="center"> <img src="./imagenes/ejemplo_conexion_mysql_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/jPRTzkWT/ejemplo-conexion-mysql-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/jPRTzkWT/ejemplo-conexion-mysql-adminer.png)

Haga clic en Login y si escribió bien todas las credenciales se actualizará la página mostrando:
<!-- <p align="center"> <img src="./imagenes/ejemplo_conexion_exitosa_mysql_adminer.png.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/SwzPmtW9/ejemplo-conexion-exitosa-mysql-adminer-png.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/SwzPmtW9/ejemplo-conexion-exitosa-mysql-adminer-png.png)

Ahora si hace clic en "sistema_fuente" observará lo siguiente:
<!-- <p align="center"> <img src="./imagenes/ejemplo_mysql_sistema_fuente_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/v4c6x13Q/ejemplo-mysql-sistema-fuente-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/v4c6x13Q/ejemplo-mysql-sistema-fuente-adminer.png)

Si desea ver los registros de la base de datos simplemente haga clic en "Registros" (a la izquierda) de la tabla a inspeccionar.   
Por ejemplo, imaginemos que queremos observar los registros de la tabla "tbl_producto":  
<!-- <p align="center"> <img src="./imagenes/ejemplo_mysql_tabla_producto_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/WNnJvn1V/ejemplo-mysql-tabla-producto-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/WNnJvn1V/ejemplo-mysql-tabla-producto-adminer.png)

Si desea modificar un registro en particular haga clic en "modificar" para editar cualquier atributo, por ejemplo observará algo como esto:  
<!-- <p align="center"> <img src="./imagenes/ejemplo_mysql_modificando_registro_producto_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/1fYMZnCq/ejemplo-mysql-modificando-registro-producto-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/1fYMZnCq/ejemplo-mysql-modificando-registro-producto-adminer.png)
En el recuadro de texto puede cambiar el valor actual por uno que desee y luego puede persistir este cambio tras hacer clic en "Guardar".   

También puede ordenar o aplicar una condición haciendo clic en las opciones "Condición" o "Ordenar" (respectivamente) y luego hacer clic en el recuadro "Acción" para iniciar la búsqueda.
<!-- <p align="center"> <img src="./imagenes/ejemplo_mysql_ordenar_producto_por_nombre_desc_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/Y4jbxDhb/ejemplo-mysql-ordenar-producto-por-nombre-desc-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/Y4jbxDhb/ejemplo-mysql-ordenar-producto-por-nombre-desc-adminer.png)

Por último puede escribir sus propias queries.  
En el menú de la izquierda simplemente debe hacer clic en "Comando SQL" y se abrirá una nueva pestaña con un lienzo blanco para escribir sus propias queries.
<!-- <p align="center"> <img src="./imagenes/ejemplo_escribir_querys_personalizadas_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/7tnyBsk8/ejemplo-escribir-querys-personalizadas-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/7tnyBsk8/ejemplo-escribir-querys-personalizadas-adminer.png)

De forma análoga se realiza lo mismo en cualquier otra de las bases de datos. 

#### **DBeaver Cloud**
Para ingresar a adminer diríjase a: http://localhost:8147/ o http://<tu_ip_local>:8147/.   

Al iniciar se encontrará con el siguiente login:
<!-- <p align="center"> <img src="./imagenes/ejemplo_dbeaver_clod_inicio.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/vxgh8sj9/ejemplo-dbeaver-clod-inicio.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/vxgh8sj9/ejemplo-dbeaver-clod-inicio.png)

Deberá crear un usuario para interactuar con la plataforma.
Por ejemplo yo utilice las credenciales:
- **user**: administrador
- **password**: CloudBeaver1

Si al crear el usuario el sistema no gestionó el inicio sesión de forma automática debe hacerlo para crear/gestionar las conexiones.  
Diríjase a la esquina superior derecha y haga clic en el símbolo de engranaje y luego en login.  
Ingrese las credenciales.

Para crear una conexión a una base de datos debe hacer clic en el menú izquierdo con el símbolo de base de datos con un "+" en su parte inferior.  
En ese momento se le abrirá la siguiente pestaña:  
<!-- <p align="center"> <img src="./imagenes/ejemplo_crear_conexion_dbeaver.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/5XSdYN1Y/ejemplo-crear-conexion-dbeaver.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/5XSdYN1Y/ejemplo-crear-conexion-dbeaver.png)

Elija el tipo de base de datos para crear una conexión, para este ejemplo usaremos ClickHouse.
<!-- <p align="center"> <img src="./imagenes/ejemplo_crear_conexion_clickhouse_dbeaver.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/fVg4kR2S/ejemplo-crear-conexion-clickhouse-dbeaver.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/fVg4kR2S/ejemplo-crear-conexion-clickhouse-dbeaver.png)

Haga clic en el servicio y se le abrirá la pestaña de conexión con ClickHouse
<!-- <p align="center"> <img src="./imagenes/ejemplo_crear_conexion_clickhouse_credenciales_dbeaver.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/M5M8xpPY/ejemplo-crear-conexion-clickhouse-credenciales-dbeaver.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/M5M8xpPY/ejemplo-crear-conexion-clickhouse-credenciales-dbeaver.png)

Deberá proveer por lo menos los siguientes datos (ignorar las comillas dobles):
- **Host**: "clickhouse"
- **Port**: "8123"
- **Authentication**
   - **user**: "clickhouse"
   - **password**: "Cl1ckH0use.PWD"

> [!TIP]  
> Por practicidad habilite el guardado de la credencial.

Puede testear la conexión antes de crear la conexión o crearla directamente.  
Al crearla observará en el menú izquierdo la creación de la conexión a ClickHouse.

<!-- <p align="center"> <img src="./imagenes/creacion_exitosa_conexion_dbeaver.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/Fq5HKsDZ/creacion-exitosa-conexion-dbeaver.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/Fq5HKsDZ/creacion-exitosa-conexion-dbeaver.png)
<p align="center"><em>De la misma forma también cree la conexión a postgreSQL (con sus respectivos datos).</em></p>

Para ver los esquemas de la base de datos haga doble clic en el servicio y clic en "Schema" para observar las distintas bases de datos creadas.
<!-- <p align="center"> <img src="./imagenes/ejemplo_ver_esquemas_clickhouse_dbeaver.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/v4M5qcSG/ejemplo-ver-esquemas-clickhouse-dbeaver.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/v4M5qcSG/ejemplo-ver-esquemas-clickhouse-dbeaver.png)

Ingrese a cualquier base de datos y observe las tablas.  
Debería ver las tablas cargadas.
<!-- <p align="center"> <img src="./imagenes/ejemplo_tablas_bd_datamarts_cif_dbeaver.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/zTxQvLYB/ejemplo-tablas-bd-datamarts-cif-dbeaver.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/zTxQvLYB/ejemplo-tablas-bd-datamarts-cif-dbeaver.png)

> [!TIP]  
> Para refrescar los datos simplemente debe apoyar el mouse sobre el nombre de la tabla o base de datos y verá que a la derecha aparecen tres barras horizontales.  
> Al hacer clic en la misma verá la opción de "Refresh" (junto a otras opciones).
<!-- > <p align="center"> <img src="./imagenes/ejemplo_refrescar_tabla_dbeaver.png" width="auto" height="auto"> </p> -->
> <p align="center"> <img src="https://i.ibb.co/spfrb9cH/ejemplo-refrescar-tabla-dbeaver.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/spfrb9cH/ejemplo-refrescar-tabla-dbeaver.png)

Para escribir queries especificas puede hacer clic como en la imagen anterior en alguna tabla específica o puede hacer clic derecho en la conexión (menú izquierdo) y verá que se abre una pestaña con distintas opciones. Hacer clic en "SQL Editor" y se abrirá una pestaña.
<!-- <p align="center"> <img src="./imagenes/ejemplo_abrir_editor_sql_dbeaver.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/kswRMD8c/ejemplo-abrir-editor-sql-dbeaver.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/kswRMD8c/ejemplo-abrir-editor-sql-dbeaver.png)

> [!TIP]  
> Para ejecutar un conjunto de consultas debe hacer clic en el tercer símbolo con el nombre "Execute SQL Script" caso contrario solo ejecutará una única sentencia.  
> También puede usar la combinación ALT+X para realizar lo mismo.
> Si solo desea realizar una única consulta simplemente haga clic en el primer símbolo o utilice la combinación CTRL+ENTER.

Por ejemplo, si desea ver la dimensión: "dim_producto_motherboard" de la base de datos "datamart_cif" vería lo siguiente:
<!-- <p align="center"> <img src="./imagenes/ejemplo_realizar_consulta_dbeaver.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/XrhRSQPp/ejemplo-realizar-consulta-dbeaver.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/XrhRSQPp/ejemplo-realizar-consulta-dbeaver.png)

### **Documentación De Cada Arquitectura**
En la carpeta /Documentación se encontrará con la documentación de cada arquitectura en la carpeta con el nombre de la misma.    
En total hay 5 archivos Markdown. 
- /Documentacion
   - CIF
      - Documentacion_EDW.md
      - Documentacion de Data Marts.md
   - MdA
      - Documentacion de Data Marts.md
   - DV
      - Documentacion Data Vault.md
      - Documentacion de Data Marts.md

Cada uno explica todo lo necesario de cada base de datos.  

Por ejemplo encontrará apartados como:
- **Nomenclaturas utilizadas en la misma**
- **Tablas**
   - **Nombre de la Tabla**
      - **Tipo Tabla**
      - **Descripción**
      - **Esquema**
- **Funciones**
- **Usuarios**
- **Vistas**

<p align="center"><em>Ejemplo parcial de tabla de contenido de /Documentacion/MdA/Documentacion de Data Marts.md</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_tabla_contenido_documentacion_datamarts_mda.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/JWkzgWjr/ejemplo-tabla-contenido-documentacion-datamarts-mda.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/JWkzgWjr/ejemplo-tabla-contenido-documentacion-datamarts-mda.png)

---
<p align="center"><em>Ejemplo parcial de documentación de tabla satelites /Documentacion/Data Vault/Documentacion Data Vault.md</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_documentacion_tablas_satelite_data_vault.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/TxWfPrDT/ejemplo-documentacion-tablas-satelite-data-vault.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/TxWfPrDT/ejemplo-documentacion-tablas-satelite-data-vault.png)
<p align="center"><em>Notar que se menciona el tipo de dato y se hace una breve descripción.</em></p>

> [!NOTE]  
> Hay ciertas columnas que se ignoran a la hora de detallar el esquema para evitar redundancia de nombres.    
> Eso se explica en "Esquema" -> "Para Tablas" donde se detalla el formato de explicación y cualquier detalle a tener en cuenta.  

## **Automatización: Docker & Bash**
El proyecto solo debe ser lanzado con un simple comando a través del gestor, una vez ejecutado, docker y algunos scripts se encargaran de realizar todos los procesos necesarios.  

Por ejemplo, empezando con docker, el archivo docker-compose.yml y los Dockerfile definidos para cada servicio permiten configurar cada imagen de acuerdo a las necesidades del proyecto.    

En docker-compose.yml utilizamos la estrategia de almacenar los scripts DDL y BASH en la carpeta docker-entrypoint-initdb.d de cada servicio de almacenamiento.  
De esta forma, cuando se ejecuta por primera vez el contendor ejecutará los scripts que hacen lo siguientes:
1. Proceso DDL.
2. Iniciar carga de tablas basados en los CSV. Estos pueden ser a través de scripts SQL o BASH, según que sea más fácil.    

A diferencia de otros proyectos donde utilizamos cierto patrón arquitectónico, como por ejemplo la arquitectura en capa, la definición de redes es la misma para todos los servicios.   
En un caso de uso real seguramente o quisieramos que la base de datos de la arquitectura Data Vault se pueda comunicar con la arquitectura CIF pero sería innecesario para nuestro caso de uso limitar las redes. Simple es mejor.   
Todas las bases de datos utilizarán un volumen gestionado por docker.

Por otro lado, los Dockerfiles definen la versión, crean carpetas y cargan los archivos necesarios, a la vez que definen permisos de ejecución.  

Por último existen ciertos scripts bash para automatizar la carga de las tablas, por ejemplo en:
- **MySQL**: Se contiene dos scripts:
   - **gestionar_mysql.sh**:    
      Gestiona casos de usos del contenedor, para nuestro caso, solo ejecuta la carga del sistema fuente y almacena la información en el archivo de configuración propio del contenedor (conf.dat, puede ver la base RAW del mismo en /data/services/mysql/conf/conf.dat).   
   - **cargar_dataset_a_sistema_fuente.sh**:      
      Se encarga de cargar cada tabla con su correspondiente dataset teniendo en cuenta la definición del esquema del mismo.      

> [!NOTE]   
> Estos scripts a diferencia del DDL no son almacenados en /docker-entrypoint-initdb.d.    
> Esto se debe a como funciona internamente MySQL, por eso, utilice el gestor del proyecto para que se cargue el sistema fuente correctamente.  
> Lea la explicación en formato de comentarios en el script "gestor_proyecto.sh".  

- **ClickHouse**: Contiene un único script:    
   - **01-cargar_tablas.sh**:   
      Se encarga de cargar las tablas una vez que se ejecutó correctamente el DDL de las 3 bases de datos.   
      Este es almacenado en "docker-entrypoint-initdb.d" para que se ejecute la primera vez que se inicia el contenedor.   

## **Dataset Para El Proyecto**
Se cuenta con 12 archivos CSV:

1. **Canal_venta.csv**: Información de los canales de venta.
   - **IdCanal**: Contiene el ID principal de cada canal. Se espera un número entero. 
   - **Descripcion**: Contiene la descripción del tipo de canal. Por ejemplo: "Online", "Presencial", "Telefónico". Se espera una cadena.

2. **Clientes.csv**: Información de clientes como localidad, edad y dirección.
   - **ID**: Contiene el ID principal de cada cliente.
   - **Provincia**: Contiene la provincia del cliente. Se espera una cadena.
   - **Nombre_y_Apellido**: Contiene el nombre y apellido de cliente.  Se espera una cadena.
   - **Domicilio**: Contiene el domicilio del cliente. Se espera una cadena.
   - **Edad**: Contiene la edad del cliente. Se espera un entero.
   - **Localidad**: Contiene la localidad del cliente. Se espera una cadena.
   - **X**: Contiene la latitud del cliente (el X es un nombre que se le puso no hace referencia a la posición de una recta). Se espera una cadena.
   - **Y**: Contiene la longitud del cliente (el Y es un nombre que se le puso no hace referencia a la posición de una recta). Se espera una cadena.
   - **col10**: No contiene valores. 

3. **Compra.csv**: Detalles de cada compra realizada en cada proveedor, incluyendo producto, cantidad, proveedor y precio.
   - **IdCompra**: Contiene el ID de referencia a cada compra. Se espera un número entero.
   - **Fecha**: Contiene la fecha de cada Compra en un formato 'MM/DD/AA' (MDA). Se espera una cadena.
   - **Fecha_Año**: Contiene el año de la compra. Se espera un número entero.
   - **Fecha_Mes**: Contiene el mes de la compra. Se espera un número entero. 
   - **Fecha_Periodo**: Contiene el periodo de la compra en el formato AAAAMM. Se espera una cadena.
   - **IdProducto**: Contiene el ID del producto comprado. Se espera un número entero.
   - **Cantidad**: Contiene la cantidad del producto comprado. Se espera una cantidad.
   - **Precio**: Contiene el precio del producto. Se espera un valor real.
   - **IdProveedor**: Contiene el ID del proveedor al que se realizo la compra. Se espera una número entero.

4. **Empleado.csv**: Datos de empleados, incluyendo cargo, sector y salario.
   - **ID_empleado**: Contiene el ID de referencia a un empleado. Se espera un número entero.
   - **Apellido**: Contiene el apellido del empleado. Se espera una cadena.
   - **Nombre**: Contiene el nombre del empleado. Se espera una cadena.
   - **Sucursal**: Contiene el nombre de la sucursal del empleado. Se espera una cadena.
   - **Sector**: Contiene el sector del empleado. Se espera una cadena.
   - **Cargo**: Contiene el cargo del empleado. Se espera una cadena.
   - **Salario**: Contiene el salario del empleado. Se espera un real.

5. **Gasto.csv**: Gastos de cada sucursal, con tipo de gasto, monto y fecha.
   - **IdGasto**: Contiene el ID de referencia a un gasto. Se espera un número entero.
   - **IdSucursal**: Contiene la ID de la sucursal que realizo el gasto. Se espera un número entero.
   - **IdTipoGasto**: Contiene el ID del tipo de gasto que se realizó. Se espera un número entero.
   - **Fecha**: Contiene la fecha en la que se realizó el gasto. Tiene un formato 'AA-MM-DD' (AMD). Se espera una cadena.
   - **Monto**: Contiene el monto gastado. Se espera un real.

6. **Producto.csv**: Información de productos, incluyendo precio y tipo.
   - **IdProducto**: Contiene el ID de referencia a un producto. Se espera un número entero.
   - **Producto**: Contiene el nombre del producto. Se espera una cadena.
   - **Precio**: Contiene el precio del producto. Se espera un valor real.
   - **IdTipoProducto**: Contiene el ID de referencia del tipo de producto. Se espera un número entero.

7. **Proveedor.csv**: Datos de los proveedores como nombre y ubicación.  
   - **IDProveedor**: Contiene el ID de referencia a un proveedor. Se espera un número entero.
   - **Nombre**: Contiene el nombre del proveedor. Se espera una cadena.
   - **Address**: Contiene la dirección del proveedor. Se espera una cadena.
   - **City**: Contiene la ciudad del proveedor. Se espera una cadena.
   - **State**: Contiene la provincia del proveedor. Se espera una cadena.
   - **Country**: Contiene el país de proveedor. Se espera una cadena.
   - **departamen**: Contiene el departamento/partido del proveedor. Se espera una cadena.

8. **Sucursal.csv**: Información sobre cada sucursal de la empresa.  
   - **ID**: Contiene el ID de referencia a una sucursal. Se espera un número entero.
   - **Sucursal**: Contiene el nombre de la sucursal. Puede haber más de una misma sucursal con un nombre pero es diferenciado con un número. Se espera una cadena.
   - **Direccion**: Contiene la dirección de la sucursal. Se espera una cadena.
   - **Localidad**: Contiene la localidad de la sucursal. Se espera una cadena.
   - **Provincia**: Contiene la provincia de la sucursal. Se espera una cadena.
   - **Latitud**: Contiene la latitud de la sucursal. Se espera una cadena.
   - **Longitud**: Contiene la longitud de la sucursal. Se espera una cadena.

9. **Tipo_Producto.csv**: Tipo de cada producto.  
      - **IdTipoProducto**: Contiene el ID de referencia a un tipo de producto. Se espera un número entero.
      - **TipoProducto**: Contiene la descripción del Tipo de producto (por ejemplo: "Audio", "Bases", "Estucheria", etc). Se espera una cadena.

10. **TipoGasto.csv**: Tipos de gastos y montos aproximados.  
      - **IdTipoGasto**: Contiene el ID de referencia al tipo de gasto. Se espera un número entero.
      - **Descripcion**: Contiene la descripción del tipo de gasto. Se espera una cadena.
      - **Monto_Aproximado**: Contiene un monto aproximado del tipo de gasto. Se espera un número entero.

11. **Ventas.csv**: Ventas con información detallada de productos, precios y sucursales.  
      - **IdVenta**: Contiene el ID de referencia a una venta. Se espera un número entero.
      - **Fecha**: Contiene la fecha de venta. Contiene un formato 'AAAA-MM-DD' (AMD). Se espera una cadena.
      - **Fecha_Entrega**: Contiene la fecha de entrega. Contiene un formato 'AAAA-MM-DD' (AMD). Se espera una cadena.
      - **IdCanal**: Contiene el ID del canal de venta por el que se realizó.
      - **IdCliente**: Contiene el ID del cliente al que se realizó la venta.
      - **IdSucursal**: Contiene el ID de la sucursal que realizó la venta.
      - **IdEmpleado**: Contiene el ID del empleado que realizó la venta.
      - **IdProducto**: Contiene el ID del producto que se vendió.
      - **Precio**: Contiene el precio del producto vendido.
      - **Cantidad**: Contiene la cantidad vendida del producto. Se espera un número entero.

12. **dataset_geografia_argentina.csv**: Información de todas las localidades junto a partidos, nombre de municipio (y tambien según INDEC) y provincia.
   - **Municipio**: Contiene el municipio. Se espera una cadena.
   - **MunicipioIndec**: Contiene el nombre de municipio según el indec. Se espera una cadena.
   - **Provincia**: Contiene la provincia. Se espera una cadena.
   - **Localidad**: Contiene la localidad. Se espera una cadena.
   - **Partido**: Contiene el partido. Se espera una cadena.
   - **IdProvincia**: Contiene el id de la provincia. Se espera un entero.
   - **IdPartido**: Contiene el id del partido. Se espera un entero.
   - **IdMunicipio**: Contiene el id de municipio. Se espera un entero.
   - **IdMunicipioIndec**: Contiene el id de municipio para la versión INDEC. Se espera un entero.
   - **IdLocalidad**: Contiene el id localidad. Se espera un entero.

Estos Dataset serán cargados al sistema fuente (MySQL) sin ninguna limpieza, es decir, contendrán errores, datos faltantes, error de formato y estándares.   
Estos archivos se encuentran en "./data/datasets/sistema_fuente_mysql/".

> [!TIP]  
> Nuevamente, recomiendo leer el proyecto "Plataforma de Datos Empresarial: Pipeline E2E, ETL Vectorizado, Orquestación Airflow, DW Dimensional y BI" para entender todo el proceso de transformación y curado de datos.   
> Inicialmente puede saltar la parte de diseño y modelado del almacenamiento y volver aquí.  
> El almacén de datos del proyecto mencionado es una versión simplificada y con algunos errores conceptuales, invito a volver al proyecto una vez leído y comprendido este para observar los errores y aplicar mejoras posibles.   

## **Resumen de Capa de Procesamiento**
Para entender un poco como se trabajaron los datos del sistema fuente me parece una buena idea comentar un pequeño resumen.  

Algunos de los Problemas Resueltos son:    
- Normalización de formatos inconsistentes y aplicación de estándares.
    - Ejemplo:
        - **Fechas:** Formato uniforme AAAA-MM-DD con desnormalización en día, mes, año, período, semana, trimestre y feriados.
        - **Texto:** Formato Title Case para descripciones.
        - **Sucursales:** Estructura consistente (nombre + número identificador).
        - **Nombres:** Separación en máximo 3 nombres y 3 apellidos según normativa argentina.
        - **Productos:** Descomposición en marca, modelo y componentes.
- Corrección de errores de inserción y valores corruptos
- Eliminación de duplicados directos e identificación de no directos
    - **Duplicados Directos**: Registro completo duplicado.
    - **Duplicados No Directos**: Registros con distinto valor de identificación pero que sin duda hacen referencia a la misma entidad.
- Manejo de valores faltantes y outliers
- Eliminación de columnas innecesarias
- Traducción y renombrado de columnas

- Enriquecimiento de datos:
- Con datos derivados 
    - Grupos Etarios.
    - Mayoría de edad.
    - Tipos de sociedad.
    - Cálculo de totales transaccionales (precio * cantidad)
- Identificación y marcado de registros inválidos/descarte
- Preservación de valores erróneos originales para trazabilidad
    - ID inválidos
        - No son enteros
        - Era duplicado no directo
        - Otra razón.  

Al final de la capa de procesamiento (python orquestado a través de Apache Airflow) se obtiene: datos limpios, consistentes y enriquecidos listos para análisis, con estructura dimensional y hechos transaccionales normalizados.

Luego simplemente utilice estos datos para realizar la transformación al tipo de modelo esperado (normalizado, data vault o dimensional).   
Además, antes de iniciar el proceso de resolución para cada capa de cada arquitectura se ultimaron algunos detalles que no fueron detectado como:
- Estandarización de ciertos nombres de localidades.
- Ciertos registros erróneos de ventas.
- Errores en algunos productos.

De esta forma se evita volver a realizar ciertas soluciones de forma redundante y alargar este proyecto.  

## **Desarrollo De Las Arquitectura**
Antes de empezar con el diseño, desarrollo e implementación de cada arquitectura quiero mencionar algunos detalles generales.  
Primero, recuerde que se contiene las definiciones DDL para cada base de datos en su correspondiente carpeta: data/services/{nombre_bd}/scripts/sql/00-*.sql

> [!TIP]   
> Todos los scripts DDL empezarán con "00-" ya que docker-entrypoint-initdb.d se maneja por orden alfabético.      
> Al ser el primer script que quiero que se ejecute se utiliza ese patrón.   

Segundo, todos los sistemas de almacenamiento contarán con:
- **Historización**:    
   Cualquier cambio en los datos debe poder detectarse y obtenerse fácilmente.   
   La estrategia puede ser a través de tablas, SCD o cualquier tipo que pueda manejar cambios.  
- **Soporte para Carga Incremental**:   
   Todas las capas de almacenamiento deben ser capaces de soportar cargas incrementales como completas.   
   Se utilizará una estrategia de cálculo hash para los atributos cambiantes de aquellas entidades de interés.   
   Como los datos inicialmente son transformados en python, se utilizará la librería hashlib junto al algoritmo SHA256:
   ``` python
   def generar_clave_hash(atributo: str, nombre_estructura: str) -> str:
      '''Genera hash SHA256 para un atributo.'''
      cadena = f'{nombre_estructura.upper()}|{str(atributo).strip()}'
      return hashlib.sha256(cadena.encode('utf-8')).hexdigest()

   generar_clave_hash(1, 'MatiasAlvarezDE') # '41012b908738e423ebd35e30d91bb5152353aba9752f18d85f19141ad8d8d7a2'
   ```

   De forma análoga se proveerá la misma función para obtener exactamente el mismo valor en los SGBD.
   - **Postgres**
      ``` sql
      CREATE OR REPLACE FUNCTION fn_generar_clave_hash(atributo TEXT, nombre_tabla TEXT)
      RETURNS TEXT AS $$
      DECLARE
         cadena TEXT;
      BEGIN
         cadena := UPPER(nombre_tabla) || '|' || TRIM(atributo);
         RETURN encode(digest(cadena, 'sha256'), 'hex');
      END;
      $$ LANGUAGE plpgsql;
      ``` 

   - **ClickHouse**
      ``` sql
      CREATE FUNCTION IF NOT EXISTS fn_generar_clave_hash AS (atributo, nombre_tabla) -> 
         lower(hex(SHA256(concat(upper(nombre_tabla), '|', trimBoth(atributo)))));
      ``` 

   De esta forma, no importa en que parte haga el control o cálculo hash siempre se obtendrá el mismo.    

   Según el tipo de arquitectura usare dos nombres distintos para referenciar el hash:
   - **HashVal**: En Data Marts y EDW de la arquitectura CIF.
   - **HashDiff**: En EDW de la arquitectura Data Vault.

   Por último, veamos un ejemplo de uso en un flujo real de una carga incremental:   
   Imagine que se consume un registro de un broker de mensajería como Kafka o RabbitMQ.  
   Realizando el proceso previo de carga se determina que ya se contiene la información de esa entidad almacenada (por su clave natural) por lo que se debe:
   1. **Obtener Hash**: De los atributos descriptivos cambiantes.
      - Se consulta a la base de datos a través de la función fn_generar_clave_hash con los atributos concatenados (previamente obtuvimos y concatenamos los valores).    
        Imaginemos: 
         - **Entidad**: cliente
         - **Tabla**: sat_cliente_detalle
         - **Tupla** Conteniente: ('Matías Alvarez', 27, 'Una Dirección N')
         - Aplicamos la función : **fn_generar_clave_hash('Matías Alvarez|27|Una Dirección N', 'SAT_CLIENTE_DETALLE')**
            - **Obtenemos** : "47012b908738e423ebd35e30d91bb5152353aba9752f18d85f19141ad8d8d7a2" # NOTA: Hash creado para el ejemplo.  
   2. **Verificar**: si es distinto al ya existente.
      - Para los casos:
         - **Afirmativos**: Se enruta al siguiente procesador que se encargará de actualizar (debe tenerse en cuenta el almacenamiento en tablas históricas, SDC, etc).
         - **Negativos**: Se descarta a través de un funnel.

   De esta forma podemos gestionar cualquier carga.

### **Corporate Information Factory (CIF)**
El diseño para esta arquitectura utiliza las siguiente capas:
1. **Fuentes de Datos**:  
Nuestro modelo utilizará MySQL como única fuente de datos pero en un entorno real se tendría múltiples fuentes (por lo menos unas 15) que podrían ser APIs, otras bases de datos como sistemas CRMs, ERPs, logs, etc
2. **Área de Preparación**:  
Los datos se almacenarán en MinIO donde serían procesados, validados, transformados (estandarizados, limpiados, arreglados, entre otras cosas) y divididos (por ejemplo, un producto como placa madre tiene sus propias tablas con sus propias características) utilizando Python 3 (Pandas aunque para este proyecto sería más correcto usar PySpark) y Apache Airflow (para facilitar la ejecucion de las tareas de transformación, que sería mas sencillo que utilizar procesadores de NiFi para ejecutar los scripts). Una vez terminado este proceso se almacenaría en otra área de MinIO (otro bucket, por ejemplo "transformed_data").
3. **Enterprise Data Warehouse (EDW)**:  
A través de NiFi se seguiría el flujo a su correspondiente tabla en el EDW diseñada con un modelo normalizado en tercera forma normal (3FN).   
A su vez también se almacenaría la información en las tablas históricas y de metadatos.

> [!NOTE]    
> Si bien en el proyecto no utilice un servicio de metadata (por ejemplo Apache Atlas) decidí utilizar documentación basada en markdown.    
> Es una forma simple y liviana de resolver este caso de uso.    
> En un esquema empresarial debe utilizarse un servicio como el nombrado o cualquier otro que cumpla esta funcionalidad.  

4. **Data Marts**:  
Una vez almacenada la información en el EDW el paso siguiente es verificar si los datos son necesarios en algún Data Mart.   
En caso afirmativo se canaliza la información a la/s respectiva tabla/s de dimensión y/o hecho.     
Recordar que los Data Marts estan diseñado con un modelo dimensional en ClickHouse.    

5. **Visualización**:  
Por último la capa de visualización se encargaría de visualizar los datos a través de dashboard, consultas ad-hoc y cualquier necesidad analítica y de visualización. Se propone Apache Superset ya que es un servicio que utilice en varios proyectos y es relativamente sencillo y fácil de gestionar.    
Puede utilizarse cualquier otro incluso lo más probable es que haya un conjunto de servicios como Power BI, Tableau, etc para alimentar esta capa.

<p align="center"><em>Flujo de sucesos en la arquitectura CIF diseñada</em></p>
<!-- <p align="center"> <img src="./imagenes/diagrama_arquitectura_CIF.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/QF2sJrT9/diagrama-arquitectura-CIF.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/QF2sJrT9/diagrama-arquitectura-CIF.png)

Como se puede observar en el flujo se siguen los pasos establecidos por Inmon:
```
   Ingesta de datos -> Limpieza y transformación -> Almacenamiento de datos -> Acceso a los datos -> Entrega de datos
```
#### **EDW CIF**
El diseño del data warehouse empresarial sigue estrictamente los principios de Bill Inmon, implementando un modelo relacional normalizado (mínimo en 3NF) como base.  
Recordemos que este enfoque garantiza eliminar las redundancia de datos haciendo que cada uno se almacene una única vez, tener una alta integridad referencial al crear relaciones bien definidas entre las entidades, permitir adaptar las estructuras a nuevos requisitos flexibilizando cualquier tipo de cambio y tener datos altamente consistentes debido a la alta calidad de los datos.

Para cada tabla del sistema fuente se aplicó el proceso de normalización:
- **Primera Forma Normal** (1NF):
   - Eliminación de grupos repetitivos.
   - Atributos atómicos.
   - Claves primarias definidas para todas las tablas.

- **Segunda Forma Normal** (2NF):
   - Eliminación de dependencias parciales.
   - Separación de atributos que dependían parcialmente de claves compuestas.

- **Tercera Forma Normal** (3NF):
   - Eliminación de dependencias transitivas.
   - Creación de tablas de catálogo para dominios repetitivos.
   - Establecimiento de relaciones apropiadas mediante claves foráneas.

> [!NOTE]  
> Una de las desventajas del modelo normalizado es la cantidad de tablas que se generan cuando se alcana la 3FN.  
> Por ejemplo, nuestro sistema fuente tiene 12 tablas y el EDW tiene más de 70 tablas (aunque algunas son de metadata, histórica, para procesos etl, etc).  
> Además, no olvidemos que si bien se puede analizar las tablas el proceso de análisis de grandes cantidades de datos es muchísimo más lenta dado a que debe unirse varias tablas para obtener los datos completos y/o desnormalizados.

### **Estructura del EDW**   
Para modelar las tablas categorice las distintas entidades en las siguientes categorias:
- **Entidades Fuertes**: Entidades principales del negocio con identidad propia.
- **Entidades Débiles**: Entidades que dependen de otras para existir.
- **Hechos**: Eventos transaccionales medibles del negocio.
- **Jerárquicas / Sub Clases**: Especializaciones de entidades con atributos específicos.
- **Catálogos**: Tablas de dominio con valores predefinidos.
- **Relaciones/Puente**: Tablas para relaciones muchos-a-muchos.
- **Auditoría**: Tablas para control y calidad de datos.
- **Histórica**: Tablas para trazabilidad temporal.
- **Otras**:
   - **Soporte Cargas**: Tablas para gestión de ETL y de cargas incrementales.

La nomenclaturas utilizadas para el EDW es la siguiente:
- **Tablas**
   - **Entidades Fuertes**: Nombre simple en singular (por ejemplo: cliente, producto).
   - **Hechos**: Prefijo "hecho_"{nombre} (por ejemplo: hecho_venta).
   - **Subclases**: Prefijo de entidad_padre_{especialización} (por ejemplo: producto_motherboard).
   - **Catálogos**: Prefijo "tipo_"{dominio} (por ejemplo: tipo_producto).
   - **Relaciones**: Prefijo "relacion_"{entidad-rel1_entidad-rel2_...} (por ejemplo: relacion_producto_color).
   - **Auditoría**: Prefijo "auditoria_"{nombre} (por ejemplo: auditoria_correccion_ids).
   - **Históricas**: Prefijo "historico_"{nombre} (por ejemplo: historico_cambios)
- **Objetos de Base de Datos**
   - **Triggers**: Prefijo "trg_{nombre}".
   - **Vistas**: Prefijo "vw_{nombre}".
   - **Funciones**: Prefijo "fn_{nombre}".
   - **Procedimientos Almacenados**: Prefijo "sp_{nombre}".
   - **Índices**: Prefijo "idx_{nombre}".
   - **Restricciones**: Prefijo "chk_{nombre}".

El orden de creación de estas tablas es la siguiente: 
- **Catálogo**
- **Entidades Fuertes**
- **Entidad Débil**
- **Tablas de Hechos**
- **Subclases de Producto**
- **Tablas de Relación**
- **Auditoría**
- **Historica**

> [!TIP]   
> Este orden solo tiene sentido con los datos totalmente transformados, limpiados y formateados.  

Las tablas creadas para cada grupo son las siguientes:  

- **Entidades Fuertes**: Entidades principales del negocio con identidad propia.
   - **Cliente**: Información básica de clientes con datos personales y estado de actividad.
   - **Producto**: Maestro de productos con precios, categorías y estado de descarte.
   - **Sucursal**: Información de sucursales físicas o virtuales de la empresa.
   - **Empleado**: Datos de empleados incluyendo rol, sector y estado laboral.
   - **Proveedor**: Proveedores de productos o servicios con tipo de sociedad.

- **Entidades Débiles**: Entidades que dependen de otras para existir.
   - **ubicacion_entidad**: Ubicaciones geográficas exactas de distintas entidades (clientes, proveedores, etc).

- **Hechos**: Eventos transaccionales medibles del negocio.
   - **Venta**: Registra transacciones de ventas con información completa de cada operación.
   - **Compra**: Registra compras a proveedores con detalles de productos y precios.
   - **Gasto**: Gastos operativos de la empresa por sucursal y tipo.

- **Subclases**: Especializaciones de productos con atributos específicos.
   - **producto_motherboards**: Especificaciones técnicas de placas madre.
   - **producto_fuente_de_poder**: Fuentes de alimentación con características eléctricas.
   - **producto_memoria**: Memorias RAM, USB o tarjetas SD con tipo y capacidad.
   - **producto_disco_duro**: Discos duros HDD/SSD con especificaciones técnicas.
   - **producto_lector_optico**: Lectores/grabadores de CD/DVD/Blu-ray.
   - **producto_impresoras**: Impresoras con tipo, color y capacidades.
   - **producto_impresora_insumos**: Cartuchos, tóners y otros insumos para impresoras.
   - **producto_gabinete**: Gabinetes para PC con formato y características.
   - **producto_transporte**: Mochilas y accesorios de transporte para dispositivos.
   - **producto_protector**: Fundas y protectores para dispositivos electrónicos.
   - **producto_apoya_muñeca**: Componentes ergonómicos para apoyo de muñecas.
   - **producto_limpieza**: Productos para limpieza de dispositivos electrónicos.
   - **producto_pad**: Alfombrillas para mouse (mouse pads) con características.
   - **producto_parlante**: Parlantes y altavoces con conectividad y características.
   - **producto_soporte**: Soportes para notebooks, tablets y otros dispositivos.
   - **producto_generico**: Productos misceláneos como candados, luces LED, precintos.
   - **producto_bases**: Bases ajustables para notebooks y otros dispositivos.

- **Catálogos**: Tablas de dominio con valores predefinidos.
   - **Independientes**:
      - **tipo_producto**: Clasificación general de productos por categorías.
      - **tipo_marca**: Marcas de productos electrónicos y accesorios.
      - **tipo_color**: Colores estandarizados para productos.
      - **tipo_sociedad_empresa**: Tipos jurídicos de empresas (SA, SRL, etc).
      - **tipo_cargo_empleado**: Cargos laborales dentro de la empresa.
      - **tipo_gasto**: Clasificación de tipos de gastos operativos.
      - **tipo_canal_venta**: Canales de venta (online, presencial, telefónico).
      - **tipo_modelo_base**: Modelos base de productos (H110M, Copyfax, etc).

   - **Geográficos**:
      - **tipo_provincia**: Divisiones administrativas de nivel provincial.
      - **tipo_partido**: Divisiones administrativas intermedias entre provincia y municipio.
      - **tipo_municipio**: Unidades administrativas locales dentro de partidos.
      - **tipo_municipio_indec**: Categorías del INDEC para agrupamiento estadístico.
      - **tipo_localidad**: Unidades administrativas locales dentro de municipios.

   - **Técnicos**:
      - **tipo_componente**: Categorías que se desprenden de los tipos de productos.
      - **tipo_almacenamiento**: Tipos de dispositivos de almacenamiento.
      - **tipo_formato_gabinetes**: Formatos físicos de gabinetes para PC.
      - **tipo_socket**: Tipos de sockets para placas madre.
      - **tipo_chipset**: Chipsets para placas madre.
      - **tipo_dispositivo_informatico**: Dispositivos compatibles con accesorios.
      - **tipo_estandar**: Estándares técnicos (DDR4, USB 3.0, SATA, etc).

   - **Especializados**:
      - **tipo_impresoras**: Tecnologías de impresión (láser, inyección, etc).
      - **tipo_certificacion_80_plus**: Certificaciones de eficiencia para fuentes de poder.
      - **tipo_velocidad_ram**: Velocidades estándar para memorias RAM.
      - **tipo_bolsos**: Clasificación de tipos de bolsos/mochilas.
      - **tipo_protector**: Tipos de protectores/fundas para dispositivos.
      - **tipo_grabacion_disco_optico**: Formatos de grabación de discos ópticos.
      - **tipo_escritura_disco_optico**: Capacidad de grabación para discos ópticos.
      - **tipo_disco_optico**: Tipos de discos ópticos compatibles.
      - **tipo_variante_modelo**: Versiones o variantes de modelos base.
      - **tipo_modelos_gpu**: Modelos específicos de tarjetas gráficas.
      - **tipo_sector_empleado**: Áreas de trabajo en la empresa.
      - **tipo_velocidad_escritura_lector_optico**: Velocidades de grabación para lectores ópticos.

   - **Con dependencias**:
      - **tipo_fecha**: Dimensión de tiempo con atributos calendario.
      - **tipo_onboard**: GPUs integradas en placas madre con sus modelos.
      - **tipo_familia_graficos**: Familias de GPU (Radeon, GeForce, etc).

- **Relaciones/Puente**: Tablas para relaciones muchos-a-muchos.
   - **relacion_producto_color**: Relaciona productos con sus colores disponibles.
   - **relacion_producto_marca_modelo**: Relaciona marcas y modelos a productos.
   - **relacion_modelo_variante**: Define modelos base y sus variantes.
   - **relacion_lector_optico_caracteristica_rw**: Formatos soportados por lectores ópticos.
   - **relacion_conjunto_producto**: Productos que vienen incluidos en conjuntos.
   - **relacion_memoria_velocidad**: Velocidades compatibles por tipo de memoria (ram).
   - **relacion_gpu_modelo_familia**: Vincula modelos de GPU con familias y marcas.

- **Auditoría**: Tablas para control y calidad de datos.
   - **auditoria_correccion_ids**: Rastrea cambios en IDs por duplicados o correcciones.
   - **auditoria_relacion_correlaciones**: Registra relaciones no estandarizadas detectadas.
   - **auditoria_control_calidad**: Registra eventos de calidad de datos durante ETL.

- **Histórica**: Tablas para trazabilidad temporal.
   - **historico_cambios**: Permite trazabilidad completa de cambios en registros.

- **Soporte Cargas**: Tablas para gestión de ETL.
   - **control_cargas**: Controla las cargas realizadas para evitar reprocesos.
   - **dependencias_carga**: Garantiza el orden correcto de carga entre tablas.

Las distintas tablas se modelan ciertos atributos de utilidad como:
- **Metadata**: (Todas las tablas)
   - **Sistema_Fuente**: Describe de qué sistema fuente vienen los datos. Para nuestro caso siempre será MySQL.   
   - **FechaCreacion**: Describe cuando se creó el registro.   
- **Control De Cambios**: (Algunas, solo aquellas que pueden cambiar sus valores)
   - **FechaModificacion**: Describe si fue modificado. NULL significa que no.
   - **Vigente**: Describe si es la versión actual/última.
- **Carga Incremental**: (Entidades fuerte y de hechos)
   - **HashVal**: Almacena el hash del registro (basado en sus atributos cambiantes) para facilitar la carga incremental.

> [!TIP]  
> Lea la documentación orientada a EDW para entender cada tabla desde una descripcion detallada como su esquema.   
> La última sección denominada "Consultar Datos Desnormalizados" provee una explicación de como interactuar para obtener toda la información que necesite.

<p align="center"><em>Ejemplo Parcial desde Adminer de la tabla "producto_motherboards"</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_edw_cif_producto_motherboard.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/v60tYqfn/ejemplo-edw-cif-producto-motherboard.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/v60tYqfn/ejemplo-edw-cif-producto-motherboard.png)

La documentación provee todas las formas de interactuar y unir las tablas, por ejemplos sobre placa madres:  
<!-- <p align="center"> <img src="./imagenes/ejemplo_explicacion_consulta_desnormalizada_producto_motherboards.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/21Lv8Zpd/ejemplo-explicacion-consulta-desnormalizada-producto-motherboards.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/21Lv8Zpd/ejemplo-explicacion-consulta-desnormalizada-producto-motherboards.png)

## **Diseño EDW CIF**
La estrategia de transformación empieza observando los esquema y valores del sistema fuente para así poder empezar todo el proceso de normalización a través de las distintas formas normales.    

> [!NOTE]  
> Si bien trate de ser consistente existirán tablas en 3NF y otras con BCNF (que técnicamente es "plus" a la 3NF).     
> En algunos casos muy concretos puede estar en formas superiores (dado por la naturaleza del tipo de entidad, por ejemplo, así como una tabla en 1NF que no tiene dependencias parciales se convierte en 2NF sin buscarlo).   

Para empezar veamos la construcción de los catálogo de la entidad producto.   
Recordemos que el esquema del sistema fuente es:   
```
 - Producto(IdProducto, Producto, Precio, IdTipoProducto)
 - Tipo_Producto(IdTipoProducto, TipoProducto)
```

Con una primera vista podemos observar los distintos valores de "Producto" se puede separar en partes como:
- Componente (que se convierte en el catálogo **tipo_componente**)
- Marca (**tipo_marca**)
- Modelo (**tipo_modelo_base**)
- Color (**tipo_color**)

Luego, según avanzamos en los distintos productos nos encontraremos con partes técnicas o especializaciones:
Por dar algunos ejemplos, tendremos tablas catálogos como:
- **tipo_almacenamiento**
- **tipo_formato_gabinetes**
- **tipo_dispositivo_informatico**
- **tipo_estandar**

De esta forma, se empieza la creación de cada catálogo.  

En la próxima sección se explicará en forma general cómo se llevaron (y cómo se pueden llevar) a cabo estas estrategias de descomposición de datos para todas las entidades.

#### **Estrategia De Descomposición De Datos**   
Dado que estamos desarrollando un almacén de datos corporativo deberemos unificar toda la información que utilice la empresa.   
Como todos los sistemas (de procesamiento, almacenamiento, visualización, etc) se alimentarán del EDW es una buena idea que la información esté completa aunque haya información "de más" de los que proveen los datos.   

> [!TIP]   
> Si observa algunas imágenes de ejemplo anteriores observará que se establece una cantidad considerable de detalles adicionales a los distintos productos.  
> Personalmente hubiera agregado más productos (en la tabla producto) con el fin de evitar problemas de integridad a futuro pero por un tema de simplicidad simplemente extenderé aquellas que ya existen.
>   
> Estas estrategias no solo se limitan a productos, pueden extrapolarse a cualquier tipo de entidad o necesidad que se tenga.     
> Ejemplifico más con ella porque me parece que se entenderá mejor, pero ejemplificare con varias entidades para globalizar cualquier explicación.

Para garantizar una cantidad de detalles de utilidad se deben utilizar distintas estrategias.   
Siempre con el "punto de mira" puesto en la eficiencia, velocidad de procesamiento, robustez, seguridad, económicos, infraestructura, entre otros.

Para empezar, demos un vistazo a la tabla producto en el sistema fuente:  
<!-- <p align="center"> <img src="./imagenes/ejemplo_mysql_tabla_producto_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/WNnJvn1V/ejemplo-mysql-tabla-producto-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/WNnJvn1V/ejemplo-mysql-tabla-producto-adminer.png)

Podemos observar cómo se estructura los producto iniciales basado en el atributo "Producto".   
Notaremos que "así tal cual" no son de utilidad, hay mucha redundancia, falta de estandarización y formato.

Antes de empezar todo el proceso de esta sección los datos deben ser procesados, limpiados, transformados, estandarizados, formateados, desnormalizados, etc.   
Aquí es donde entra el proyecto "Plataforma de Datos Empresarial: Pipeline E2E, ETL Vectorizado, Orquestación Airflow, DW Dimensional y BI" que aplicaría la capa ETL a todo nuestro sistema fuente.     

Ahora la transformación de producto posee ciertos campos de utilidad que fueron desnormalizados, como por ejemplo: "Componente", "Marca", "Modelo", etc.  
Esto se obtuvo usando una lógica simple: Los productos siguen el orden general de: [Componente] + [Marca] + [Modelo]  

Por ejemplo: "Mot Asrock H110m-Hds S1151 S/Vga" a través del algoritmo es desarmado como:  
``` python
{
   "Componente" : "Motherboard", 
   "Marca" : "Asrock", 
   "Modelo" : "H110m-Hds S1151 S/Vga",
   ...
}
```
Para el caso de "Hd 4tb W.Digital Purple Sata3 64mb" obtendriamos lo siguiente:
``` python
{  
   "Componente" : "HDD", 
   "Marca" : "Western Digital", 
   "Modelo" : "Purple",
   "Capacidad": "4 TB",
   "Interfaz" : "Sata 3",
   "Cache" : "64 MB",
   ...
}
```
En aquellos casos que no se puede detectar valores esperados simplemente se almacena para su correspondiente atributo con el valor "Desconocido".   

En otros casos se utiliza una lógica un poco "más compleja", por ejemplo, cuando se quiere obtener los nombres y apellidos atómicos inicialmente se genera una lista con cada parte de la cadena y luego se contrasta cada parte con una base de datos de nombres y apellidos.    
``` python
   IN: 'Matías Alvarez'
   OUT: ['Matías', 'Alvarez']
```
Si es un nombre se almacena en una lista de nombres, si es apellido en una lista para el apellido final.  
En caso que un valor no se pueda diferenciar entre un nombre o apellido se sigue verificando el resto de valores para luego determinar a que categoría pertenece.   
El algoritmo también tiene en cuenta los conectores de los apellidos como "el", "las", "de las", etc.   
Puede determinarse con gran exactitud el conjunto perteneciente a nombres y al de apellidos sin importar el orden que se ingrese.   
Por ejemplo: "Maria De Los Angeles" y "De Los Angeles Maria" devuelve la lista ["Maria"] para nombres y ["De Los Angeles"] para apellidos. 

> [!TIP]   
> Notar que el conector no fue separado como 2 elementos de apellidos ya que el diseño define que los conectores pertenecen a algún valor de apellido detectado.  
> De esta forma ["De Los Angeles"] es un único elemento.
> A su vez el algoritmo es capaz de detectar que "Angeles De Los" no es apellido correcto, si no, la versión mencionada antes.  
> De esta forma se puede clasificar en un gran porcentaje los nombres y apellidos sin importar el orden en el que se ingresan. 

Una vez detectado todos los candidatos (nombres y apellidos) se verifica si falta algún valor a categorizar y por diferenciación se determina a cual pertenece.  

Estos dos casos (aunque no únicos) me sirven para explicar cómo diseñar e implementar los algoritmos.  
Volvamos al ejemplo de productos de placa madre.  
Una vez que se identifica que un Componente es "Motherboard" se utiliza la Marca y el Modelo para determinar las características del producto.  
El DDL de la tabla producto_motherboards del EDW es el siguiente:  

``` sql
CREATE TABLE IF NOT EXISTS producto_motherboards (
   IdProducto INT PRIMARY KEY REFERENCES producto(IdProducto),
   IdSocket INT NOT NULL REFERENCES tipo_socket(IdCPUSocket),
   IdChipset INT NOT NULL REFERENCES tipo_chipset(IdMBChipset),
   IdEstandarMemoriaRAM INT NOT NULL REFERENCES tipo_estandar(IdEstandar),
   MemoriaMaxGB INT NOT NULL CHECK (MemoriaMaxGB >= 1),
   MemoriaVelocidadMAXMHz INT NOT NULL CHECK (MemoriaVelocidadMAXMHz >= -1),
   Memoria_OC BOOLEAN NOT NULL,
   IdGraficoOnboard INT NOT NULL REFERENCES tipo_onboard(IdGraficoOnboard),
   IdEstandarCanalAudio INT NOT NULL REFERENCES tipo_estandar(IdEstandar),
   CantidadPuertosLAN INT NOT NULL CHECK (CantidadPuertosLAN >= -1),
   SoportaBlueTooth BOOLEAN NOT NULL,
   IdEstandarAlmacenamiento INT NOT NULL REFERENCES tipo_estandar(IdEstandar),
   CantidadPuertosAlmacenamiento INT NOT NULL CHECK (CantidadPuertosAlmacenamiento >= -1),
   CantidadUSB_2_0 INT NOT NULL CHECK (CantidadUSB_2_0 >= -1),
   CantidadUSB_3_0 INT NOT NULL CHECK (CantidadUSB_3_0 >= -1),
   CantidadUSB_3_1 INT NOT NULL CHECK (CantidadUSB_3_1 >= -1),
   CantidadHDMI INT NOT NULL CHECK (CantidadHDMI >= -1),
   CantidadVGA INT NOT NULL CHECK (CantidadVGA >= -1),
   CantidadDisplayPort INT NOT NULL CHECK (CantidadDisplayPort >= -1),
   CantidadDVI INT NOT NULL CHECK (CantidadDVI >= -1),
   IdFormato INT NOT NULL REFERENCES tipo_formato_gabinete(IdFormato), 
   Sistema_Fuente VARCHAR DEFAULT 'MySQL',
   FechaCreacion TIMESTAMP NOT NULL DEFAULT CURRENT_DATE
);
```
> [!TIP]  
> El valor -1 se entiende como valor desconocido.  

Dado el DDL se tiene que obtener el tipo de socket, chipset, memoria ram, etc.  
En general, no se puede obtener la mayoría de la información con el modelo a menos que este sea proporcionado.  

Por ejemplo:
``` python
"Asrock H110m-Hds S1151 S/Vga DDR4 2133 Audio 7.1 C/DVI C/HDMI ...".  
```
Para intentar obtener todos los valores a los atributos de interés se pueden intentar usar distintas estrategias:

1. **Expresiones regulares**  
   Se puede usar REGEX como estrategia para detectar ciertos valores, imaginemos que la cadena anterior realmente es el nombre del producto que llega en la canalización de NiFi y este se envia a procesar a Python en un script que busca si una cadena matchea con expresiones como "DDR[2345]", "[SC]/[VGA|DVI|HDMI]".   
   Se intenta obtener todos los datos y en caso que no exista alguna coincidencia se almacena un valor por defecto que en general es "Desconocido" o -1 si es un entero.
   
> [!NOTE]  
> En la práctica hay que agregarse una lógica detrás de cada REGEX, por ejemplo, si detecto una versión DDR5 es muy probable que la palabra siguiente haga referencia a la velocidad de la memoria por ende hay que "atraparla" y en caso que exista, verificar si hace referencia a la velocidad (con valores candidatos) o es otro tipo de dato.  
> Realizar este proceso puede ser costoso a nivel computacional no se recomienda utilizarlo para procesar big data.    
> Por supuesto, debe construirse las expresiones con buenos patrones (evitando ambigüedades, usando anclajes, siendo especifico, precompilando los regex, etc) y deben haberse limpiado anteriormente las cadenas dejándolas en un formato esperado.   
> Se puede usar las insensibilidad a mayúsculas/minúsculas entendiendo que agregan algo de complejidad de cálculo.  

3. **APIs**  
   Otra opción es utilizar APIs. Aca podríamos tener dos opciones interesantes.  
   Primero, imaginemos que una página de componentes de hardware ya contiene toda la información que necesitamos y nos permite a través de una suscripción realizar todas las llamadas a la API sin limites de red ni cantidad de consulta, entre otras ventajas.  
   Esta podría ser una solución práctica y sencilla para nuestros casos de usos generales.   
   Luego simplemente se debería procesar los datos a conveniencia.  

   También podríamos utilizar la API de algún LLM y simplemente pedirle que devuelva toda la información de cierto producto según un esquema especificado que puede ser como diccionario, lista, separado por coma, etc.    
   Esta opción es sencilla y es la que yo utilice dada la cantidad de registros (no solo motherboard si no todos aquellos que entraban en una categoría que permite describir con mayor detalle sus distintas competencias) permitiendo hacer una verificación rápida y corrección de forma manual en caso de errores.  

> [!NOTE]  
> Hablando en un entorno empresarial realizar esta práctica (LLM a la fecha de este proyecto) puede ser peligrosa.   
> Los grandes lenguajes, si bien mejoraron, tienen errores a la hora de devolver búsquedas especificas de componentes.    
> Se observa que tienden a "dibujar" ciertos números como por ejemplo cantidad de VGA, DVI, etc.    
> Dependiendo de que tan crítica sea la necesidad de veracidad de los datos puede hacer que esta solución práctica no sea la mejor.

4. **Web Scraping**    
   La siguiente estrategía implica descargar la información de forma automatizada de aquellas páginas de interés y unificar toda la información en una base de datos para luego ser utilizada por la empresa.  
   Esta solución tiene sus problemas: 
      1. **No todas las páginas Web permiten que se realice esta práctica**.  
         Se debe verificar:
         - El archivo robots.txt para ver si prohíbe la extracción de datos.
         - Términos de Servicio o condiciones de uso del sitio.  

         Incluso si la página no menciona nada sobre la extracción de datos si se decide realizarla debe ser ética y legal.  
         Debe realizarse una cantidad de peticiones que no generen problemas al sitio y en una horario de bajo tráfico para no afectar al servidor.

      2. **Gastos**.   
         Debe diseñarse, desarrollarse e implementarse el o el conjunto de scripts que realizan esta práctica junto al modelado de la base de datos para almacenar toda la información.   
         No es un proceso complejo pero tampoco es un proceso relativamente sencillo y lleva tiempo, gastos de desarrollo como de infraestructura.   
         Siempre hablando de diseños robustos, de calidad, y que trabajan de forma eficiente y segura.  

      3. **Modificación de la página web**.   
         Si la página se modifica puede que el desarrollo utilizado para obtener la información deje de funcionar y deba actualizarse.   
         Esto es equivalente a cuando se recibe una canalización up stream de un proveedor el cual nosotros no manejamos y decide cambiar el esquema de entrega de datos.   
         Nuestros sistemas esperan recibir un esquema "ABC" y terminan recibiendo el esquema "ADEC".   
         En el mejor de los casos si se hizo un desarrollo robusto se procesa A y C pero lo más probable es que salten errores de procesamiento y se obtenga errores fatales que si no son gestionados de forma correcta pueden desencadenar errores de canalización en los siguiente procesos (downstream).
         
5. **Modelos IAs**   
   Otra idea sería utilizar modelos de IA que se encargaría de etiquetar o clasificar los datos.  
   Puede que exactamente para el caso de placas madres no sea lo mejor (a menos que los datos necesarios estén en la cadena, por ejemplo) pero podría utilizarse para resolver otros casos como clasificar productos, colores, etc.  
   Se cual sea el caso de uso también tiene sus contra como por ejemplo: 
   - **Obtener el modelo necesario**: No necesariamente se puede encontrar lo que se necesita e incluso si se encuentra puede que no funcione para lo que (o como) se espera.
   - **El modelo no existe**: Debe crearse y entrenarse. A menos que sea necesario vuelve a caer en la obtención de datos necesaria para entrenar el modelo, deberá conseguir la información necesaria (puede usar el punto 2 y/o 3 anterior) pero cae nuevamente en las desventajas de cada propuesta. Claramente esta opción es la mas cara de todas.

Visto estas (pocas) estrategias o ideas se puede diseñar una solución para desnormalizar cualquier tipo de dato.    

Nuestro flujo general para nuestro objetivo sería el siguiente:
``` 
 [ETL inicial] -> [Aplicar estrategia de obtención de datos] -> [Registrar valores]
``` 

#### **Normalizando Producto**
Siguiendo el ejemplo inicial de "Mot Asrock H110m-Hds S1151 S/Vga" empezamos estandarizando el tipo de componente:
``` python
   "Mot" pasaría a : "Motherboard"
``` 
> [!NOTE]    
> También se aplicaría el formato title a toda la cadena, obteniendo la primera letra de cada palabra en mayúscula.   
> Según la estrategia usada se puede: 
> 1. Eliminar "S/Vga"
> 2. Cambiarse por "Sin VGA" 
> 3. Mantenerse.   

Este producto en particular se podría descomponer en:
``` python
   Componente: "Motherboard"
   Marca: "Asrock"
   Modelo: "H110m-Hds S/Vga" # Según el diseño que se decida "Sin VGA" puede ser tomado como modelo o no.
   Variante: "Desconocido" # Podría ser "S/Vga" en caso que fuera una variante tener o no esta especificación.
   Socket: "S1151"
   Chipset: "Desconocido"
   Color: "Desconocido" # Algunos productos menciona su color en el sistema fuente.
   ...
```

Para este caso se puede usar la estrategia del punto 1 logrando de esta forma obtener ciertos datos como componente, color y chipset.   
Luego puede aplicarse algunas de las otras estrategias.  

Más adelante los componentes serán separados a otra tabla donde cada uno representará un ID (por ejemplo "Motherboard" representa el id 27).  
Esta tabla se denominará "tipo_componente" en el EDW.     

> [!NOTE]   
> Para este proyecto se agregaron más componentes.
> Luego del procesamiento en el proyecto de transformación existian componentes redundantes que fueron eliminados y se agregaron otros más precisos.     

De forma análoga lo hará Marca, Modelo, Socket, Chipset, Color, ..., etc.   
También se utilizó esta estrategía para determinar el color de los productos.  

> [!NOTE]  
> Para modelar los distintos colores existe la tabla tipo_color que almacena el ID y el color correspondiente.    
> Un detalle a tener en cuenta del color de los productos es que es necesario utilizar una tabla puente para relacionar producto y colores.    
> Hay productos que utilizan una combinación de colores, por ejemplo, los cartuchos de tipo tricolor que representan una combinación de cian, magenta y amarillo.    
> Podría almacenarse en tipo_color el id entero "C" con valor "Tricolor" pero este valor puede ser distinto para una campera de futbol de una nacionalidad con 3 colores.    
> De esta forma nace la tabla relacion_producto_color.   
> Ahora, el id de producto que referencia al cartucho con valor entero "P1" aparecerá 3 veces, cada uno con un color distinto.   
> Para que se entienda mejor:  
> Asumamos que en la tabla tipo_color el ID "5" pertenece a Cian, el "6" a Magenta y el "7" al Amarillo tendriamos estas tres tuplas: (P1,5), (P1,6), (P1,7).  
> Y asumamos que el producto con id "P2" que también es tricolor aparece con las tuplas (P2,5), (P2,6), (P2,9) donde 9 podría ser el color rojo.    
> <p align="center"><em>Ejemplo de consulta del producto 42882 (Cartucho) a través de las tablas "tipo_color" y "relacion_producto_color"</em></p>
> <!-- > <p align="center"> <img src="./imagenes/ejemplo_colores_para_producto_cartucho_id_42882.png" width="auto" height="auto"> </p> -->
> <p align="center"> <img src="https://i.ibb.co/39RZXwFx/ejemplo-colores-para-producto-cartucho-id-42882.png" width="auto" height="auto"> </p>
> 
> [Link Imagen](https://i.ibb.co/39RZXwFx/ejemplo-colores-para-producto-cartucho-id-42882.png)   
> De esta forma representamos correctamente los dos "tricolores" distintos.  
> Y no solo eso, podemos representan la combinación de colores que queramos.    
                   
Otro caso que es interesante abordar es la combinación Marca, Modelo y Variante.   
Para crear la tabla de marcas (tipo_marca) se calculo previamente la marca para cada producto.       
La lógica seguida era encontrar productos que matcheaban con Marcas establecidas para el "TipoProducto" establecido.     
Recuerdo que cuando realice el proyecto de transformación de datos realice una solución un poco extraña y no tan clara ni eficiente.     
Utilice un diccionario que contiene todas las Marcas más conocidas y los dividí en dos partes: 
  
- La primera para marcas de una sola palabra.
- La segunda para mayores de 1.  

Cuando se detectaba que el nombre de una marca era candidata a contener más de 1 una palabra se recurre a la segunda parte (o segundo diccionario) y se verifica si lo que se estaba leyendo era la continuación de la marca o otro valor que no tenía algo que ver.  
Esta "solución" era porque se utilizaba una estrategia basada en expresiones regulares y al hacerse de esta forma se evitaba detectar como marcas aquellos valores que no lo eran.  
Si un REGEX no se genera correctamente se encuentra con el problema que yo me encontré en su momento.      

Por ejemplo:  
Asumamos que estas dos cadenas son marcas de productos: "Soy Marca" y "Soy".    
Cuando se detecta "Soy" se declara que es una Marca sin importar si en realidad el producto dice algo como "Soy Un Ejemplo" entonces para evitar esto el segundo diccionario (o parte) almacenaba para la clave "Soy" el valor "Un Ejemplo" (en realidad se almacenaba una lista por si "Soy" pudiera tener varias continuaciones como formación de distintas marcas) si la continuación era parte de la Marca se extraía y se almacenaba en la columna "Marca".   
Una solución extraña pero funcionó para ese momento.

<p align="center"><em>Tabla tipo_marca</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_tipo_marca.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/qFMBY16p/ejemplo-cif-edw-tipo-marca.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/qFMBY16p/ejemplo-cif-edw-tipo-marca.png)

Para almacenar el Modelo no se hizo algo parecido, al observar el patrón simplemente se detecta que para todos los productos luego de la marca viene el modelo.

<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_tipo_modelo.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/pj60WDxW/ejemplo-cif-edw-tipo-modelo.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/pj60WDxW/ejemplo-cif-edw-tipo-modelo.png)
<p align="center"><em>Tabla tipo_modelo</em></p>

Seguida de esta lógica toda variante le sigue al modelo, caso contrario la variante es "Desconocida".  
<p align="center"><em>Tabla tipo_variante</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_tipo_variante.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/QvK2kw7R/ejemplo-cif-edw-tipo-variante.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/QvK2kw7R/ejemplo-cif-edw-tipo-variante.png)

En el dataset se detectan varios casos de marcas y modelos que tienen distintas variantes, por ejemplos las placas madres algunas tienen una variante para AMD y otro para Intel.

Nuevamente para modelar este caso es necesario utilizar una tabla puente llamada "relacion_producto_marca_modelo" junto a "relacion_modelo_variante" donde se utilizan las tablas: 
- "tipo_marca"
- "tipo_modelo_base"
- "tipo_variante_modelo" (según corresponda).

<p align="center"><em>Tabla relacion_producto_marca_modelo</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_relacion_producto_marca_modelo_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/zWWrYYkh/ejemplo-cif-edw-relacion-producto-marca-modelo-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/zWWrYYkh/ejemplo-cif-edw-relacion-producto-marca-modelo-adminer.png)
<p align="center"><em>Según el modelo diseñado un producto (id) puede contener varias marcas</em></p>

<p align="center"><em>Tabla relacion_modelo_variante</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_relacion_modelo_variante_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/WNtLjhy4/ejemplo-cif-edw-relacion-modelo-variante-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/WNtLjhy4/ejemplo-cif-edw-relacion-modelo-variante-adminer.png)

De esta forma se gestiona cualquier caso de redundancia que podamos tener en producto.   

> [!TIP]  
> Simplemente con producto puede verse que la mayoría de las tablas de catálogo son necesarias para explicar las misma.   
> Desde tipo de estándares, formatos de almacenamiento, etc.    
> Todas estas creaciones fueron necesarias para cumplir con las formas normales.   


#### **Normalizando Datos Geográficos**

El conjunto de tablas "ubicacion_entidad" (entidad debil), "tipo_provincia", "tipo_partido", "tipo_municipio", "tipo_municipio_indec" y "tipo_localidad" (todas de tipo catálogo) son necesarias para modelar las ubicaciones de las entidades fuertes como cliente, proveedores y sucursales aunque se puede extender a cualquier tipo de entidad cuando sea necesario.  
En el sistema fuente estos datos de direcciones exactas, rangos geográficos y áreas pobladas existen en su respectiva entidad.  
Para modelar en este tipo de modelo se debió separar inicialmente los datos de la tabla "dataset_geografia_argentina" para cada tipo de tabla necesaria como:
- **tipo_provincia**: Almacena el ID de las provincias y su nombre.
- **tipo_partido**: Almacena el id de partido junto al id de provincia y su nombre.
- **tipo_municipio**: Almacena el id del municipio y su nombre.
- **tipo_municipio_indec**: Almacena el id del municipio basado en el indec y su nombre.
- **tipo_localidad**: Almacena el id de localidad junto al id de las entidades anteriores y el nombre de localidad.

Para cumplir con la integridad referencial hubo que agregar inicialmente dos tipos de datos identificatorios:
- **1** para "Desconocido" en todos los tipos
  
> [!TIP]   
> En general el ID 1 siempre hace referencia a un valor "Desconocido".  
> Los únicos caso donde no se cumple esto es en las entidades que ya tenían un valor asociado con el id 1.   

- **2** para tipo_partido que especifica que un atributo no tiene PARTIDO. Esto sucede con La Ciudad Autónoma de Buenos Aires.
<p align="center"><em>tabla tipo_partido</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_tipo_partido_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/xtsB0Njp/ejemplo-cif-edw-tipo-partido-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/xtsB0Njp/ejemplo-cif-edw-tipo-partido-adminer.png)

<p align="center"><em>tabla tipo_municipio</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_tipo_municipio.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/ZznF9jbq/ejemplo-cif-edw-tipo-municipio.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/ZznF9jbq/ejemplo-cif-edw-tipo-municipio.png)
<p align="center"><em>En este caso "Capital Federal" no es un municipio como tal pero sirve para identificar de forma rápida</em></p>

Según el caso de uso del dominio de cada empresa diferenciar "Desconocido" de "Inexistente" es acertado.  
Por eso decidí gestionar de esta forma el partido de CABA en vez de usar el valor "Desconocido".

Una vez resuelto este diseño se diseña el esquema de la tabla "ubicacion_entidad" que se encarga de almacenar el ID principal de la entidad, en nombre de la entidad, el id de provincia, partido, municipio, etc y sus datos geográficos (latitud, longitud, dirección, etc).  
Es una entidad débil por necesidad de usar otra entidad para existir. 
<!-- <p align="center"> <img src="./imagenes/ejemplo_ubicacion_entidad_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/d4943TBc/ejemplo-ubicacion-entidad-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/d4943TBc/ejemplo-ubicacion-entidad-adminer.png)
<p align="center"><em>Notar que es muy fácil agregar las ubicaciones de otra entidad "X" nueva. Simplemente se agrega el nombre_entidad y el id del registro que referencia junto a sus atributos.</em></p>

Ahora la tabla cliente quedaría únicamente con sus atributos totalmente necesario para la entidad:
<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_cliente_edw_adminer.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/TqJJsJKq/ejemplo-cif-cliente-edw-adminer.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/TqJJsJKq/ejemplo-cif-cliente-edw-adminer.png)  

> [!TIP]  
> En el proyecto de transformación de datos hice un llamado de atención de que utilizar el atributo "edad" es un error conceptual.   
> Esto se debe a que es difícil actualizar la edad de una persona.    
> Por ejemplo: ¿La edad hace referencia a que tenía 18 años al momento en que se registró la transacción en el EDW o en el sistema fuente?     
> Puede parecer un dato menor, pero este detalle puede marcar la diferencia en áreas donde la edad de los clientes son de utilidad para distintas estrategias (como por ejemplo marketing).   
> Almacenar únicamente la fecha de nacimiento simplifica cualquier adversidad innecesaria. Ahora solo hay que consultar (fecha actual - fecha de nacimiento) para obtener la edad.     
> Se hace referencia a "año aproximado" dado que solo tenia la edad para hacer el calculo permitiendo que haya un margen de error ± 1.    

#### **Tablas de Hechos y Dimensional Temporal**
Las tablas de hechos además de necesitar de sus correspondiente entidades fuertes (productos, cliente, etc) necesitan de la tabla que gestiona las fechas (tipo_fecha). 

<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_tipo_fecha_adminer.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/WWTzgT82/ejemplo-cif-edw-tipo-fecha-adminer.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/WWTzgT82/ejemplo-cif-edw-tipo-fecha-adminer.png)  

De esta forma ya se puede modelar las tablas:
- **Venta**
<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_ventas.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/G441w55D/ejemplo-cif-edw-ventas.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/G441w55D/ejemplo-cif-edw-ventas.png)  

- **Compra**
<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_compra.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/vCn5vmH1/ejemplo-cif-edw-compra.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/vCn5vmH1/ejemplo-cif-edw-compra.png)  

- **Gasto**
<!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_gasto.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/hJ76KkTD/ejemplo-cif-edw-gasto.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/hJ76KkTD/ejemplo-cif-edw-gasto.png)  

Estas tablas de hechos, al igual que en el modelo dimensional, solo tienen información transaccional y de claves foráneas (FK).


Recuerde que hay ciertas tablas que se desprenden de la arquitectura del EDW de Inmon, estas son las tablas de "auditoría" (control y calidad de datos) y "histórica" (trazabilidad temporal de cambios). Para facilitar la carga de datos se creó un grupo llamado "Soporte De Cargas" que sirve de guía para el equipo encargado de ETL y de las cargas incrementales.

#### **Orden de carga**
Dado las reglas de integridad debemos seguir un orden correcto para cargar cada tabla ya que caso contrario la carga fallará.
El orden a seguir son:
1. **Catálogos**
2. **Entidades Fuertes**
3. **Entidades Débiles**
4. **Hechos**
5. **Subclases**
6. **Relaciones/Puente**
7. **Auditoría**
8. **Historica**

#### **Vistas**
Para completar un poco más la arquitectura del EDW se desarrollaron algunas vista de utilidad como:  
- **Ventas Consolidadas**: Proporciona una visión unificada de todas las transacciones de venta con información completa de clientes, productos, sucursales y vendedores. De utilidad para reportes operativos y análisis comerciales.
   <!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_vw_ventas_consolidadas_adminer.png" width="auto" height="auto"> </p>   -->
   <p align="center"> <img src="https://i.ibb.co/dsPSY5nJ/ejemplo-cif-edw-vw-ventas-consolidadas-adminer.png" width="auto" height="auto"> </p>  

   [Link Imagen](https://i.ibb.co/dsPSY5nJ/ejemplo-cif-edw-vw-ventas-consolidadas-adminer.png)  

- **Rentabilidad Productos**: Calcula la rentabilidad de cada producto basado en el margen entre precios de venta y costos de compra. Se utilizaría para decisiones de precios y gestión de inventario.
   <!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_vw_rentabilidad_producto_adminer.png" width="auto" height="auto"> </p>   -->
   <p align="center"> <img src="https://i.ibb.co/kVg21WGb/ejemplo-cif-edw-vw-rentabilidad-producto-adminer.png" width="auto" height="auto"> </p>  

   [Link Imagen](https://i.ibb.co/kVg21WGb/ejemplo-cif-edw-vw-rentabilidad-producto-adminer.png)  

- **Clientes Históricos**: Perfila el comportamiento de compra de los clientes, incluyendo frecuencia, gasto total y categorías preferidas. Útil para segmentación y marketing dirigido.
   <!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_vw_clientes_historicos_adminer.png" width="auto" height="auto"> </p>   -->
   <p align="center"> <img src="https://i.ibb.co/wNFQdsFF/ejemplo-cif-edw-vw-clientes-historicos-adminer.png" width="auto" height="auto"> </p>  

   [Link Imagen](https://i.ibb.co/wNFQdsFF/ejemplo-cif-edw-vw-clientes-historicos-adminer.png)  

- **Análisis de Proveedores**: Evalua el desempeño y relación comercial con proveedores, incluyendo volumen de compras, antigüedad y variedad de productos suministrados.
   <!-- <p align="center"> <img src="./imagenes/ejemplo_cif_edw_vw_analisis_proveedores_adminer.png" width="auto" height="auto"> </p>   -->
   <p align="center"> <img src="https://i.ibb.co/Y4kfh7WQ/ejemplo-cif-edw-vw-analisis-proveedores-adminer.png" width="auto" height="auto"> </p>  

   [Link Imagen](https://i.ibb.co/Y4kfh7WQ/ejemplo-cif-edw-vw-analisis-proveedores-adminer.png)  

#### **Data Marts (CIF)**
Una vez desarrollado el EDW debemos diseñar e implementar el conjunto de Data Marts que nos servirán para tomar decisiones en base a los datos.  
Esta forma de desarrollo se debe al enfoque que indica seguir Inmon: [Método Top-Down](#método-top-down).   
El tipo de modelado de datos para este caso de uso será el [modelo dimensional](#modelo-dimensional) propuesto por Ralph Kimball.    
La estrategia utilizada para la gestión de cambios es el Slowly Changing Dimensions (SCD) de tipo 2.  

Los Data Marts (4) estarán enfocados en:
- **Ventas**
- **Compras**
- **Gastos**
- **Rendimientos Empleados**

> [!TIP]   
> Posee la documentación de todas las tablas en "./Documentacion/CIF/Documentación de Data_Marts.md".

Recordemos que en el [diseño de data marts](#diseño-de-data-marts) tenemos distintas dimensiones, las cuales tomarán los siguientes valores:
- **Dimensión Arquitectónica**: Dependiente. (Nuestros datos dependen del EDW)
- **Dimensión Funcional**: 
   - **Financiero** : Para ventas, compras y gastos.
   - **RRHH** : Para el rendimiento de empleados.
- **Dimensión Tecnológica**: SQL OLAP. (Clickhouse)
- **Dimensión Geográfica**: Global. Dado que esta consolidado para toda la organización.
- **Dimensión De Modelado**:
   - **Estrella**: Para compras, gastos y rendimiento de empleados.
   - **Copo de Nieve**: Ventas. (la tabla producto tiene jerarquía)
- **Dimensión de usuario Final**: Operacional.

El modelado seguirá las siguiente reglas de nomenclatura según:
- **Tipo de Estructura**
   - **Hechos**: Prefijo "fact_"{nombre} (por ejemplo: fact_venta).
   - **Dimensiones**: Prefijo "dim"_{nombre} (por ejemplo: dim_producto). 
      - **Dimensiones Especificas**: Se utilizará "dim_{nombre}_{especificación}", por ejemplo: "dim_producto_motherboards".

- **Tipo Clave**
   - **Naturales**: Prefijo "{NombreColumna}Nk".
   - **Subrogadas**: Prefijo "{NombreColumna}Sk".

> [!IMPORTANT]  
> (1)  
> Para aquellas Dimensiones que usen SCD tipo 2 se contendrá las siguientes columnas:    
> - **FechaCreacion**: Describe cuando se creó el registro.     
> - **FechaModificacion**: Describe si fue modificado. NULL significa que no.  
> - **Vigente**: Describe si es la versión actual/última.  
> 
> La dimensión de fecha no utiliza ningún tipo de SCD.    
> Esto se debe a que la dimensión fecha no puede cambiarse de ninguna forma.  
> Por ejemplo: el 01/01/2025 (DD/MM/AAAA) hace referencia al primer día del año y fue "Sábado". Este valor es único para siempre.
> El dato no puede cambiar porque hay una "nueva versión" del mismo solo puede cambiar si fue cargado erróneamente.
>
> (2)     
> Si se hacen mención del uso claves foráneas (FK) tener en cuenta que son del tipo lógico y no físico.   
> Existe una integridad referencial teórica generando mayór velocidad en cargas masivas y flexibilidad.     
> Se explica esto al final de la sección [restricciones de integridad](#restricciones-de-integridad)

Para modelar la estructura de cada uno de ellos se seguirá el orden de construcción recomendada:
1. **Identificar el proceso de negocio**.
2. **Declarar el grano**.
3. **Identificar las dimensiones**.
4. **Identificar los hechos**.

De esta forma tenemos lo siguiente para:

1. **Ventas**
- **Proceso De Negocio**: Ventas de productos en tiendas físicas y virtuales.
- **Grano**: Transaccional (grueso).
- **Dimensiones**: 
   - **dim_fecha**
   - **dim_cliente**
   - **dim_sucursal**
   - **dim_empleado**
   - **dim_canal_venta**
   - **dim_producto**
   - **dim_producto_motherboard**
   - **dim_producto_protector**
   - **dim_producto_memoria**
   - **dim_producto_lector_optico**
   - **dim_producto_gabinete**
   - **dim_producto_fuente_poder**
   - **dim_producto_transporte**
   - **dim_producto_disco_duro**
   - **dim_producto_parlante**
   - **dim_producto_limpieza**
   - **dim_producto_impresora**
- **Hechos**:
   - **fact_venta**
- **Esquema**: Copo de Nieve

Veamos un ejemplo de algunas tablas del modelo (las tablas no se veŕan completas dada la cantidad de columnas):   

> [!IMPORTANT]   
> Luego de cargar las fotos del proyecto me di cuenta que hay 2 errores:    
> 1. Tabla "dim_cliente" por un error de tipeo no se cargó correctamente la columna "Anio_Aprox_Nacimiento".   
> 2. Los atributo "FechaCreacion" y "FechaModificacion" para todas las tablas fue creado como tipo Date y no DateTime.   
> 
> Ambos casos ya fueron corregidos.   

<p align="center"><em>tabla fact_venta</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_fact_venta_datamart_cif_dbeaver.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/21Lv8Zpd/ejemplo-fact-venta-datamart-cif-dbeaver.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/21Lv8Zpd/ejemplo-fact-venta-datamart-cif-dbeaver.png)  

<p align="center"><em>tabla dim_fecha</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_cif_dim_fecha_dbeavear.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/zhLrDjGj/ejemplo-datamart-cif-dim-fecha-dbeavear.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/zhLrDjGj/ejemplo-datamart-cif-dim-fecha-dbeavear.png)  

<p align="center"><em>tabla dim_sucursal</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_cif_dim_sucursal_dbeaver.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/jZk7d03y/ejemplo-datamart-cif-dim-sucursal-dbeaver.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/jZk7d03y/ejemplo-datamart-cif-dim-sucursal-dbeaver.png)  

<p align="center"><em>tabla dim_cliente</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_cif_dim_cliente_dbeaver.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/20bp6Vvs/ejemplo-datamart-cif-dim-cliente-dbeaver.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/20bp6Vvs/ejemplo-datamart-cif-dim-cliente-dbeaver.png)  

<p align="center"><em>tabla dim_producto</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_cif_dim_producto_dbeaver.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/vxDjx6Cm/ejemplo-datamart-cif-dim-producto-dbeaver.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/vxDjx6Cm/ejemplo-datamart-cif-dim-producto-dbeaver.png)  

<p align="center"><em>tabla dim_producto_impresora</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_cif_dim_producto_impresora_dbeaver.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/RXYNCpj/ejemplo-datamart-cif-dim-producto-impresora-dbeaver.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/RXYNCpj/ejemplo-datamart-cif-dim-producto-impresora-dbeaver.png)  
<p align="center"><em>Las tablas dim_producto_* son las que crean el esquema copo de nieve en este Data Mart</em></p>

> [!NOTE]  
> Como se hizo mención en la teoría cuando se hablaba de los valores máximos de fechas según su tipo de dato en la columna "Fecha_Lanzamiento" el año 2149-06-06 implica el valor de "Fecha Desconocida".    
> Esto se debe al tipo de dato "Date" en ClickHouse que puede almacenar el rango [1970-01-01;2149-06-06].     
> Con el valor corregido a "DateTime" ahora pasará al rango de [1970-01-01;2106-02-07 06:28:15].

<p align="center"><em>tabla dim_empleado</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_cif_dim_empleado_dbeaver.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/Q7gL4LTT/ejemplo-datamart-cif-dim-empleado-dbeaver.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/Q7gL4LTT/ejemplo-datamart-cif-dim-empleado-dbeaver.png)  

<p align="center"><em>tabla dim_canal_venta</em></p>
<!-- <p align="center"> <img src="./imagenes/ejemplo_datamat_cif_dim_canal_venta_dbeaver.png" width="auto" height="auto"> </p>   -->
<p align="center"> <img src="https://i.ibb.co/ccB2K6DQ/ejemplo-datamat-cif-dim-canal-venta-dbeaver.png" width="auto" height="auto"> </p>  

[Link Imagen](https://i.ibb.co/ccB2K6DQ/ejemplo-datamat-cif-dim-canal-venta-dbeaver.png)  

> [!TIP]   
> En este modelado la tabla dim_canal_venta podria haberse utilizado como una dimensión degenerada.    
> Esto se debe a que realmente esta tabla es extremadamente pequeña (3 registros) y no aporta más descripciones además de la intrínseca.   
> Se podría simplificar el modelo simplemente almacenado el dato descriptivo en la tabla de hecho.  
> De esta forma el modelo es menos complejo y permite consultas más rápidas en torno a canales de venta.  
> Recordar que el uso de atributos descriptivos en tablas de hechos son una excepción.    

2. **Compras**
- **Proceso De Negocio**: Gestión del ciclo completo de compras a proveedores, optimización de costos y análisis de rendimiento de proveedores.
- **Grano**: Transaccional (grueso).
- **Dimensiones**: 
   - **dim_fecha**
   - **dim_proveedor**
   - **dim_producto**
- **Hechos**:
   - **fact_compra**
- **Esquema**: Estrella

3. **Gastos**
- **Proceso De Negocio**: Control y análisis de gastos operativos por sucursal y tipo de gasto.
- **Descripción**: Facilita el monitoreo y análisis de gastos operativos, permitiendo identificar patrones, optim
- **Grano**: Transaccional (grueso).
- **Dimensiones**: 
   - **dim_fecha**
   - **dim_sucursal**
   - **dim_tipo_gasto**
- **Hechos**:
   - **fact_gasto**
- **Esquema**: Estrella

4. **Rendimientos Empleados**
- **Proceso De Negocio**:  Monitoreo y análisis del desempeño diario de empleados.
- **Grano**: Transaccional (grueso).
- **Dimensiones**: 
   - dim_fecha
   - dim_sucursal
   - dim_empleado
- **Hechos**: 
   - fact_rendimiento_empleado 
- **Esquema**: Estrella

Todas las dimensiones son de tipo conformada, es decir, pueden ser utilizadas por cualquier tipo de los data marts.  

Las tablas de Hechos se modelaron de la siguiente forma:
- **fact_venta**
   - **Tipo**: Transaccional
   - **Grano**: Atómico
- **fact_compra**
   - **Tipo**: Transaccional
   - **Grano**: Atómico
- **fact_gasto**
   - **Tipo**: Transaccional
   - **Grano**: Atómico
- **fact_rendimiento_empleado**
   - **Tipo**: Transaccional
   - **Grano**: Agregado (se calcula en base al día)
   
#### **Enterprise Bus Matrix**

| Proceso de Negocio          | dim_fecha | dim_producto | dim_cliente | dim_sucursal | dim_empleado | dim_proveedor | dim_tipo_gasto | dim_canal_venta |
|-----------------------------|-----------|--------------|-------------|--------------|--------------|---------------|----------------|-----------------|
| **Ventas**                  | ✓         | ✓            | ✓           | ✓            | ✓            |               |                | ✓               |
| **Compras**                 | ✓         | ✓            |             |              |              | ✓             |                |                 |
| **Gastos**                  | ✓         |              |             | ✓            |              |               | ✓              |                 |
| **Rendimiento Empleados**   | ✓         |              |             | ✓            | ✓            |               |                |                 |


#### **Enterprise Bus Matrix Architecture**

### Ventas
<!-- <p align="center">   <img src="./Documentacion/CIF/.images/enterprise_data_warehouse_bus_architecture_ventas.png" width="auto" height="auto"></p> -->
<p align="center">   <img src="https://i.ibb.co/84Qkp3N9/enterprise-data-warehouse-bus-architecture-ventas.png" width="auto" height="auto"></p>

[Link Imagen](https://i.ibb.co/84Qkp3N9/enterprise-data-warehouse-bus-architecture-ventas.png)

### Compras
<!-- <p align="center">   <img src="./Documentacion/CIF/.images/enterprise_data_warehouse_bus_architecture_compras.png" width="auto" height="auto"></p> -->
<p align="center">   <img src="https://i.ibb.co/8g4qpxcQ/enterprise-data-warehouse-bus-architecture-compras.png" width="auto" height="auto"></p>

[Link Imagen](https://i.ibb.co/8g4qpxcQ/enterprise-data-warehouse-bus-architecture-compras.png)

### Gastos
<!-- <p align="center">   <img src="./Documentacion/CIF/.images/enterprise_data_warehouse_bus_architecture_gastos.png" width="auto" height="auto"></p> -->
<p align="center">   <img src="https://i.ibb.co/kFjp4mc/enterprise-data-warehouse-bus-architecture-gastos.png" width="auto" height="auto"></p>

[Link Imagen](https://i.ibb.co/kFjp4mc/enterprise-data-warehouse-bus-architecture-gastos.png)

### Rendimientos Empleados
<!-- <p align="center">   <img src="./Documentacion/CIF/.images/enterprise_data_warehouse_bus_architecture_rendimientos_empleados.png" width="auto" height="auto"></ -->
<p align="center">   <img src="https://i.ibb.co/TfbWQVQ/enterprise-data-warehouse-bus-architecture-rendimientos-empleados.png" width="auto" height="auto"></p>

[Link Imagen](https://i.ibb.co/TfbWQVQ/enterprise-data-warehouse-bus-architecture-rendimientos-empleados.png)p>


### **Arquitectura Multi Dimensional**
Para el diseño de la arquitectura Multi Dimensional se sigue el enfoque de Ralph Kimball.   
El método de construcción de esta arquitectura es Bottom-Up de esta forma se prioriza la velocidad, usabilidad y entrega de valor al negocio en vez de priorizar la integridad, consistencia y una única fuente de la verdad a nivel empresarial a través de un EDW (generalmente) lógico.     
Esto hace que únicamente se tenga un conjunto de Data Marts y el EDW se alimenta de toda la información del conjunto de Data Marts pero no necesariamente hay que moldearla a nivel físico.     
El Enterprise Data Warehouse Bus Architecture permite lograr este objetivo.     
 
El diseño para esta arquitectura utiliza las siguiente capas:
1. **Fuentes de Datos**:  
   Es equivalente al CIF pero con la diferencia que la extracción es específica para los datos de interés de la empresa.  
2. **Back Room**:   
   Se extrae los datos del sistema fuente, se almacenan en MinIO y luego una capa de procesamiento en Python los procesa (spark/pandas junto a la orquestación en Airflow).  
   Por último son cargados a los Data Marts Independientes (creados previamente con un modelado dimensional) necesarios a través de una canalización de Apache NiFi.

> [!TIP]  
> Recordemos que esta capa está fuera del alcance de los usuarios finales.  
> El objetivo es transformar los datos crudos de las fuentes en el modelo dimensional listo para ser consumido.

4. **Front Room**: 
   Una vez cargado los datos a los Data Marts se puede consumir los datos por usuarios finales y las herramientas de BI.  

La capa dos y tres estan unidas por:  
- **Enterprise Data Warehouse Bus Matrix**
- **Enterprise Data Warehouse Bus Architecture**

<p align="center"><em>Flujo de sucesos en la arquitectura Multi Dimensional diseñada</em></p>
<!-- <p align="center"> <img src="./imagenes/diagrama_arquitectura_MdA.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/b5qm1W4G/diagrama-arquitectura-Md-A.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/b5qm1W4G/diagrama-arquitectura-Md-A.png)

#### **Data Marts (MdA)**
No se utilizará todo el sistema fuente para desarrollar los data marts (como se mencionó: "... la extracción es específica para los datos de interés de la empresa.").  
Se crearán 3 data marts enfocados en regiones y provincias de esta forma priorizando la velocidad, usabilidad y entrega de valor.  

> [!NOTE]  
> La decisión de crear 3 nuevos data marts es simplemente porque no quería utilizar el Data Mart de CIF.   
> Viéndolo luego de haber hecho todo el diseño e implementación lo correcto hubiera sido ejemplificar con el (o algunos) de los Data Marts de CIF/Data Vault para que tenga más sentido la explicación del EDW lógico.    
> Recordemos que el EDW lógico debe utilizar dimensiones conformadas y las de este diseño no lo son.     

Dada esta premisa los data marts estarán enfocados en:
- **Ventas por Región y Categoría de Producto**
- **Compras por Provincia de Proveedor**
- **Gastos Operativos por Tipo y Localidad**

> [!TIP]   
> Posee la documentación de las necesidades en "./Documentacion/MdA/Documentacion de Data Marts MdA.md".

El diseño de los data marts estan basada en la:
- **Dimensión Arquitectónica**: Independiente. 
- **Dimensión Funcional**: Financiera.
- **Dimensión Tecnológica**: SQL OLAP. (Clickhouse)
- **Dimensión Geográfica**: Regional y Provincial.
- **Dimensión De Modelado**: Estrella.
- **Dimensión De Usuario Final**: Operacional.

#### **Enterprise Bus Matrix**
| Proceso de Negocio          | dim_fecha_region | dim_sucursal_region | dim_producto_categoria | dim_fecha_compras | dim_proveedor_provincia | dim_producto_compras | dim_fecha_gasto | dim_sucursal_gasto | dim_tipo_gasto |
|-----------------------------|------------------|---------------------|------------------------|-------------------|-------------------------|----------------------|-----------------|--------------------|----------------|
| **Ventas por Región**       | ✓                | ✓                   | ✓                      |                   |                         |                      |                 |                    |                |
| **Compras por Provincia**   |                  |                     |                        | ✓                 | ✓                       | ✓                    |                 |                    |                |
| **Gastos Operativos**       |                  |                     |                        |                   |                         |                      | ✓               | ✓                  | ✓              |

> [!NOTE]  
> Las dimensiones son de tipo Desconformadas.

#### **Enterprise Bus Matrix Architecture**

- **Ventas Region**
   <!-- <p align="center">   <img src="./Documentacion/MdA/.images/data_mart_enterprise_bus_architecture_fact_venta_region.png" width="auto" height="auto"></p> -->
   <p align="center">   <img src="https://i.ibb.co/jP1Yy9gb/data-mart-enterprise-bus-architecture-fact-venta-region.png" width="auto" height="auto"></p>

   [Link Imagen](https://i.ibb.co/jP1Yy9gb/data-mart-enterprise-bus-architecture-fact-venta-region.png)

- **Compras Provincia**
   <!-- <p align="center">   <img src="./Documentacion/MdA/.images/data_mart_enterprise_bus_architecture_fact_compra_provincia.png" width="auto" height="auto"></p> -->
   <p align="center">   <img src="https://i.ibb.co/vvQ40tLL/data-mart-enterprise-bus-architecture-fact-compra-provincia.png" width="auto" height="auto"></p>

   [Link Imagen](https://i.ibb.co/vvQ40tLL/data-mart-enterprise-bus-architecture-fact-compra-provincia.png)

- **Gastos Localidad**
   <!-- <p align="center">   <img src="./Documentacion/MdA/.images/data_mart_enterprise_bus_architecture_fact_gasto_localidad.png" width="auto" height="auto"></p> -->
   <p align="center">   <img src="https://i.ibb.co/bMK2zzD8/data-mart-enterprise-bus-architecture-fact-gasto-localidad.png" width="auto" height="auto"></p>

   [Link Imagen](https://i.ibb.co/bMK2zzD8/data-mart-enterprise-bus-architecture-fact-gasto-localidad.png)

#### **Modelado Data Marts MdA**
Para el modelado de los Data Marts se utilizará la misma reglas de nomenclatura que el modelo dimensional de los Data Marts CIF.  

Primero antes de iniciar el proceso de modelado físico debemos:
1. **Identificar el proceso de negocio**.
2. **Declarar el grano**.
3. **Identificar las dimensiones**.
4. **Identificar los hechos**.

De esta forma tenemos lo siguiente para:

1. **Ventas por Región y Categoría de Producto**
   - **Proceso De Negocio**: Análisis de ventas por región geográfica y categoría de producto.
   - **Grano**: Transaccional
   - **Dimensiones**: 
      - **dim_fecha_region**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_dim_fecha_region_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/jPpCkCWC/ejemplo-datamart-mda-dim-fecha-region-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/jPpCkCWC/ejemplo-datamart-mda-dim-fecha-region-dbeaver.png)
      - **dim_sucursal_region**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_dim_sucursal_region_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/d4stXc73/ejemplo-datamart-mda-dim-sucursal-region-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/d4stXc73/ejemplo-datamart-mda-dim-sucursal-region-dbeaver.png)
      - **dim_producto_categoria**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_dim_producto_categoria_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/fz5jWF3d/ejemplo-datamart-mda-dim-producto-categoria-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/fz5jWF3d/ejemplo-datamart-mda-dim-producto-categoria-dbeaver.png)
   - **Hechos**:
      - **fact_venta_region**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_fact_venta_region_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/hRjwBTTY/ejemplo-datamart-mda-fact-venta-region-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/hRjwBTTY/ejemplo-datamart-mda-fact-venta-region-dbeaver.png)
   - **Esquema**: Estrella.

2. **Compras por Provincia de Proveedor**
   - **Proceso De Negocio**: Optimización de compras según origen geográfico de proveedores.
   - **Grano**: Transaccional
   - **Dimensiones**: 
      - **dim_fecha_compras**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_dim_fecha_compras_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/JWNJ6kVk/ejemplo-datamart-mda-dim-fecha-compras-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/JWNJ6kVk/ejemplo-datamart-mda-dim-fecha-compras-dbeaver.png)
      - **dim_proveedor_provincia**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_dim_proveedor_provincia_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/wNyxD7Sr/ejemplo-datamart-mda-dim-proveedor-provincia-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/wNyxD7Sr/ejemplo-datamart-mda-dim-proveedor-provincia-dbeaver.png)
      - **dim_producto_compras**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_dim_producto_compras_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/gZGH3bZZ/ejemplo-datamart-mda-dim-producto-compras-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/gZGH3bZZ/ejemplo-datamart-mda-dim-producto-compras-dbeaver.png)
   - **Hechos**:
      - **fact_compra_provincia**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_fact_compra_provincia_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/zT3Trd6f/ejemplo-datamart-mda-fact-compra-provincia-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/zT3Trd6f/ejemplo-datamart-mda-fact-compra-provincia-dbeaver.png)
   - **Esquema**: Estrella.

3. **Gastos Operativos por Tipo y Localidad**
   - **Proceso De Negocio**: Control de gastos operativos.
   - **Grano**: Transaccional
   - **Dimensiones**: 
      - **dim_fecha_gasto**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_dim_fecha_gasto_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/8gSknm8G/ejemplo-datamart-mda-dim-fecha-gasto-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/8gSknm8G/ejemplo-datamart-mda-dim-fecha-gasto-dbeaver.png)
      - **dim_sucursal_gasto**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_dim_sucursal_gasto_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/8DhBQYxV/ejemplo-datamart-mda-dim-sucursal-gasto-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/8DhBQYxV/ejemplo-datamart-mda-dim-sucursal-gasto-dbeaver.png)
      - **dim_tipo_gasto**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_dim_tipo_gasto_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/WvpsBr71/ejemplo-datamart-mda-dim-tipo-gasto-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/WvpsBr71/ejemplo-datamart-mda-dim-tipo-gasto-dbeaver.png)
         
> [!NOTE]     
> Notar que tipo gasto no usa una estrategia SCD de tipo 2.
      
   - **Hechos**:
      - **fact_gasto_localidad**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_mda_fact_gasto_localidad_dbeaver.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/Vcy1qBRb/ejemplo-datamart-mda-fact-gasto-localidad-dbeaver.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/Vcy1qBRb/ejemplo-datamart-mda-fact-gasto-localidad-dbeaver.png)
   - **Esquema**: Estrella.

<p align="center"><em>Tabla dim_fecha_gasto</em></p>


> [!NOTE]  
> Todas las tablas de Hechos son de tipo transaccional con grano atómico.   
> Todas las dimensiones (excepto de fechas y tipo de gasto) utilizan estrategias SCD de tipo 2 con los atributos correspondientes.  

### **Arquitectura Data Vault**
Para el diseño de la arquitectura Data Vault se sigue el enfoque de Dan Linstedt.  
Recordemos que inicialmente el Data Vault era una metodología de modelado que luego fue evolucionando hasta convertirse en una arquitectura de datos.   
El método de construcción de esta arquitectura es Top-Down por lo tanto se crea primero el EDW y luego se diseña e implementa los data marts dependientes del EDW.  
Para simplificar el proceso (y no estar reinventando constantemente) los data marts serán los mismos (modelados) que el los data marts de CIF.  
 
El diseño para esta arquitectura utiliza las siguiente capas:
1. **Fuentes de Datos**:  Equivalente a la arquitectura CIF.
2. **Área de Preparación**:  Equivalente a las anteriores arquitecturas con la diferencia que ahora tiene un enfoque a la integración masiva de datos y generar una auditoría completa de los mismos.
3. **Enterprise Data Warehouse (EDW)**:  
   Se desarrolla el EDW pero con la estructura interna basada en Hubs, Satellites y Links.  
   Contiene dos capas:
   - **Raw Vault**: Almacena los datos de origen en estado crudo (a través de la estructura del modelado data vault), preservando su integridad y trazabilidad. 
   - **Business Vault**: Los datos se optimizan a través de transformaciones y reglas para los requisitos de la empresa.   
4. **Data Marts**:  
   La capa Data Marts es exactamente la misma que el datamart de CIF. Dado los datos modelados en una estructura de hub, satellites y links estos se pueden modelar a hechos y dimensiones.  
5. **Visualización**:  
   Equivalente a las anteriores arquitecturas. 

Como se puede observar en el flujo se siguen los pasos establecidos por Dan Linstedt:
```
   Extracción de datos -> Almacenamiento en RAW Vault -> Procesamiento del Business Vault -> Carga Data Marts -> Entrega de datos
```
<p align="center"><em>Flujo de sucesos en la arquitectura Data Vault diseñada</em></p>
<!-- <p align="center"> <img src="./imagenes/diagrama_arquitectura_DV.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/ymFrGkWW/diagrama-arquitectura-DV.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/ymFrGkWW/diagrama-arquitectura-DV.png)

### **EDW DV**
Para iniciar el proceso de diseño del EDW sabemos que tendremos dos capas: Raw Vault & Business Vault.  
El Raw Vault posee los datos crudos del/los sistemas fuente/s y la capa de negocio la transformación de estos con reglas de negocios aplicadas a las necesidades de la  empresa.  

El orden de diseño para cada capa es:
1. **Hubs**: Se representan las entidades claves junto a sus claves únicas. Contienen información de auditoría y metadatos.
2. **Links**: Se modelan las distintas relaciones que existan entre los hubs.
3. **Satellites**: Explicaran (con atributos descriptivos) las entidades representadas en los hubs o en las relaciones en los links.

El modelado seguirá las siguiente reglas de nomenclatura según:
- **Tipo de Estructura**
   - **Hub**: Prefijo "hub_"{nombre} (por ejemplo: hub_venta).
   - **Link**: Prefijo de link_{entidad_1|entidad_2} (por ejemplo: link_venta_producto).
      - En general todos los link modelados son binarios pero puede haber alguno que moldele una relacion ternaria. 
   - **Satellite**: Prefijo "sat_"{nombre}_detalle (por ejemplo: sat_producto_detalle).

- **Tipo de Columna**
   - **Metadata**:
      - **Sistema_Fuente**: Describe de qué sistema fuente vienen los datos. Para nuestro caso siempre será MySQL.   
      - **Fecha_Carga**: (TIMESTAMP) Describe cuando se creó/cargó el registro.   
   - **Hash**:
      - **HashDiff**: Almacena el hash de los atributos (sin contar la clave hash y el mismo HashDiff). Permite identificar de forma rápida los cambios en un registro.

- **Tipo Clave**
   - **Hash**: {nombre_entidad}Hk con tipo de dato VARCHAR(64).
   - **Natural**: Id{nombre_entidad} con tipo de dato INT.

#### **Raw Vault** 
Recordemos que tenemos 12 tablas de información del sistema fuente: 
- **Canal_venta**
- **Clientes**
- **Compra**
- **Empleado**
- **Gasto**
- **Producto**
- **Proveedor**
- **Sucursal**
- **Tipo_Producto**
- **TipoGasto**
- **Ventas**
- **dataset_geografia_argentina**

#### **Hub** 
El tipo de formato para modelar será a través del "Básico" junto al uso de Hash.   
Para modelar cada Hub del sistema fuente tomaremos su clave natural y le obtendremos su hash con el algoritmo SHA256.    
Solo nos interesa el conjunto de claves hash y natural.

Haremos esto con todas las tablas a excepción de dataset_geografia_argentina.

Luego simplemente para cada tabla su esquema contendrá dos atributos mas:
- Fecha_Carga
- Sistema_Fuente 

<!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_dv_hub_compra_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/bgjfbTx8/ejemplo-datamart-dv-hub-compra-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/bgjfbTx8/ejemplo-datamart-dv-hub-compra-adminer.png)
<p align="center"><em>Ejemplo de tabla hub_compra</em></p>


De esta simple forma ya tenemos resuelto el Hub.

#### **Links**  
Ahora debemos modelar las relaciones entre los distintos hubs. El tipo de formato para modelar será a través del "Básico" junto a con el uso de HashKey de cada entidad.  

Al observar el sistema fuente observamos que tenemos las relaciones:  
- **compra -> producto**
- **compra -> proveedor**
- **compra -> fecha**
- **empleado -> sucursal**
- **gasto -> fecha**
- **gasto -> sucursal**
- **gasto -> tipogasto**
- **venta -> canal**
- **venta -> cliente**
- **venta -> empleado**
- **venta -> entrega**
- **venta -> fecha**
- **venta -> producto**

Cada una de estas relaciones contendrá:
- Las claves Hash de cada Hub en la relación.
- La Fecha de Carga
- La Fuente de Datos.

<!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_dv_link_compra_fecha_adminer.png" width="auto" height="auto"> </p> -->
<p align="center"> <img src="https://i.ibb.co/MkXWPWWq/ejemplo-datamart-dv-link-compra-fecha-adminer.png" width="auto" height="auto"> </p>

[Link Imagen](https://i.ibb.co/MkXWPWWq/ejemplo-datamart-dv-link-compra-fecha-adminer.png)
<p align="center"><em>Ejemplo de tabla link_compra_fecha</em></p>

#### **Satellites**  
Por último observamos todos los atributos descriptivos de cada tabla.  
Los esquemas contendrán los siguientes atributos:
- La clave Hash que hace referencia al registro en el hub.
- HashDiff que es el hash de todos los atributos descriptivos separados por |.
  
> [!NOTE]   
> Por ejemplo:   
> En python podríamos usar generar_clave_hash('Buenos Aires|Matías Alvarez|Una Dirección X|27|Alguna Localidad|-80.1247|40.14247', 'sat_cliente').   
> Si aplicamos el mismo valor en la base de datos obtendremos exactamente el mismo valor de hash.

- Sistema_Fuente
- Fecha_Carga

Usando HashDiff podemos detectar cambios de forma rápida.  

Para facilitar el modelo de satélite se almacenará cada atributo descriptivo en una tabla para cada entidad.    
En la próxima capa se separa en distintos satellites si es necesario, por ejemplo, sat_cliente en RAW Data en la capa de Business Vault se tendrá sat_cliente_detalle y sat_cliente_direccion.     


#### **Business Vault** 
Esta capa sigue la misma estructura descrita en las lineas anteriores pero ahora los datos son transformados y se le aplican las reglas de negocios necesarias.  

En general lo que tendrá más cambios son los satellites donde algunas tablas cambiaran su esquema para contener nuevos atributos o eliminarlos (pasando a otras).
También se agregarán otros satellites como los detallados en el ejemplo con "sat_cliente".
Las tablas son renombradas de "sat_{nombre_entidad}" a "sat_{nombre_entidad}_detalle"

Algunas tablas agregadas son:
- **hub_tipo_sector_empleado**: Explica el sector para empleados.
- **hub_tipo_cargo_empleado**: Explica el cargo para empleados.
- **link_empleado_trabajo**
  
> [!NOTE]   
> Para el modelado de link_empleado_trabajo
> 
> ``` sql
> CREATE TABLE IF NOT EXISTS link_empleado_trabajo (
>  EmpleadoSectorCargoHk VARCHAR(64) PRIMARY KEY,
>  EmpleadoHk VARCHAR(64) NOT NULL,
>  SectorHk VARCHAR(64) NOT NULL,
>  CargoHk VARCHAR(64) NOT NULL,
>  Sistema_Fuente VARCHAR DEFAULT 'MySQL',
>  Fecha_Carga TIMESTAMP DEFAULT CURRENT_DATE
> );
> ```
> La forma de calcular el hash de EmpleadoSectorCargoHk es aplicar la función hash al combinado '{EmpleadoHk}|{SectorHk}|{CargoHk}'.   
> Como necesidad de esta arquitectura no reglas de integridad referencial físicas, sino, logicas.     
> <!-- > <p align="center"> <img src="./imagenes/ejemplo_datamart_dv_link_empleado_trabajo_adminer.png" width="auto" height="auto"> </p> -->
> <p align="center"> <img src="https://i.ibb.co/XxgpW2VB/ejemplo-datamart-dv-link-empleado-trabajo-adminer.png" width="auto" height="auto"> </p>
> 
> [Link Imagen](https://i.ibb.co/XxgpW2VB/ejemplo-datamart-dv-link-empleado-trabajo-adminer.png)    

- **sat_sector_empleado_detalle**
- **sat_cargo_empleado_detalle**
- **sat_empleado_sucursal_detalle_link**

> [!NOTE]    
> Satellite que explica una tabla link entre empleado y sucursal (cuanto gana y tipo de contrato).   
> Este modelo permite modelar aquellos empleados que trabajan en dos sucursales en una misma ciudad.    
> Por ejemplo, un empleado trabaja en "Palermo 1" Part Time solo el finde semana y Full Time el resto de la semana en "Palermo 2".  
> <!-- > <p align="center"> <img src="./imagenes/ejemplo_datamart_dv_sat_empleado_sucursal_detalle_link_adminer.png" width="auto" height="auto"> </p> -->
> <p align="center"> <img src="https://i.ibb.co/dNxsfhM/ejemplo-datamart-dv-sat-empleado-sucursal-detalle-link-adminer.png" width="auto" height="auto"> </p>
> 
> [Link Imagen](https://i.ibb.co/dNxsfhM/ejemplo-datamart-dv-sat-empleado-sucursal-detalle-link-adminer.png)    
> Su hash se basa en la combinación de hash entre "EmpleadoHk" y "SucursalHk".

- **sat_producto_detalle_{producto_especifico}**

Las transformaciones de las tablas satellites son:
- **sat_producto_detalle**:
   - Se transforman y estandarizan los valores.
      <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_dv_sat_producto_detalle_adminer.png" width="auto" height="auto"> </p> -->
      <p align="center"> <img src="https://i.ibb.co/0RFprx87/ejemplo-datamart-dv-sat-producto-detalle-adminer.png" width="auto" height="auto"> </p>

      [Link Imagen](https://i.ibb.co/0RFprx87/ejemplo-datamart-dv-sat-producto-detalle-adminer.png)
      <p align="center"><em>Ejemplo parcial de tabla sat_producto_detalle</em></p>
   - Se crean las tablas y agregan los detalles para los distintos tipos de productos especificos
      - **sat_producto_detalle_fuente_poder**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_dv_sat_producto_detalle_fuente_poder_adminer.png" width="auto" height="auto"> </p> -->
         <p align="center"> <img src="https://i.ibb.co/HL0kyRZt/ejemplo-datamart-dv-sat-producto-detalle-fuente-poder-adminer.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/HL0kyRZt/ejemplo-datamart-dv-sat-producto-detalle-fuente-poder-adminer.png)
         <p align="center"><em>Ejemplo parcial de tabla sat_producto_detalle_fuente_poder</em></p>
      
      - **sat_producto_detalle_motherboard**
      - **sat_producto_detalle_protector**
      - **sat_producto_detalle_memoria**
      - **sat_producto_detalle_lector_optico**
      - **sat_producto_detalle_gabinete**
      - **sat_producto_detalle_impresora**
      - **sat_producto_detalle_parlante**
      - **sat_producto_detalle_limpieza**
      - **sat_producto_detalle_disco_duro**
         <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_dv_sat_producto_detalle_disco_duro_adminer.png" width="auto" height="auto"> </p> -->
         <p align="center"><em>Ejemplo parcial de tabla sat_producto_detalle_disco_duro</em></p>
         <p align="center"> <img src="https://i.ibb.co/WN3Y96nj/ejemplo-datamart-dv-sat-producto-detalle-disco-duro-adminer.png" width="auto" height="auto"> </p>

         [Link Imagen](https://i.ibb.co/WN3Y96nj/ejemplo-datamart-dv-sat-producto-detalle-disco-duro-adminer.png)
      - **sat_producto_detalle_transporte**

- **sat_proveedor_detalle**
   - Se transforman y estandarizan los valores.
   - Se elimina los datos de geolocalización y se almacenan en la tabla:
      - **sat_proveedor_direccion_detalle**

- **sat_cliente_detalle**
   - Se transforman y estandarizan los valores.
   - Se elimina los datos de geolocalización y se almacenan en la tabla:
      - **sat_cliente_direccion_detalle**

- **sat_sucursal_detalle**
   - Se transforman y estandarizan los valores.
   - Se elimina los datos de geolocalización y se almacenan en la tabla:
      - **sat_sucursal_direccion_detalle**
      <p align="center"><em>Ejemplo de sat_sucursal_direccion_detalle</em></p>
      <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_dv_sat_sucursal_direccion_detalle_adminer.png" width="auto" height="auto"> </p> -->
      <p align="center"> <img src="https://i.ibb.co/7dMskyhf/ejemplo-datamart-dv-sat-sucursal-direccion-detalle-adminer.png" width="auto" height="auto"> </p>

      [Link Imagen](https://i.ibb.co/7dMskyhf/ejemplo-datamart-dv-sat-sucursal-direccion-detalle-adminer.png)

- Se transforman y estandarizan los valores de las tablas:
   - **sat_gasto_detalle**
   - **sat_empleado_detalle**
   - **sat_fecha_detalle**
      <!-- <p align="center"> <img src="./imagenes/ejemplo_datamart_dv_sat_fecha_detalle_adminer.png" width="auto" height="auto"> </p> -->
      <p align="center"> <img src="https://i.ibb.co/yc90vZdV/ejemplo-datamart-dv-sat-fecha-detalle-adminer.png" width="auto" height="auto"> </p>

      [Link Imagen](https://i.ibb.co/yc90vZdV/ejemplo-datamart-dv-sat-fecha-detalle-adminer.png)
      <p align="center"><em>Ejemplo de sat_fecha_detalle</em></p>
   - **sat_compra_detalle**
   - **sat_canal_venta_detalle**
   - **sat_sector_empleado_detalle**
   - **sat_venta_detalle**
   - **sat_tipo_gasto_detalle**
   - **sat_cargo_empleado_detalle**

### **Data Marts DV**
Para simplificar el proceso los Data Marts de esta arquitectura es análogo a los [data marts de la arquitectura CIF](#data-marts-cif).   
Estan definidos en la base de datos "datamart_dv" de ClickHouse.


## **Resumen y Conclusión**
A lo largo del proyecto vimos que es una base de datos, que son los gestores de bases de datos y como la unificación de estos crean un sistema de base de datos.   
Estos sistemas a su vez pueden tener dos casos de usos: "Operativos" y "Analíticos" clasificados como tipo "OLTP" y "OLAP", respectivamente.    
Cada uno de ellos tiene sus requerimientos de hardware, configuración, modelado de datos específicos, junto a otras especificaciones.   

En el proyecto utilizamos como vector general una base de datos operativa en MySQL que simulaba las distintas transacciones realizadas en el sistema de la empresa.  

> [!IMPORTANT]   
> En el mundo real no hubiéramos tenido esta única base de datos como sistema fuente, hubiéramos tenido varias y de distintas índoles.  

Luego pasamos al caso de uso "Analitico" donde empezamos a hablar de los almacenes de datos y cómo estos se diferenciaban por el tipo de sistema (OLAP), vimos que su enfoque dejaba de ser las operaciones diarias y pasaban al apoyo de decisiones basado en análisis de los datos que eran almacenados través de la combinación de distintas fuente de datos.   
Ahora también interesaba el historial de cambios de los datos por lo que deben ser almacenados.   
Toda esta combinación de características hacen que estas bases de datos se volvieran de un gran tamaño obligando a utilizar un enfoque de modelado dimensional para lograr el enfoque óptimo de análisis.

A medida que indagamos más en el tema nos encontramos que existen distintos tipos de almacenes de datos como los "generales" (no se llaman así pero quería hacer un "intento" de distinción. Siguen la filosofía descrita arriba), los corporativos (que funcionaban como una fuente única de la verdad para toda la organización, con un modelado normalizado o Data Vault), su versión "más pequeña o específica" los data marts o mercado de datos (que almacenaban un área específica del negocio o del departamento optando por datos agregado a través de un modelado dimensional) y por último los ODS (enfocados en las operaciones actuales y de corto plazo a través del almacenamiento en tiempo real para varios sistemas operativos a la vez).  

Cada uno tiene sus ventajas y desventajas.   

Por ejemplo, si hablamos en tiempo de implementación un almacén de datos corporativo puede tardan años ya que es proyecto a largo plazo: hay que diseñar correctamente todo el modelo de la base de datos con una orientación normalizada en una forma normal (mínima) de tercera forma.   

> [!NOTE]     
> Son muchos esquemas de tablas y todos ellos deben modelarse de forma correcta desde el inicio para evitar problemas, cambiar un esquema normalizado cuando ya esta implementado no es fácil, además, el modelo debe ser lo bastante general para poder aceptar nuevas entidades cuando aparezcan.   
> Por ejemplo: en el EDW de la arquitectura CIF la tabla ubicacion_entidad puede manejar todos los datos geográficos de cualquier entidad.   
> Así como puede modelar la ubicación de un cliente, de un proveedor, podría modelar la ubicación de un empleado o de una empresa de logística que utiliza la empresa, sin necesidad de hacer cambios en el esquema ni romper la normalización.   
> 
> Además de los mencionados hay que realizar toda la canalización de datos, desarrollar las arquitecturas ETL, etc.

Por otro lado, un almacén de datos general (DW) puede tardar solo unos meses y un data marts puede (como mínimo) implementarse solo en unas pocas semanas.     
Otro factor es la complejidad, el EDW es altamente complejo, el DW tiene una complejidad moderada y un data mart una complejidad baja a media.     
Como se mencionó en varias ocasiones a lo largo del proyecto lo que importa son las necesidades y caso de uso de la empresa.   

También vimos los distintos tipos de modelados de datos usados en la actualidad:   
El modelo normalizado que busca eliminar las redundancias de los datos a la vez que aumenta la integridad de los mismos y simplifica la actualización, eliminación e inserción de los datos a través de las distintas formas normales.  
Recordemos que son 6 formas (numeradas del 1 al 5 y que existe la forma normal de Boyce-Codd que está entre la tercera y cuarta).  
Cada normalización se encarga de solucionar un problema específico, por ejemplo, la 1NF eliminar grupos repetitivos a través del alcance atómico para cada atributo, la 2NF elimina la redundancia de datos que dependen solo de una parte de la clave facilitando las actualizaciones y asegurando la consistencia, la 3NF elimina todas las dependencia transitiva separándolas en otras tablas, etc.  

El modelado dimensional tiene como objetivo evitar la normalización de los datos usando los datos desnormalizado, esto le permite tener un mejor rendimiento ya que no le hace falta utilizar la clausura JOIN para unir las distintas tablas (aunque depende del esquema del modelo dimensional).   
La estructura de las tablas cambian, ahora se utilizan las tablas de hechos (que almacenan medidas y hechos transaccionales) y de dimensiones (que almacenan descripciones), cada tipo tablas tiene sus propios tipos.   
Alguno de los atributos de las tablas de dimensiones pueden cambiar a medida que pasa el tiempo.   
Para tener un mejor control de análisis existen distintas estrategias que permiten conocer el valor que tuvo algún atributo en particular de forma histórica, parcial (su versión anterior) o incluso no saber que valor tenia.  

Por último vimos el modelado Data Vault que resultaba útil en escenarios de integración de datos complejos, gobernanza, rastreabilidad, flexibilidad, adaptabilidad y escalabilidad.  
El mismo es recomendable en entornos donde los datos provienen de múltiples fuentes y donde la agilidad para adaptarse a cambios es crucial.    
La forma de estructurar esto era a través de Hubs (representan las entidades clave de negocio), Links (modelan las relaciones entre diferentes Hubs) y Satellites (contienen los atributos descriptivos de las entidades representadas en los Hubs o de las relaciones en los Links).  
Luego con los años sale una nueva versión denominada Data Vault 2.0 que trae nuevos cambios enfocados en los sistemas de almacenamientos actuales, ya dejando de ser un modelado y volviéndose una metodología o una arquitectura (como lo tratamos en el proyecto).   

Una vez visto los distintos tipos de almacenes de datos y las distintas formas de modelarlos en los mismos nos encontramos con las arquitecturas a implementar según los requerimientos de una empresa.   
Cada arquitectura contiene un conjunto de capas a desarrollarse y se enfoca en distintos requerimientos.

La arquitectura CIF (Corporate Information Factory) es un enfoque integral para la gestión y análisis de datos dentro de una organización buscando ofrecer una visión corporativa unificada. Fue creado por Bill Inmon.  
Para lograr este objetivo se integran datos de múltiples sistemas operacionales garantizando la calidad, consistencia y disponibilidad de los datos.  
Implementar un CIF de principio a fin es altamente costoso monetariamente, en tiempo y en complejidad.    
La idea es que los distintos sistemas fuentes alimenten al almacén de datos corporativo (usando un modelo mínimo en 3NF o Data Vault) y luego se utilice el EDW para alimentar los distintos Data Marts.   
Este flujo de construcción y consumición de datos es el enfoque Top-Down.  

> [!TIP]     
> Si la empresa lo requiere puede implementarse un ODS.    

Luego, el EDW y los Data Marts pueden ser consumidos a través de los distintos clientes a través de la capa de disponibilidad y entrega de datos.   
Debe utilizarse en empresas donde es necesario consolidar datos de múltiples áreas funcionales y generar reportes corporativos completos.    

La arquitectura Multidimensional (MdA) es un enfoque creado por Ralph Kimball que aborda los datos de interés de la empresa para tomar decisiones basadas en las mismas.  
El enfoque de construcción es Bottom-Up que indica que se utilizan Data Marts Independientes que almacenarán procesos empresariales de importancia ignorando cualquier otro tipo de dato. El objetivo es el análisis departamental rápido.       
Finalmente estos Data Marts (que utilizan un modelado dimensional) se integrarán/unificaran para dar vida al EDW, esta integración se logra a través de la unión de las dimensiones conformadas de cada datamart y sus respectivas tablas de hechos.   

> [!TIP]  
> Recordar que muchas veces la implementación del EDW no será de tipo físico si no que lógico.  

El costo de implementación es inferior al CIF con una alta flexibilidad y un mantenimiento moderado.    
La complejidad de implementación si bien no es baja es moderada.   
Debe utilizarse para aquellas empresas medianas que necesitan un análisis rápido y flexible de datos en áreas funcionales específicas en busca de insights rápidos.

La arquitectura Data Vault estaba enfocada en el almacenamiento y gestión de grandes volúmenes de datos en ambientes complejos y de rápido cambio, con un enfoque en la historización completa de estos.  
También utiliza un enfoque Top-Down donde el EDW es modelado bajo la estructura de Hubs, Links y Satellites en dos tipos de capas: La capa RAW donde se almacenan los datos en su formato original y la capa business donde se almacenan los datos en sus estructuras pero con transformaciones, estandarizaciones y sus respectivas reglas de negocios aplicadas.     
Su capa de presentación utiliza Data Marts dependiente del EDW con modelados dimensionales.   
Desde un punto de vista de costos de implementación es igual o más caro que el MdA, su mantenimiento es alto desde el inicio, pero a medida que pasa el tiempo se vuelve más fácil (esto se debe a la capacidad de manejar cambios sin grandes modificaciones).   
Ofrece una alta flexibilidad a cambios junto a la integración e historización completa pero su implementación puede ser compleja.
Debe utilizarse en empresas con sistemas complejos que cambian rápidamente sumado a una necesidad critica de auditar el sistema completo junto a todos los cambios en todo momento.   

De esta forma aprendimos que según el caso de uso de cada empresa, sus características (como tamaño), y sus distintas necesidades podemos proveer un conjunto de diseños arquitectónicos correctos, eficientes, escalables y robustos para complacer todas esas necesidades.   
En caso de no utilizar una arquitectura completa podemos abstraernos a los conceptos fundamentales de modelados de datos para resolver de mejorar manera cualquier necesidad en un sistema de almacenamiento, sea operativo o analitico.  
Como mencione durante todo el proyecto, lo importante son los casos de usos y las necesidades, si bien hay que tener un foco en la escalabilidad y en la flexibilidad no hay necesidad de complejizar una situación a través de soluciones "modernas" o por un "porque sí".   
Lo que se necesita con una pizca correcta de flexibilidad y escalabilidad será mejor que una solución que permita manejar una gran cantidad de casos de usos donde al final de su vida útil no se haya amortizado el gasto, tiempo, mantenimiento y gestión del mismo.   

## **Ejecución Del Proyecto**
Para ejecutar el proyecto simplemente debe utilizar el gestor desarrollado para el mismo que se encuentra en la raíz bajo el nombre "gestor_proyecto.sh".  
Para una mayór profundidad visite (o re visite) la [sección especificada del mismo](#gestor-del-proyecto).

Resumidamente:
``` bash
  # Descarge el proyecto en su carpeta /home y cambie su nombre por uno mas simple.
  $ mv $UBICACION_RAIZ_DEL_PROYECTO /home/proyecto_matias_alvarez_arq_dw # No necesariamente debe cambiarlo
                                                                         # Pero hay caso que la ruta si tiene simbolos extraños y espacios
                                                                         # Hace que el gestor pueda fallar

  $ cd $UBICACION_RAIZ_DEL_PROYECTO # Debe estar en la carpeta raíz del proyecto.
  $ chmod +x gestor_proyecto.sh

  # Instala el proyecto e inicia todos los servicios.
  $ ./gestor_proyecto.sh instalar_iniciar

  # Muestra la URLs para Adminer & Dbeaver Cloud.
  $ ./gestor_proyecto.sh ver_urls_webui

  # Muestra la información de los contenedores.
  $ ./gestor_proyecto.sh ver_info_contenedores # De acá le importará el nombre de host y las credenciales
  
  # Desinstala el proyecto completamente (junto a cualquier dato y almacenamiento).
  $ ./gestor_proyecto.sh desinstalar
```

> [!TIP]  
> Ignore el símbolo '$'. Solo indica que es un comando a ejecutarse en la terminal.   

### **¿Qué hacer si el gestor falla?**
En caso de que el gestor del proyecto no funcione por cualquier razón puedes ejecutar en orden las siguientes líneas:   
Dado el caso donde se haya cambiado el nombre de los comandos o su funcionalidad, utilice su versión equivalente a la descrita aca abajo.  

``` bash
  # [Construir los servicios]
  $ docker compose up --build --no-start # Si usa solo docker compose up es altamente probable que tenga problemas con MySQL

  # [Iniciar los servicios] NOTA: es posible que deba eliminar el simbolo '\' y mantener todo n una sola línea
  $ docker start mysql_proyecto_matias_alvarez_arq_y_modelado \
                 postgres_edw_proyecto_matias_alvarez_arq_y_modelado \
                 postgres_dv_proyecto_matias_alvarez_arq_y_modelado  \
                 clickhouse_proyecto_matias_alvarez_arq_y_modelado \
                 dbeaver_proyecto_matias_alvarez_arq_y_modelado \
                 adminer_proyecto_matias_alvarez_arq_y_modelado

  # [Ruta Inicial]
  #  -> Inicialmente asumimos que se ejecutan los scripts DDLs y de carga en cada contenedor (excepto MySQL)

  # [Esperar MySQL y Reiniciar] 
   # MySQL es especial, debe darse su tiempo y hay que reiniciarlo para que funcione correctamente la configuración y carga del sistema fuente
   $ sleep 30 && docker restart mysql_proyecto_matias_alvarez_arq_y_modelado && sleep 30
   # Se inicia el proceso de carga del sistema fuente en MySQL
   $ docker exec -ti mysql_proyecto_matias_alvarez_arq_y_modelado bash -c "./home/scripts/bash/gestionar_mysql.sh"

  # Ingrese a las WebUI de Adminer o DBeaver Cloud para observar si se cargo todo correctamente.
  # NOTA: Debe leer la sección "Credenciales Del Proyecto" y 
  #                            "Explicación de las plataformas de base de datos" 
  #       para interactuar con los servicios.

  # Ingresar a Adminer:
  http://localhost:10002 
  # Ingresar a DBeaver:
  http://localhost:8147/

  # En caso que no pueda usar localhost y deba utilizar su IP local ejecute
  $ hostname -I | awk '{print $1}' # El valor retornado debe usarlo en reemplazo de "localhost"

  # Si observa todas las tablas cargadas, haga todas las interacciones, observaciones y necesidades de su interés
  # Cuando lo considere oportuno, desinstale el proyecto
  $ docker compose down -v # No se olvide el -v que elimina los volúmenes asociados a los contenedores!

  # ---------------------------------------------------
  # [EN CASO DE ERROR]
  # ---------------------------------------------------

  # Si no observa las tablas cargadas, hay que detectar el error
  $ docker logs NOMBRE_SERVICIO_QUE_NO_TIENE_LAS_TABLAS

  # Lea detenidamente los logs hasta observar algo como
    # Error de tipo "Error de carga {TABLA_X}" -> falló el script de carga (ejecute solución 1) 
    # Error de tipo "Base de datos no existente" o "Tabla no existente" -> fallo la ejecución del script DDL (ejecute solución 2)

  # [Solución 1: Se crearon las tablas pero no se cargaron]
   # ClickHouse
   $ docker exec -ti clickhouse_proyecto_matias_alvarez_arq_y_modelado bash -c "./docker-entrypoint-initdb.d/01-cargar_tablas.sh"

   # Postgres EDW [CIF]
   $ docker exec -ti postgres_edw_proyecto_matias_alvarez_arq_y_modelado bash -c "psql -U postgres -d proyecto_matias_alvarez -f /docker-entrypoint-initdb.d/01-poblar_tablas_csv.sql"

   # Postgres EDW [Data Vault]
   $ docker exec -ti postgres_dv_proyecto_matias_alvarez_arq_y_modelado bash -c "psql -U postgres -d proyecto_matias_alvarez -f /docker-entrypoint-initdb.d/01-poblar_tablas_csv.sql"

  # [Solución 2: No se ejecutó el DDL y por ende tampoco se cargaron las tablas]
   # Para Postgres EDW [CIF]
   $ docker exec -ti postgres_edw_proyecto_matias_alvarez_arq_y_modelado bash -c "psql -U postgres -d proyecto_matias_alvarez -f /docker-entrypoint-initdb.d/00-bd_tablas_y_usuarios.sql"

   $ docker exec -ti postgres_edw_proyecto_matias_alvarez_arq_y_modelado bash -c "psql -U postgres -d proyecto_matias_alvarez -f /docker-entrypoint-initdb.d/01-poblar_tablas_csv.sql"

   # Para Postgres EDW [Data Vault]
   $ docker exec -ti postgres_dv_proyecto_matias_alvarez_arq_y_modelado bash -c "psql -U postgres -d proyecto_matias_alvarez -f /docker-entrypoint-initdb.d/00-bd_tablas_y_usuarios.sql"

   $ docker exec -ti postgres_dv_proyecto_matias_alvarez_arq_y_modelado bash -c "psql -U postgres -d proyecto_matias_alvarez -f /docker-entrypoint-initdb.d/01-poblar_tablas_csv.sql"

   # Para ClickHouse
   $ docker exec -ti clickhouse_proyecto_matias_alvarez_arq_y_modelado bash -c "clickhouse-client --multiquery < /docker-entrypoint-initdb.d/00-DDL.sql"
   $ docker exec -ti clickhouse_proyecto_matias_alvarez_arq_y_modelado bash -c "chmod +x /docker-entrypoint-initdb.d/01-cargar_tablas.sh && ./docker-entrypoint-initdb.d/01-cargar_tablas.sh"

   # Para MySQL
   $ docker exec -ti mysql_proyecto_matias_alvarez_arq_y_modelado bash -c "mysql -u root -p'Mysql_p4ssw0rd2024' < '/docker-entrypoint-initdb.d/00-mysql_ddl_y_tcl.sql'"
   $ docker exec -ti mysql_proyecto_matias_alvarez_arq_y_modelado bash -c "./home/scripts/bash/gestionar_mysql.sh"
```

## **Otros Proyectos**   
En esta sección encontrará los distintos proyecto que he realizado, puede ver el de su interés o aquellos que permiten solucionar alguna problematica de su empresa.   
Cada uno de ellos representan arquitecturas de referencia diseñadas específicamente para resolver problemáticas empresariales reales como: lentitud en procesos de datos, mala gobernanza o calidad de datos después de aplicar procesos de transformación, reporting inconsistente, infraestructuras frágiles y con falta de escalabilidad, problemas disponibilización de datos, patrones correctos de modelados, almacén de datos correcto para su caso de uso y su implementación, migración a entornos big data, etc.   

Cada desarrollo ofrece una solución completa (end-to-end), robusta y eficiente, implementada con tecnología de vanguardia y explicada en detalle desde el principio hasta el final.    
Encontrarás documentación exhaustiva que cubre la toma de decisiones, diseño arquitectónico, selección de tecnologías y proceso de implementación, complementada con fundamentos teóricos para facilitar su comprensión tanto para perfiles técnicos como de negocio.  
Puede utilizar la tabla de contenido para avanzar a las secciones de su interés y observar las imagenes de ejecución real del proyecto a medida que avanza en el.   

Todos los proyectos se resuelven de forma automatizada ya que incorporan un gestor CLI que automatiza completamente el despliegue, configuraciones, operaciones y cualquier otra necesidad.    
De esta forma con un solo comando cualquier usuario puede tener el sistema funcionando en minutos, sin necesidad de intervención manual o conocimiento técnico especializado, permitiendo evaluar la solución en condiciones reales de operación.

Recuerde que estas implementaciones no son solo demostraciones técnicas, sino propuestas prácticas y extrapolables que muestran diferentes enfoques para resolver desafíos complejos en entornos empresariales.

Le invito a explorar los repositorios para descubrir cómo estas soluciones pueden aplicarse en su contexto específico.   

Estos Proyectos son:

- **Plataforma de Datos Empresarial: Pipeline E2E, ETL Vectorizado, Orquestación Airflow, DW Dimensional y BI**
    Enfocado para organizaciones que enfrentan desafíos críticos en la gestión integral de datos empresariales, donde la información proveniente de múltiples fuentes operativas (ventas, compras, proveedores, empleados, gastos) converge sin una estrategia unificada.   
    Estas empresas sufren consecuencias directas como reporting inconsistente entre áreas, procesos ETL manuales que consumen días de procesamiento y son propensos a errores, falta de visibilidad unificada del negocio para la toma de decisiones estratégicas, y arquitecturas frágiles sin automatización que imposibilitan la escalabilidad.   
    La incapacidad para transformar datos crudos distribuidos en inteligencia accionable impacta directamente en la ventaja competitiva y eficiencia operacional, generando pérdidas financieras por decisiones basadas en información desactualizada o incompleta.

    La solución implementa una plataforma de datos empresarial completa que transforma datos operativos en inteligencia estratégica mediante un pipeline E2E automatizado.   
    El núcleo tecnológico integra un framework ETL modular en pandas con procesamiento vectorizado que acelera transformaciones en 40% y mejora la calidad de datos en 85%, procesando datasets heterogéneos (CSV, XLSX, etc) con detección automática de encoding y separadores (en caso de ser necesario).   
    La orquestación con 5 DAGs complejos en Apache Airflow logra 70% de mejora en velocidad mediante procesamiento concurrente y automatiza +20 horas semanales de trabajo manual, mientras el data warehouse dimensional Kimball implementado en SQL Server con SCD Tipo 2 optimiza el rendimiento de consultas en 60% y garantiza historización completa.

    La arquitectura en capas segmenta responsabilidades mediante redes Docker especializadas, donde la capa de orquestación gestiona Airflow con metadatos en MySQL y procesamiento Python, la capa de almacenamiento implementa el DW con modelo dimensional y sistema de comunicación event-driven, y la capa de visualización proporciona BI self-service con Apache Superset.   
    El sistema identifica y corrige 95% de incidencias en tiempo real mediante validación multi-capa que incluye detección de outliers por método IQR, gestión avanzada de duplicados (directos y no directos) con trazabilidad completa, normalización de formatos geográficos y desnormalización inteligente de fechas, nombres, productos y sociedades.

    La innovación clave incluye el sistema de comunicación event-driven mediante Listener Python que garantiza coordinación síncrona entre Airflow y SQL Server a través de base de datos dedicada, permitiendo solicitudes de creación de infraestructura, procesamiento de áreas de preparación y carga dimensional con confirmación de estado en tiempo real.   
    El framework de calidad establece data lineage completo desde datos brutos hasta dashboards ejecutivos mediante columnas de auditoría especializadas (Error_{campo}, {ID}_Actualizado, {ID}_Correcto), mientras el gestor CLI (en python usando el modulo Click) automatiza el ciclo de vida completo desde despliegue containerizado hasta operaciones de DAGs y monitoreo de servicios.

    Métricas de impacto cuantificables reportan procesamiento de 11 datasets empresariales con +50 atributos mediante +15 scripts especializados, eliminación de 20 horas semanales de trabajo manual, identificación y corrección de 12 tipos de errores críticos con trazabilidad completa en tablas auxiliares (tbl_errores), y establecimiento de un nuevo estándar de confiabilidad para la toma de decisiones ejecutivas.    
    La plataforma proporciona capacidades de self-service para usuarios no técnicos mediante dimensiones y hechos conformados en esquema estrella con Enterprise Bus Matrix definido, mientras el sistema de comunicación garantiza resiliencia mediante patrón productor-consumer con tabla de mensajes y estados (pendiente/procesado, OK/FAIL/ALREADY DONE).

    Tecnologías: Python 3.11-3.12, Apache Airflow 2.10.3, SQL Server 2022, MySQL 8.4.3, Apache Superset 3.1.3, Docker 26.1.1, con componentes especializados de procesamiento (pandas 2.1.4, numpy 1.26.3, chardet, openpyxl), almacenamiento (modelo dimensional Kimball, SCD Tipo 2, triggers, procedimientos almacenados, tablas auxiliares), orquestación (DAGs con BranchPythonOperator, TriggerDagRunOperator, PythonOperator y BashOperator) y sistema de comunicación (Listener). 

- **Enterprise Data Factory: ETL Automatizado Y Análisis Dimensional**     
    Enfocado a empresas de distribución multicanal con graves problemas de calidad de datos que le impiden la realización de análisis confiables, creando reporting inconsistente entre áreas, con realización de procesos ETL manuales propensos a errores que consumen días de procesamiento, y falta de visibilidad unificada del negocio para la toma de decisiones estratégicas.      
    Es la versión paralela de "Plataforma de Datos Empresarial: Pipeline E2E, ETL Vectorizado, Orquestación Airflow, DW Dimensional y BI" pero utilizando otras tecnologías.   

    Se abordará una arquitectura frágil sin automatización, con fuentes de datos dispersas en formatos inconsistentes, duplicados críticos en registros maestros, falta de integridad referencial, y incapacidad para escalar procesamientos que realizan transformaciones manuales sin trazabilidad de errores que generaban desconfianza en los datos.       
    Se implementa una plataforma ETL industrializada que transforma los procesos manuales en flujos automatizados, reduciendo tiempos de procesamiento de días a minutos mediante grupos especializados en Apache NiFi con transformaciones multi-estrategia (ANSI SQL, Groovy, RecordPath y Expresiones REGEX).      
    Cada FlowFile es enriquecido con metadatos dinámicos que permiten enrutamiento automático y procesamiento contextual a través del lenguaje de expresión NiFi, permitiendo bifurcaciones condicionales y manejo granular de errores.        
    Se implementa controladores especializados para las conexiones JDBC optimizadas y la creación de esquema y serialización eficiente.      
    Los esquemas serán capas dinámica progresivas (Inicial, Intermedio, Final) que se adaptan a cada etapa de transformación manteniendo integridad de datos.     
    Cada transformación mantiene trazabilidad completa mediante columnas de error especializadas que permiten auditar el cambio de cada dato desde su origen hasta el modelo dimensional, facilitando la identificación de problemas upstream y la recuperación de falsos positivos.
    Se configura la infraestructura para procesamiento masivo sin pérdida de datos.    
    Se diseña e implementa un DW a través del modelado dimensional propuesto por Kimball con historización completa a través de SCD Tipo 2 mediante triggers automatizados y Enterprise Bus Matrix, logrando 92% de mejora en calidad de datos mediante normalización de formatos y gestión avanzada de duplicados (directos y no directos).   
    Toda esta información permite el BI self-service con Apache Superset, que ya estará configurado, con las credenciales y base de datos a consultar.   
    Sistema completamente autogestionado con gestor Bash que orquesta ciclo completo desde despliegue containerizado, la carga del template al canvas, configuración necesario para cada servicio, etc.  

    Tecnologías: Docker, Apache NiFi 1.27, SQL Server 2022, Apache Superset 3.1.3, Adminer 5.3.0, Bash 5.2.21.
    
- **Infraestructura Big Data: Cluster Hadoop & Estrategías De Migración Multi-Herramienta**     
    Enfocado para organizaciones con data warehouses tradicionales que enfrentan limitaciones críticas de escalabilidad cuando los volúmenes de datos superan la capacidad de sistemas relacionales convencionales.   
    La migración hacia entornos Big Data representa un desafío técnico complejo que consume meses de planificación y ejecución, con altos riesgos de interrupción operativa y pérdida de integridad de datos.   
    La falta de estrategias de migración probadas genera incertidumbre en la transición, mientras la carencia de interfaces unificadas limita el acceso a datos distribuidos para equipos de negocio.    
    La dependencia de soluciones propietarias incrementa costos de licenciamiento y reduce flexibilidad arquitectónica, afectando la capacidad de adaptación a nuevas fuentes de datos y casos de uso analítico.

    Se diseña e implementa una plataforma Big Data enterprise que migra data warehouse dimensional completo desde SQL Server hacia arquitectura distribuida mediante cluster Hadoop pseudo-distribuido implementado desde binarios oficiales.    
    La solución consolida +12 servicios especializados incluyendo Hadoop 3.4.1 con NameNode, 3 DataNodes, ResourceManager y NodeManager configurados con replicación triple y tolerancia a fallos N-1.    
    El data warehouse distribuido se implementa con Apache Hive 3.1.3 y metastore PostgreSQL 17.5, proporcionando capacidad SQL sobre datos en HDFS.    
    Se desarrollan 3 estrategias de migración optimizadas: Apache Sqoop para transferencia batch masiva mediante MapReduce logrando 5x mayor velocidad que ETL tradicional, Apache NiFi para orquestación visual con capacidades de streaming que reduce tiempo de desarrollo en 60%, y BCP para transferencias críticas de alto rendimiento.    
    La arquitectura incluye Apache Hue como interfaz unificada que permite a equipos de negocio realizar análisis de forma autónoma sin dependencia de especialistas técnicos.    
    La automatización completa con Docker reduce tiempos de despliegue en 80% mediante gestor Bash que gestiona todo el ciclo de vida desde construcción hasta migración, estableciendo base escalable para analytics a nivel petabyte con configuración de memoria optimizada (4GB Map, 8GB Reduce) y balanceador de cluster con threshold del 10%.

    Tecnologías: Apache Hadoop 3.4.1, Apache Hive 3.1.3, Apache Sqoop 1.4.7, Apache NiFi 1.27, Apache Hue 4.11.0, PostgreSQL 17.5, SQL Server 2022, Docker, Bash 5.2.21, pgAdmin 4.

- **Enterprise Streaming Platform - Arquitectura Kappa: Procesamiento En Tiempo Real Para Mu Online**       
   Enfocado para organizaciones que enfrentan desafíos críticos en la transformación de flujos masivos de datos operativos en inteligencia empresarial accionable en tiempo real.    
   Empresas que dependen de plataformas digitales y sistemas transaccionales sufren consecuencias directas por la incapacidad de procesar eventos en tiempo real como: pérdida de oportunidades de monetización por falta de personalización inmediata, experiencias de usuario subóptimas que impactan retención, toma de decisiones reactiva basada en datos históricos en lugar de insights actualizados, e ineficiencias operativas por arquitecturas batch tradicionales que introducen latencias de horas o días.    
   El status quo de procesamiento por lotes limita la capacidad de reaccionar a patrones emergentes y comportamientos críticos, mientras la falta de escalabilidad en sistemas monolíticos impide manejar picos de carga impredecibles, resultando en pérdida de datos valiosos y erosión de la ventaja competitiva.   

   La solución implementa una plataforma de streaming enterprise que redefine el procesamiento de eventos mediante arquitectura Kappa completa, transformando datos operativos en inteligencia empresarial sub-minuto.    
   El núcleo tecnológico integra un cluster Kafka 3.7.2 con protocolo KRaft que elimina la dependencia de ZooKeeper garantizando 99.95% de disponibilidad y throughput de +10K eventos/segundo y menos gasto de recursos y fallos de un solo punto al evitar ZooKeeper, Apache Spark 3.5.7 con Structured Streaming para procesamiento exactly-once con micro-lotes de 30 segundos, y Delta Lake 3.3.2 con transacciones ACID y time travel para análisis históricos.     
   Un simulador avanzado modela entidades complejas con coherencia fuerte a través de pseudo-ORM personalizado y sistema de caché LRU que reduce consultas a base de datos en 80%, mientras la arquitectura sigue el flujo completo desde generación de eventos hasta almacenamiento multi-capa con MongoDB para auditoría paralela.   

   La automatización integral abarca gestor Bash unificado con comandos para despliegue completo en 5 minutos, orquestación Docker con 8 servicios containerizados y health checks automáticos, sistema de logs asíncrono con reducción del 70% en impacto I/O, y checkpointing robusto para garantizar procesamiento exactly-once.     
   Las innovaciones en gestión de datos incluyen coherencia fuerte sin distributed transactions mediante patrón CQRS optimizado, cache warming predictivo  basado en patrones temporales (precarga la memoria caché con datos que se espera que se necesiten), schema evolution sin downtime para migración gradual en streaming, graceful degradation que mantiene funcionalidad crítica durante fallos parciales y graceful shutdown para apagado seguro.     

   Las capacidades de escalabilidad demuestran escalado horizontal ilimitado para picos de carga con distribución automática, tolerancia a fallos N-1 en cluster Kafka con replicación factor 3, procesamiento distribuido en cluster Spark, y almacenamiento multi-capa que separa operacional, RAW y procesado.     

   Tecnologías: Python 3.12, Apache Kafka 3.7.2 (KRaft), Apache Spark 3.5.7, Delta Lake 3.3.2, MongoDB 8.0.9, SQLite3, Docker 28.2.2, Bash 5.2.21, con componentes especializados de procesamiento (Structured Streaming, Micro-batches, Watermarks), almacenamiento (Delta Lake ACID, MongoDB Document Store), mensajería (Kafka KRaft Cluster, Exactly-Once Semantics), y dependencias críticas como Spark SQL Kafka 0.10, Delta Spark, y Kafka Clients.

- **Sistemas de Replicación MySQL Enterprise: Alta Disponibilidad, Escritura y Automatización Avanzada**    
    Enfocado para organizaciones que dependen de bases de datos críticas que enfrentan desafíos operativos severos en gestión de alta disponibilidad y escalabilidad.   
    Las configuraciones manuales de replicación consumen horas de especialistas y son propensas a errores humanos que generan downtime costoso.   
    La falta de automatización en failover y recuperación ante desastres impacta directamente la continuidad del negocio, mientras la incapacidad para escalar dinámicamente limita el crecimiento y adaptación a demandas fluctuantes.   
    Sistemas legacy sin monitoreo unificado imposibilitan la detección temprana de problemas, generando pérdidas financieras por interrupciones no planificadas y afectando la experiencia del usuario final.   

    Se diseña e implementa una plataforma enterprise de replicación MySQL que redefine la gestión de bases de datos distribuidas mediante automatización integral.   
    La misma implementa 4 arquitecturas avanzadas (Maestro-Esclavo, Maestro-Maestro, Circular, Grupo) con capacidades de failover automático en menos de 30 segundos y sistema de versionado con snapshots para rollback inmediato, también permite configurar el nivel de sincronización.       
    La solución combina scripts Bash que reducen despliegues de horas a segundos y eliminan 90% de errores de configuración manual, con framework Python especializado que aplica patrones Singleton y Observer para validación de consistencia transaccional entre nodos.   
    La arquitectura diferenciadora incluye sistema de gestión de ciclo de vida completo que automatiza configuración, operación y mantenimiento de clusters, escalado dinámico de 1 a 9 nodos con distribución inteligente de carga y tolerancia a fallos N-1, stack de monitoreo enterprise con Prometheus, Grafana y cAdvisor que reduce detección de problemas en 70% mediante métricas en tiempo real, implementación de replicación por grupo con algoritmos de consenso para alta disponibilidad automática, e integración MySQL Router con AdminAPI e InnoDB Cluster para enrutamiento inteligente de conexiones.   
    Los procesos de automatización clave abarcan configuración automática de métodos de replicación (Bin-Log y GTID) según topología, bootstrapping inteligente que adapta procedimientos por tipo de nodo y modelo, sistema de backups versionado con gestión de estados y recuperación granular, y framework de testing que valida consistencia transaccional y detecta inconsistencias pre-producción.    
    Métricas de impacto cuantificables: 90% reducción en errores de configuración, failover automático en menos de 30 segundos, 99.95% uptime, 40% mejora en rendimiento de escritura, 70% reducción en tiempo de detección de problemas.

    Tecnologías: MySQL 8.4.3 (Server, Router, Shell, AdminAPI), Docker, Python 3.10-3.12, Bash 5.1.16, Prometheus 3.2.0, Grafana 11.5.2, cAdvisor 0.49.1, SQLAlchemy, MySQL-Connector-Python, Docker-Compose
    
- **Disponibilización De Datos - API de catálogo de contenido: EDA, canalización ETL y FastAPI con Redis**      
    Enfocado para aquellas organizaciones que manejan grandes volúmenes de datos distribuidos que enfrentan desafíos críticos en la disponibilización de información para la toma de decisiones.   
    Que pueden todavía tener procesos manuales de transformación que consumen tiempo y son propensos a errores, mientras la falta de una API unificada limita la integración con sistemas corporativos y la experiencia de usuario final.   
    La latencia en consultas impide análisis en tiempo real y reduce la capacidad de respuesta operativa, generando reporting inconsistente entre áreas y duplicación de esfuerzos en el procesamiento de datos.   
    Esta incapacidad para acceder a información confiable y actualizada impacta directamente en la ventaja competitiva y la eficiencia operacional.

    De esta forma se implementa una solución end-to-end que transforma datos crudos distribuidos en información estructurada y disponible mediante API REST de alto rendimiento con las mejores practicas.    
    La arquitectura orientada a servicios integra un pipeline ETL automatizado con Python y Pandas que procesa miles de registros aplicando reglas de calidad basadas en análisis exploratorio (EDA) comprehensivo, eliminando valores nulos, duplicados y redundancias mediante normalización de formatos y corrección de inconsistencias, logrando 85% de mejora en calidad de datos.    
    Se diseña e implementa modelo relacional avanzado en PostgreSQL con 15 tablas normalizadas que capturan relaciones complejas entre entidades sin redundancia.    
    La API FastAPI modular con +20 endpoints organizados en dominios funcionales implementa validación estricta con Pydantic, inyección de dependencias y documentación OpenAPI automática.    
    El sistema de caché Redis con políticas de expiración diferenciadas optimiza acceso a datos frecuentes, reduciendo latencia de segundos a milisegundos y mejorando rendimiento en 60% para consultas concurrentes.    
    La solución completa se containeriza con Docker y se automatiza mediante gestor Bash unificado que orquesta el ciclo completo desde transformación hasta despliegue, incluyendo sistema resiliente con reintentos automáticos y degradación elegante ante fallos de servicios dependientes.

    Tecnologías: Docker, Python 3.12, PostgreSQL 17, FastAPI, Redis, SQLAlchemy ORM, Uvicorn, Pydantic, FastAPI-Cache2, Pandas, PickleCoder, Bash 5.2

> [!TIP]   
> Si tienes alguna duda o quieres hacer networking puedes agregarme:  
> - [**Linkedin**](https://www.linkedin.com/in/matias-alvarez-g/)


