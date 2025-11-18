var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/", () => "Hello World!");

app.Run();

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddSingleton<IProductosService, ProductosService>();
builder.Services.AddServiceModelServices();
builder.Services.AddServiceModelMetadata(); // para WSDL
builder.Configuration.AddJsonFile("appsettings.json");

var app = builder.Build();

app.UseRouting();

app.UseEndpoints(endpoints =>
{
    var binder = endpoints.CreateServiceModelBuilder();
    binder.AddService<IProductosService, ProductosService>();
    binder.AddServiceEndpoint<IProductosService, CoreWCF.BasicHttpBinding>("BasicHttpBinding_IProductosService", "/ProductosService.svc");
    endpoints.UseServiceModel();
});

// habilitar metadata/WSDL
app.UseServiceModel(builder => {
    builder.AddServiceModelMetadata();
});

app.Run();

