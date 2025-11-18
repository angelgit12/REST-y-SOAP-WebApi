
var builder = WebApplication.CreateBuilder(args);


//AGREGO ESTE CODIGO PARA REGUISTRAR EL HTTPCLIENT
builder.Services.AddControllersWithViews();


builder.Services.AddHttpClient("WebApi", c =>

{
    c.BaseAddress = new Uri("https://localhost:7089/"); // URL del Web API
});
//HASTA AQUI

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
    app.UseHsts();
}

//app.UseHttpsRedirection();
app.UseStaticFiles();

app.UseRouting();

app.UseAuthorization();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.Run();
