# Build stage
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY HelloDotNet/*.csproj ./HelloDotNet/
RUN dotnet restore HelloDotNet/HelloDotNet.csproj
COPY HelloDotNet/. ./HelloDotNet/
RUN dotnet publish HelloDotNet/HelloDotNet.csproj -c Release -o /app/publish

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
WORKDIR /app
COPY --from=build /app/publish .
EXPOSE 8080
ENV ASPNETCORE_URLS=http://+:8080
ENTRYPOINT ["dotnet", "HelloDotNet.dll"]
