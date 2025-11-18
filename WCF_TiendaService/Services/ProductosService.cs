using System.Collections.Generic;
using System.Data.SqlClient;
using Microsoft.Extensions.Configuration;

public class ProductosService : IProductosService
{
    private readonly string _conn;
    public ProductosService(IConfiguration config) => _conn = config.GetConnectionString("DBTienda");

    public List<ProductoDto> ListarProductos()
    {
        var lista = new List<ProductoDto>();
        using var cn = new SqlConnection(_conn);
        using var cmd = new SqlCommand("SELECT IdProducto, Nombre, Descripcion, Precio, Stock, Categoria FROM Productos", cn);
        cn.Open();
        using var rdr = cmd.ExecuteReader();
        while (rdr.Read())
        {
            lista.Add(new ProductoDto {
                IdProducto = (int)rdr["IdProducto"],
                Nombre = rdr["Nombre"].ToString(),
                Descripcion = rdr["Descripcion"].ToString(),
                Precio = (decimal)rdr["Precio"],
                Stock = (int)rdr["Stock"],
                Categoria = rdr["Categoria"].ToString()
            });
        }
        return lista;
    }

    // Implementar los demás métodos con sp (sp_InsertarProducto, sp_ObtenerProducto, etc.)
}
