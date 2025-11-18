USE DBTiendaOnline;
GO

-- Tabla para registrar errores (auditoría)
IF OBJECT_ID('AuditoriaErrores','U') IS NULL
BEGIN
  CREATE TABLE AuditoriaErrores(
    IdError INT IDENTITY(1,1) PRIMARY KEY,
    Fecha DATETIME DEFAULT GETDATE(),
    Mensaje NVARCHAR(4000),
    Procedimiento NVARCHAR(200)
  );
END
GO

/* ============================================================
   1) Procedimiento: Transferencia de stock con TRY/CATCH
   ============================================================ */
IF OBJECT_ID('sp_TransferirStock','P') IS NOT NULL DROP PROCEDURE sp_TransferirStock;
GO
CREATE PROCEDURE sp_TransferirStock
  @IdOrigen INT,
  @IdDestino INT,
  @Cantidad INT
AS
BEGIN
  SET NOCOUNT ON;
  BEGIN TRY
    BEGIN TRANSACTION;

      -- Restar del origen si hay stock suficiente
      UPDATE Productos
      SET Stock = Stock - @Cantidad
      WHERE IdProducto = @IdOrigen AND Stock >= @Cantidad;

      IF @@ROWCOUNT = 0
        THROW 51000, 'Stock insuficiente en producto origen', 1;

      -- Sumar al destino
      UPDATE Productos
      SET Stock = Stock + @Cantidad
      WHERE IdProducto = @IdDestino;

    COMMIT TRANSACTION;
    SELECT 'OK' AS Resultado;
  END TRY
  BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    INSERT INTO AuditoriaErrores (Mensaje, Procedimiento)
      VALUES (ERROR_MESSAGE(), 'sp_TransferirStock');
    -- Si quieres propagar el error al cliente, deja THROW; 
    -- si no, comenta la siguiente línea
    THROW;
  END CATCH
END
GO

/* ============================================================
   2) Ejemplo con SAVE TRANSACTION (punto de restauración)
   ============================================================ */
BEGIN TRANSACTION;
  INSERT INTO Productos (Nombre, Descripcion, Precio, Stock, Categoria)
    VALUES ('Temp A','tmp',1.00,1,'Temp');

  SAVE TRANSACTION MiPunto;

  BEGIN TRY
    INSERT INTO Productos (Nombre, Descripcion, Precio, Stock, Categoria)
      VALUES ('Temp B','tmp',1.00,1,'Temp');
    COMMIT TRANSACTION;
  END TRY
  BEGIN CATCH
    IF XACT_STATE() = 1
      ROLLBACK TRANSACTION MiPunto;
    ELSE
      ROLLBACK TRANSACTION;

    INSERT INTO AuditoriaErrores (Mensaje, Procedimiento)
      VALUES (ERROR_MESSAGE(), 'SavePointExample');
  END CATCH

/* ============================================================
   3) Bulk insert con transacción y manejo de errores
   ============================================================ */
BEGIN TRY
  BEGIN TRANSACTION;
    INSERT INTO Productos (Nombre, Descripcion, Precio, Stock, Categoria)
      VALUES ('Bulk1','b',10.00,5,'Bulk'),
             ('Bulk2','b',20.00,10,'Bulk');
  COMMIT TRANSACTION;
END TRY
BEGIN CATCH
  IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
  INSERT INTO AuditoriaErrores (Mensaje, Procedimiento)
    VALUES (ERROR_MESSAGE(), 'BulkInsert');
END CATCH

/* ============================================================
   4) Ejemplo: uso de THROW para forzar error y ver rollback
   ============================================================ */
BEGIN TRY
  BEGIN TRANSACTION;
    UPDATE Productos SET Stock = Stock - 9999 WHERE IdProducto = -1; -- no afecta filas
    -- Forzamos error
    THROW 52000, 'Forzando error de demostración', 1;
    -- Nota: el COMMIT nunca se ejecutará porque THROW corta el flujo
  END TRY
  BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    INSERT INTO AuditoriaErrores (Mensaje, Procedimiento)
      VALUES (ERROR_MESSAGE(), 'ForcedErrorDemo');
  END CATCH

/* ============================================================
   5) Procedimiento: Actualizar stock con captura de excepciones
   ============================================================ */
IF OBJECT_ID('sp_ActualizarStockSegura','P') IS NOT NULL DROP PROCEDURE sp_ActualizarStockSegura;
GO
CREATE PROCEDURE sp_ActualizarStockSegura
  @IdProducto INT,
  @Delta INT
AS
BEGIN
  SET NOCOUNT ON;
  BEGIN TRY
    BEGIN TRANSACTION;
      UPDATE Productos SET Stock = Stock + @Delta WHERE IdProducto = @IdProducto;
      IF @@ROWCOUNT = 0
        THROW 52100, 'Producto no encontrado para actualizar stock', 1;
    COMMIT TRANSACTION;
    SELECT 'OK' AS Resultado;
  END TRY
  BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    INSERT INTO AuditoriaErrores (Mensaje, Procedimiento)
      VALUES (ERROR_MESSAGE(), 'sp_ActualizarStockSegura');
    THROW;
  END CATCH
END
GO
