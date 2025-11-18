-- procedimientos_crud.sql
USE DBTiendaOnline;
GO

-- SP InsertarProducto
IF OBJECT_ID('sp_InsertarProducto','P') IS NOT NULL DROP PROCEDURE sp_InsertarProducto;
GO
CREATE PROCEDURE sp_InsertarProducto
  @Nombre NVARCHAR(100),
  @Descripcion NVARCHAR(200),
  @Precio DECIMAL(10,2),
  @Stock INT,
  @Categoria NVARCHAR(50)
AS
BEGIN
  SET NOCOUNT ON;
  INSERT INTO Productos (Nombre, Descripcion, Precio, Stock, Categoria)
  VALUES (@Nombre, @Descripcion, @Precio, @Stock, @Categoria);
  SELECT SCOPE_IDENTITY() AS NewId;
END
GO

-- SP ObtenerProducto
IF OBJECT_ID('sp_ObtenerProducto','P') IS NOT NULL DROP PROCEDURE sp_ObtenerProducto;
GO
CREATE PROCEDURE sp_ObtenerProducto
  @IdProducto INT
AS
BEGIN
  SET NOCOUNT ON;
  SELECT * FROM Productos WHERE IdProducto = @IdProducto;
END
GO

-- SP ListarPorCategoria
IF OBJECT_ID('sp_ListarPorCategoria','P') IS NOT NULL DROP PROCEDURE sp_ListarPorCategoria;
GO
CREATE PROCEDURE sp_ListarPorCategoria
  @Categoria NVARCHAR(50)
AS
BEGIN
  SET NOCOUNT ON;
  SELECT * FROM Productos WHERE Categoria = @Categoria ORDER BY Nombre;
END
GO

-- SP ActualizarProducto
IF OBJECT_ID('sp_ActualizarProducto','P') IS NOT NULL DROP PROCEDURE sp_ActualizarProducto;
GO
CREATE PROCEDURE sp_ActualizarProducto
  @IdProducto INT,
  @Nombre NVARCHAR(100),
  @Descripcion NVARCHAR(200),
  @Precio DECIMAL(10,2),
  @Stock INT,
  @Categoria NVARCHAR(50)
AS
BEGIN
  SET NOCOUNT ON;
  UPDATE Productos
  SET Nombre = @Nombre,
      Descripcion = @Descripcion,
      Precio = @Precio,
      Stock = @Stock,
      Categoria = @Categoria
  WHERE IdProducto = @IdProducto;

  SELECT @@ROWCOUNT AS FilasAfectadas;
END
GO

-- SP EliminarProducto
IF OBJECT_ID('sp_EliminarProducto','P') IS NOT NULL DROP PROCEDURE sp_EliminarProducto;
GO
CREATE PROCEDURE sp_EliminarProducto
  @IdProducto INT
AS
BEGIN
  SET NOCOUNT ON;
  DELETE FROM Productos WHERE IdProducto = @IdProducto;
  SELECT @@ROWCOUNT AS FilasAfectadas;
END
GO
