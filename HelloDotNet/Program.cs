var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/", () => new { message = "Hello World! 🌍", framework = ".NET 8", timestamp = DateTime.UtcNow });

app.MapGet("/hello", () => "Hello from .NET!");

app.MapGet("/health", () => Results.Ok(new { status = "healthy", uptime = Environment.TickCount64 }));

app.Run();
