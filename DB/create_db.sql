-- create_db.sql
CREATE DATABASE DBTiendaOnline;
GO
USE DBTiendaOnline;
GO

CREATE TABLE Productos(
  IdProducto INT IDENTITY(1,1) PRIMARY KEY,
  Nombre VARCHAR(100) NOT NULL,
  Descripcion VARCHAR(200) NULL,
  Precio DECIMAL(10,2) NOT NULL,
  Stock INT NOT NULL,
  Categoria VARCHAR(50) NULL
);

INSERT INTO Productos (Nombre, Descripcion, Precio, Stock, Categoria) VALUES
('Mouse inalambrico','Mouse optico USB',45.50,120,'Perifericos'),
('Teclado mecanico','RGB, switch azul',150.00,30,'Perifericos'),
('Monitor 24 Pulgadas','Full HD 75Hz',700.00,15,'Monitores'),
('Disco SSD 500GB','NVMe M.2',350.00,40,'Almacenamiento'),
('Laptop 14 Pulgadas','i5, 8GB RAM, 256GB SSD',2200.00,8,'Portatiles');

