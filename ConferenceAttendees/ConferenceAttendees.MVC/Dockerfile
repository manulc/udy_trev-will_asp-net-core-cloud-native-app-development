FROM mcr.microsoft.com/dotnet/sdk:8.0 AS restore
WORKDIR /src
COPY ConferenceAttendees.MVC/ConferenceAttendees.MVC.csproj ./ConferenceAttendees.MVC/
# Restaura (instala) las dependencias y herramientas requeridas por del proyecto.
RUN dotnet restore ./ConferenceAttendees.MVC/ConferenceAttendees.MVC.csproj

FROM restore AS publish
COPY ConferenceAttendees.MVC/. ./ConferenceAttendees.MVC/
WORKDIR /src/ConferenceAttendees.MVC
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
# Nota: Si la comunicación interna de este cliente MVC con la API se hace mediante https a través del servidor Nginx con SSL, tenemos que instalar el certificado de la API
# en este servidor.
# Se comenta porque, en nuestro caso, la comunicación interna se hace directamente mediante http sin usar el servidor Nginx. Nginx con SSL solo lo usamos para el tráfico de red externo.
#COPY nginx/certs/api-cert.crt /usr/local/share/ca-certificates/api-cert.crt
#RUN update-ca-certificates
ENTRYPOINT ["dotnet", "ConferenceAttendees.MVC.dll"]
