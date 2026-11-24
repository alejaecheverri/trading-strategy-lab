# Trading Strategy Lab

Sistema para probar de forma automática estrategias de trading publicadas en TradeZella y estimar en qué empresa de fondeo conviene ejecutarlas.

## Arquitectura
Pipeline con arquitectura medallion:
- **Bronze:** datos crudos (precios históricos, catálogo de estrategias, reglas de empresas de fondeo).
- **Silver:** datos limpios y estandarizados (zona horaria única, contratos de futuros continuos).
- **Gold:** trades del backtest, métricas por estrategia y probabilidad de pasar cada prueba.

## Estado
En construcción. Fase actual: catálogo y clasificación de estrategias.

## Herramientas
## Herramientas
SQL, Python, Git y GitHub, Snowflake, dbt, Databricks, PySpark.