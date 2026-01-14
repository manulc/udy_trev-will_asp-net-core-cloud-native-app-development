FROM mcr.microsoft.com/dotnet/sdk:8.0 AS publish
WORKDIR /src
COPY ConferenceAttendees.API/ConferenceAttendees.API.csproj ./ConferenceAttendees.API/
# Restaura (instala) las dependencias y herramientas requeridas por del proyecto.
RUN dotnet restore ./ConferenceAttendees.API/ConferenceAttendees.API.csproj
COPY ConferenceAttendees.API/. ./ConferenceAttendees.API/
WORKDIR /src/ConferenceAttendees.API
# Nota: A partir de la versión 8 de .NET, la configuración por defecto que utiliza este comando es "Release".
# Para versiones anteriores, es "Debug".
RUN dotnet publish -o /app

FROM mcr.microsoft.com/dotnet/aspnet:8.0
USER app
WORKDIR /app
# Por defecto se utiliza el puerto 8080 para http.
# Nota: Podemos establecer las urls (hosts + puertos) de la aplicación usando la variable de entorno "ASPNETCORE_URLS" (Por ej: ENV ASPNETCORE_URLS=http://+:5089 -> Para http, o ENV ASPNETCORE_URLS=http://+:5089;https://+:5089 -> Para http y https).
# Nota: Podemos establecer los puertos de la aplicación usando las variables de entornos HTTP_PORTS (Por ej: ENV HTTP_PORTS=5089) y HTTPS_PORTS (Por ej: ENV HTTPS_PORTS=5089).
EXPOSE 8080
COPY --from=publish /app .
ENTRYPOINT ["dotnet", "ConferenceAttendees.API.dll"]
