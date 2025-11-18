using System.ComponentModel.DataAnnotations;

namespace WebApi_TiendaService.Models
{
    public class Producto
    {
        [Key]
        public int IdProducto { get; set; }
        public string Nombre { get; set; } = "";
        public string Descripcion { get; set; } = "";
        public decimal Precio { get; set; }
        public int Stock { get; set; }
        public string Categoria { get; set; } = "";
    }
}
