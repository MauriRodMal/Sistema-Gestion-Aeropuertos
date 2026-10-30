# Sistema de Gestión de Aeropuertos

Aplicación web desarrollada en C# con ASP.NET Web Forms y SQL Server como proyecto académico.

El sistema permite consultar información de vuelos y gestionar aeropuertos, ciudades, clientes y venta de pasajes, incorporando validaciones de datos y consultas para facilitar la administración de la información.

## Funcionalidades

### Consulta de información

- Consulta de vuelos de partida y llegada.
- Búsqueda de información según el aeropuerto seleccionado.

### Gestión de aeropuertos y ciudades

- Registro, consulta, modificación y eliminación de aeropuertos.
- Registro, consulta, modificación y eliminación de ciudades.
- Validación de los datos ingresados.

### Gestión de clientes y pasajes

- Registro, consulta, modificación y eliminación de clientes.
- Venta de pasajes asociados a clientes y vuelos.
- Validación de los datos al registrar una venta.
- Control para evitar registrar más de un pasaje para el mismo cliente y vuelo.
- Consulta del historial de compras de pasajes.

### Acceso al sistema

- Inicio de sesión para clientes.
- Inicio de sesión para empleados.
- Acceso a las funcionalidades de gestión desde el área de empleados.

## Tecnologías utilizadas

- **Lenguaje:** C#
- **Plataforma web:** ASP.NET Web Forms
- **Base de datos:** SQL Server
- **Acceso a datos:** ADO.NET
- **Entorno de desarrollo:** Visual Studio
- **Arquitectura:** Arquitectura en capas

## Estructura del proyecto

La solución se organiza en distintas capas para separar las responsabilidades principales:

- `Datos/`: acceso a la base de datos y ejecución de consultas.
- `Modelo/`: representación de las entidades del sistema.
- `Negocio/`: lógica de negocio y validaciones.
- `Sitio/`: páginas web, interfaces y lógica de interacción.
- `Documentacion/`: diagramas y documentación del proyecto.
- `Gestion-Aeropuerto-BD.sql`: script de creación de la base de datos.
- `SitioWebGAeropuertos.sln`: solución de Visual Studio.

## Ejecución del proyecto

1. Descargar el repositorio.
2. Abrir `SitioWebGAeropuertos.sln` con Visual Studio.
3. Ejecutar el script `Gestion-Aeropuerto-BD.sql` en SQL Server para crear la base de datos.
4. Verificar y ajustar la cadena de conexión según la configuración local.
5. Ejecutar el sitio web desde Visual Studio.

## Estado del proyecto

Proyecto académico finalizado en su versión actual.

## Diagramas

### Arquitectura en capas

![Diagrama de arquitectura en capas](Documentacion/Arquitectura-En-Capas.jpg)

### Diagrama entidad-relación (DER)

![Diagrama entidad-relación](Documentacion/DER-RNE.PNG)

### Modelo conceptual

![Diagrama del modelo conceptual](Documentacion/Modelo-Conceptual.PNG)

## Autor

**Mauricio Rodriguez**

GitHub: [@MauriRodMal](https://github.com/MauriRodMal)

Repositorio: [Sistema-Gestion-Aeropuertos](https://github.com/MauriRodMal/Sistema-Gestion-Aeropuertos)
