using Microsoft.EntityFrameworkCore;
using WebApi_TiendaService.Models;

namespace WebApi_TiendaService.Data
{
    public class TiendaContext : DbContext
    {
        public TiendaContext(DbContextOptions<TiendaContext> options) : base(options) { }
        public DbSet<Producto> Productos { get; set; }
    }
}
