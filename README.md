# Sistema de Gestión de Aeropuertos

Sistema de gestión de aeropuertos desarrollado en C# con ASP.NET Web Forms y SQL Server.

## Descripción

El proyecto consiste en una aplicación web para la gestión de información aeroportuaria, que permite consultar vuelos y administrar los datos relacionados con aeropuertos, ciudades, clientes y pasajes.

## Tecnologías utilizadas

- **Lenguaje:** C#
- **Plataforma web:** ASP.NET Web Forms
- **Base de datos:** SQL Server
- **Acceso a datos:** ADO.NET
- **Arquitectura:** Separación en capas

## Arquitectura del sistema

La solución está organizada en las siguientes capas:

- **Sitio:** interfaz web y páginas de la aplicación.
- **Negocio:** lógica de negocio y validaciones.
- **Datos:** acceso a la base de datos.
- **Modelo:** clases que representan las entidades del sistema.

### Diagrama de arquitectura en capas

![Arquitectura en capas](Documentacion/Arquitectura-En-Capas.jpg)

## Diseño de la base de datos

### Diagrama entidad-relación (DER)

![Diagrama entidad-relación](Documentacion/DER-RNE.PNG)

### Modelo conceptual

![Modelo conceptual](Documentacion/Modelo-Conceptual.PNG)

## Estructura del repositorio

- `Datos/`: acceso a datos.
- `Modelo/`: entidades del sistema.
- `Negocio/`: lógica de negocio.
- `Sitio/`: aplicación web.
- `Documentacion/`: diagramas del proyecto.
- `Gestion-Aeropuerto-BD.sql`: script SQL de la base de datos.
- `SitioWebGAeropuertos.sln`: solución de Visual Studio.

## Base de datos

El repositorio incluye el script SQL para crear la base de datos y sus objetos. Para ejecutar el sistema localmente, es necesario contar con SQL Server y configurar la conexión según el entorno.

## Autor

Mauricio Rodríguez
