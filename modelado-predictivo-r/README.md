# 📉 Modelado Predictivo e Inferencia Estadística con R

Este repositorio contiene un análisis econométrico y estadístico riguroso utilizando un modelo de **Regresión Lineal Múltiple (OLS)** en R. El objetivo principal es predecir el rendimiento de combustible analizando el impacto de variables físicas y mecánicas, asegurando el cumplimiento estricto de los supuestos teóricos de Gauss-Markov.

## 🔬 Diagnóstico de Supuestos Estadísticos Implementado
Para garantizar la validez científica de las inferencias, el script evalúa automáticamente:
1.  **Multicolinealidad:** Cálculo del Factor de Inflación de la Varianza (VIF) a través del paquete `car`.
2.  **Normalidad de Residuos:** Evaluación analítica mediante la prueba de Shapiro-Wilk.
3.  **Homocedasticidad:** Verificación de varianza constante utilizando la prueba de Breusch-Pagan (`ncvTest`).

## 🛠️ Requisitos
Es necesario contar con R o RStudio y la librería `car` instalada. Puedes instalarla ejecutando en la consola de R:
```R
install.packages("car")