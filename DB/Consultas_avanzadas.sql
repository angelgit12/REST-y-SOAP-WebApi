-- consultas_avanzadas.sql
USE DBTiendaOnline;
GO

-- 1) SELECT simple con filtro y ORDER BY
SELECT IdProducto, Nombre, Precio, Stock, Categoria
FROM Productos
WHERE Precio BETWEEN 50 AND 1000
ORDER BY Precio DESC;

-- 2) Buscar por palabra en Descripcion (LIKE)
SELECT * FROM Productos
WHERE Descripcion LIKE '%NVMe%' OR Descripcion LIKE '%Full HD%';

-- 3) TOP N con ORDER BY
SELECT TOP 3 Nombre, Precio FROM Productos
ORDER BY Precio DESC;

-- 4) COUNT y GROUP BY por categoria
SELECT Categoria, COUNT(*) AS CantidadProductos, AVG(Precio) AS PrecioPromedio
FROM Productos
GROUP BY Categoria
HAVING COUNT(*) >= 1;

-- 5) SUM y MIN/MAX de stock por categoría
SELECT Categoria, SUM(Stock) AS StockTotal, MIN(Precio) AS PrecioMin, MAX(Precio) AS PrecioMax
FROM Productos
GROUP BY Categoria;

-- 6) Uso de subconsulta: productos con precio mayor al promedio general
SELECT IdProducto, Nombre, Precio
FROM Productos
WHERE Precio > (SELECT AVG(Precio) FROM Productos);

-- 7) Paginación (OFFSET-FETCH) - página 2, 2 filas por página
SELECT IdProducto, Nombre, Precio
FROM Productos
ORDER BY IdProducto
OFFSET 2 ROWS FETCH NEXT 2 ROWS ONLY;

-- 8) CTE (Common Table Expression) y consulta sobre CTE
WITH TopPrecios AS (
  SELECT IdProducto, Nombre, Precio,
         ROW_NUMBER() OVER (ORDER BY Precio DESC) AS RowNum
  FROM Productos
)
SELECT * FROM TopPrecios WHERE RowNum <= 3;

-- 9) Uso de CASE en SELECT
SELECT Nombre, Precio,
  CASE
    WHEN Precio < 100 THEN 'Económico'
    WHEN Precio BETWEEN 100 AND 499 THEN 'Medio'
    ELSE 'Premium'
  END AS RangoPrecio
FROM Productos;

-- 10) JOIN ejemplo (creando tabla temporal Categorias para demo) 
-- (si no tienes una tabla Categorias, aquí se muestra cómo crearla y usarla)
IF OBJECT_ID('dbo.Categorias','U') IS NULL
BEGIN
  CREATE TABLE Categorias(
    IdCategoria INT IDENTITY(1,1) PRIMARY KEY,
    Categoria NVARCHAR(50) NOT NULL
  );
  INSERT INTO Categorias (Categoria) VALUES ('Perifericos'),('Monitores'),('Almacenamiento'),('Portátiles');
END

SELECT p.IdProducto, p.Nombre, p.Precio, c.Categoria
FROM Productos p
LEFT JOIN Categorias c ON p.Categoria = c.Categoria;
