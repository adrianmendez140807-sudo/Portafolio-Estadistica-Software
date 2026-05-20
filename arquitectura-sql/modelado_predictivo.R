library(car)
data(mtcars)

print("--- Estructura del Modelo Base ---")
modelo <- lm(mpg ~ hp + wt + qsec, data = mtcars)
summary_modelo <- summary(modelo)
print(summary_modelo)

print("\n--- Diagnóstico de Supuestos ---")

vif_values <- vif(modelo)
print("Valores VIF:")
print(vif_values)

shapiro_test <- shapiro.test(residuals(modelo))
print(paste("Shapiro-Wilk p-value:", round(shapiro_test$p.value, 4)))

bp_test <- ncvTest(modelo)
print(paste("Breusch-Pagan p-value:", round(bp_test$p, 4)))

cat("\n--- Interpretación de Coeficientes ---\n")
coefs <- summary_modelo$coefficients
for(i in 2:nrow(coefs)) {
  var_name <- rownames(coefs)[i]
  p_val <- coefs[i, 4]
  if(p_val < 0.05) {
    cat(paste("La variable", var_name, "es estadísticamente SIGNIFICATIVA (p < 0.05)\n"))
  } else {
    cat(paste("La variable", var_name, "NO es estadísticamente significativa (p >= 0.05)\n"))
  }
}