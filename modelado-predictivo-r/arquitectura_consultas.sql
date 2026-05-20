CREATE TABLE estudiantes (
    id_estudiante SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) UNIQUE NOT NULL,
    fecha_matricula DATE DEFAULT CURRENT_DATE
);

CREATE TABLE cursos (
    id_curso SERIAL PRIMARY KEY,
    nombre_curso VARCHAR(100) NOT NULL,
    creditos INT CHECK (creditos > 0)
);

CREATE TABLE calificaciones (
    id_calificacion SERIAL PRIMARY KEY,
    id_estudiante INT REFERENCES estudiantes(id_estudiante) ON DELETE CASCADE,
    id_curso INT REFERENCES cursos(id_curso) ON DELETE CASCADE,
    nota NUMERIC(3,2) CHECK (nota >= 0.00 AND nota <= 5.00),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE historial_auditoria (
    id_auditoria SERIAL PRIMARY KEY,
    id_estudiante INT,
    id_curso INT,
    nota_anterior NUMERIC(3,2),
    nota_nueva NUMERIC(3,2),
    fecha_cambio TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION log_cambio_nota()
RETURNS TRIGGER AS $$
BEGIN
    IF (OLD.nota <> NEW.nota) THEN
        INSERT INTO historial_auditoria (id_estudiante, id_curso, nota_anterior, nota_nueva)
        VALUES (OLD.id_estudiante, OLD.id_curso, OLD.nota, NEW.nota);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER tg_auditar_notas
AFTER UPDATE ON calificaciones
FOR EACH ROW
EXECUTE FUNCTION log_cambio_nota();

INSERT INTO estudiantes (nombre, correo) VALUES 
('Carlos Gómez', 'carlos@mail.com'),
('Ana Rendón', 'ana@mail.com'),
('Luis Restrepo', 'luis@mail.com');

INSERT INTO cursos (nombre_curso, creditos) VALUES 
('Estadística Multivariada', 4),
('Bases de Datos I', 3);

INSERT INTO calificaciones (id_estudiante, id_curso, nota) VALUES 
(1, 1, 4.2), (2, 1, 4.8), (3, 1, 3.5),
(1, 2, 3.8), (2, 2, 4.5), (3, 2, 2.9);

CREATE OR REPLACE VIEW vista_reporte_analitico AS
SELECT 
    e.nombre AS estudiante,
    c.nombre_curso AS curso,
    cal.nota,
    ROUND(AVG(cal.nota) OVER(PARTITION BY cal.id_curso), 2) AS promedio_curso,
    RANK() OVER(PARTITION BY cal.id_curso ORDER BY cal.nota DESC) AS posicion_ranking
FROM calificaciones cal
JOIN estudiantes e ON cal.id_estudiante = e.id_estudiante
JOIN cursos c ON cal.id_curso = c.id_curso;

SELECT * FROM vista_reporte_analitico WHERE posicion_ranking <= 2;