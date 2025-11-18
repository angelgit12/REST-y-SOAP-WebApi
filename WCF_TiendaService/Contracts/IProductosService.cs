using System.Collections.Generic;
using System.ServiceModel;

[ServiceContract]
public interface IProductosService
{
    [OperationContract]
    List<ProductoDto> ListarProductos();

    [OperationContract]
    ProductoDto ObtenerProducto(int id);

    [OperationContract]
    int InsertarProducto(ProductoDto p);

    [OperationContract]
    bool ActualizarProducto(ProductoDto p);

    [OperationContract]
    bool EliminarProducto(int id);
}

public class ProductoDto
{
    public int IdProducto { get; set; }
    public string Nombre { get; set; } = string.Empty;
    public string Descripcion { get; set; } = string.Empty;
    public decimal Precio { get; set; }
    public int Stock { get; set; }
    public string Categoria { get; set; } = string.Empty;
}
