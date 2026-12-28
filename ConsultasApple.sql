CREATE DATABASE proyecto_iphone;

USE proyecto_iphone;
DROP TABLE IF EXISTS resenas;




SELECT COUNT(*) AS total,
       CAST(AVG(ratingScore * 1.0) AS DECIMAL(4,2)) AS promedio
FROM resenas;


-- 1. Sentimiento con porcentaje
SELECT sentimiento,
       COUNT(*) AS resenas,
       CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,1)) AS porcentaje
FROM resenas
GROUP BY sentimiento
ORDER BY resenas DESC;

-- 2. Satisfacción por país (mínimo 30 reseñas)
SELECT country,
       COUNT(*) AS resenas,
       CAST(AVG(ratingScore * 1.0) AS DECIMAL(4,2)) AS promedio
FROM resenas
GROUP BY country
HAVING COUNT(*) >= 30
ORDER BY promedio DESC;

-- 3. Evolución por año
SELECT YEAR([date]) AS anio,
       COUNT(*) AS resenas,
       CAST(AVG(ratingScore * 1.0) AS DECIMAL(4,2)) AS promedio
FROM resenas
GROUP BY YEAR([date])
ORDER BY anio;

-- 4. Ranking de productos
SELECT productAsin,
       COUNT(*) AS resenas,
       CAST(AVG(ratingScore * 1.0) AS DECIMAL(4,2)) AS promedio,
       RANK() OVER(ORDER BY AVG(ratingScore * 1.0) DESC) AS puesto
FROM resenas
GROUP BY productAsin;




CREATE TABLE modelos (
    productAsin nvarchar(50) PRIMARY KEY,
    modelo nvarchar(100)
);

INSERT INTO modelos VALUES
('B09G9BL5CP', 'iPhone 13'),
('B09G9D8KRQ', 'iPhone 13'),
('B0CHX1W1XY', 'Por verificar 1'),
('B09G9J5JZX', 'Por verificar 2'),
('B0BN72MLT2', 'Por verificar 3'),
('B0BDK8LKPJ', 'Por verificar 4'),
('B09P82T3PZ', 'Por verificar 5');
GO

CREATE VIEW vw_resenas AS
SELECT r.*, m.modelo
FROM resenas r
LEFT JOIN modelos m ON r.productAsin = m.productAsin;
GO

SELECT modelo,
       COUNT(*) AS resenas,
       CAST(AVG(ratingScore * 1.0) AS DECIMAL(4,2)) AS promedio
FROM vw_resenas
GROUP BY modelo
ORDER BY promedio DESC;

UPDATE modelos SET modelo = 'iPhone 15' WHERE productAsin = 'B0CHX1W1XY';
UPDATE modelos SET modelo = 'iPhone 13' WHERE productAsin = 'B09G9J5JZX';
UPDATE modelos SET modelo = 'iPhone 14 (reacondicionado)' WHERE productAsin = 'B0BN72MLT2';
UPDATE modelos SET modelo = 'iPhone 14' WHERE productAsin = 'B0BDK8LKPJ';
UPDATE modelos SET modelo = 'iPhone 13 (reacondicionado)' WHERE productAsin = 'B09P82T3PZ';

SELECT modelo,
       COUNT(*) AS resenas,
       CAST(AVG(ratingScore * 1.0) AS DECIMAL(4,2)) AS promedio
FROM vw_resenas
GROUP BY modelo
ORDER BY promedio DESC;




