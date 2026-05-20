# 🗄️ Arquitectura de Consultas Complejas y Automatización en PostgreSQL

Este proyecto expone el diseño lógico, la implementación física y la optimización analítica de una base de datos relacional para el control de rendimiento académico. Se enfoca en la automatización de procesos internos del motor de base de datos y la explotación avanzada de información mediante analítica integrada.

## 🛠️ Componentes Técnicos Destacados
* **Diseño Robusto (DDL):** Estructura relacional con restricciones avanzadas de integridad (`CHECK`, `REFERENCES ON DELETE CASCADE`).
* **Gobernanza de Datos (Trigger):** Automatización de procesos mediante un disparador y una función en `PL/pgSQL` que audita en tiempo real cualquier modificación en las calificaciones de los estudiantes.
* **Analítica Avanzada (Window Functions):** Creación de una vista optimizada que calcula promedios dinámicos grupales (`AVG() OVER`) y asigna clasificaciones jerárquicas (`RANK() OVER`) sin necesidad de recurrir a costosos agrupamientos tradicionales.

## 🚀 Cómo Desplegar
1. Abre tu gestor de bases de datos preferido (pgAdmin, DBeaver o la CLI `psql`).
2. Conéctate a tu instancia de PostgreSQL.
3. Copia, pega y ejecuta el script completo contenido en `arquitectura_consultas.sql`.

## 📈 Impacto de Negocio
La implementación de lógica de negocio directamente en el servidor de la base de datos (vistas y disparadores) garantiza la integridad absoluta de los datos, reduce la latencia de red y descarga el procesamiento analítico de las aplicaciones cliente.