import pandas as pd
import numpy as np
from scipy import stats
import os

def generar_datos_sinteticos(n_registros=1000):
    """Genera un dataset sintético con valores nulos para simular un entorno real."""
    np.random.seed(42)
    categorias = ['Electrónica', 'Hogar', 'Moda', 'Alimentos']
    
    data = {
        'id_transaccion': range(1, n_registros + 1),
        'categoria': np.random.choice(categorias, size=n_registros),
        'monto_gasto': np.random.normal(loc=150, scale=50, size=n_registros),
        'edad_cliente': np.random.randint(18, 70, size=n_registros).astype(float)
    }
    
    df = pd.DataFrame(data)
    df.loc[df.sample(frac=0.05).index, 'monto_gasto'] = np.nan
    df.loc[df.sample(frac=0.03).index, 'edad_cliente'] = np.nan
    return df

def pipeline_transformacion(df):
    """Limpia el dataset e imputa valores nulos basados en la mediana."""
    print("--- Iniciando Fase de Transformación ---")
    df_clean = df.copy()

    nulos_iniciales = df_clean.isnull().sum().sum()
    print(f"Valores nulos detectados: {nulos_iniciales}")

    df_clean['monto_gasto'] = df_clean.groupby('categoria')['monto_gasto'].transform(
        lambda x: x.fillna(x.median())
    )

    df_clean['edad_cliente'] = df_clean['edad_cliente'].fillna(df_clean['edad_cliente'].median())

    z_scores = np.abs(stats.zscore(df_clean['monto_gasto']))
    df_clean = df_clean[z_scores < 3]
    
    print(f"Transformación completada. Registros finales: {len(df_clean)}")
    return df_clean

def realizar_analisis_inferencial(df):
    """Prueba de hipótesis: ¿El gasto de Moda es diferente al de Alimentos?"""
    print("\n--- Analítica Inferencial ($t$-Student) ---")
    gasto_moda = df[df['categoria'] == 'Moda']['monto_gasto']
    gasto_alimentos = df[df['categoria'] == 'Alimentos']['monto_gasto']

    stat_levene, p_levene = stats.levene(gasto_moda, gasto_alimentos)
    equal_var = p_levene > 0.05

    t_stat, p_val = stats.ttest_ind(gasto_moda, gasto_alimentos, equal_var=equal_var)
    
    print(f"Muestra Moda (Media): {gasto_moda.mean():.2f} | Muestra Alimentos (Media): {gasto_alimentos.mean():.2f}")
    print(f"Estadístico t: {t_stat:.4f} | p-valor: {p_val:.4f}")
    
    if p_val < 0.05:
        print("Resultado: Rechazamos H0. Existe diferencia estadísticamente significativa en el gasto.")
    else:
        print("Resultado: No se rechaza H0. No hay evidencia de diferencias significativas.")

if __name__ == "__main__":
    raw_data = generar_datos_sinteticos()
    clean_data = pipeline_transformacion(raw_data)
    realizar_analisis_inferencial(clean_data)

    os.makedirs('data', exist_ok=True)
    clean_data.to_csv('data/datos_procesados.csv', index=False)
    print("\n[ETL Exitoso] Datos exportados a 'data/datos_procesados.csv'")