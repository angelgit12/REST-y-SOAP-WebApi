using Microsoft.AspNetCore.Mvc;
using Mvc_TiendaCliente.Models;
using System.Net.Http;
using System.Net.Http.Json;

public class ProductosController : Controller
{
    private readonly HttpClient _http;

    public ProductosController(IHttpClientFactory factory)
    {
        _http = factory.CreateClient("WebApi");
    }

    public async Task<IActionResult> Index()
    {
        var lista = await _http.GetFromJsonAsync<List<Producto>>("api/productos");
        return View(lista);
    }
}
