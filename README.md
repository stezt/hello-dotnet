# HelloDotNet 🌍

A simple .NET 8 Hello World web application with Docker support.

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/` | Hello World message with metadata |
| GET | `/hello` | Simple greeting |
| GET | `/health` | Health check |

## Run Locally

```bash
cd HelloDotNet
dotnet run
```

## Run with Docker

```bash
docker build -t hello-dotnet .
docker run -p 8080:8080 hello-dotnet
```

Then visit http://localhost:8080

## Tech Stack

- .NET 8.0
- ASP.NET Core minimal APIs
- Multi-stage Docker build
