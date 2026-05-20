# 📊 Pipeline ETL Automatizado y Analítica Inferencial en Python

Este proyecto implementa un flujo de trabajo **ETL (Extract, Transform, Load)** automatizado utilizando programación funcional en Python. Está diseñado para simular el procesamiento de datos reales de consumo masivo, resolver problemas de calidad de datos y realizar pruebas estadísticas de hipótesis.

## 🚀 Características Principales
* **Ingesta de Datos:** Generación controlada de un dataset sintético con introducción probabilística de valores nulos (MCAR).
* **Limpieza e Imputación Inteligente:** Sustitución de valores faltantes mediante la mediana segmentada por categoría de producto y remoción de outliers empleando el criterio estadístico de *Z-Score*.
* **Análisis Inferencial:** Automatización de una prueba $t$-Student para comparar patrones de gasto entre categorías, validando previamente el supuesto de homocedasticidad con la prueba de Levene.

## 🛠️ Requisitos
Asegúrate de tener instaladas las siguientes librerías de Python:
```bash
pip install pandas numpy scipy