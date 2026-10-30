USE master 
go 

if exists(Select * FROM SysDataBases WHERE name='GestionAeropuertos')
BEGIN
	DROP DATABASE GestionAeropuertos
END
go

CREATE DATABASE GestionAeropuertos
go

USE GestionAeropuertos
go

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

create table Ciudades
(
	codigo varchar(6) check (codigo like '[a-z][a-z][a-z][a-z][a-z][a-z]') Primary Key,
	nombre varchar(15) check(nombre like '%[a-z]%'),
	pais varchar(15) check(pais like '%[a-z]%')
)
go

create table Aeropuertos
(
	codigo varchar(3) check (codigo like '[a-z][a-z][a-z]') Primary Key,
	nombre varchar(20) not null,
	direccion varchar(20) not null,
	impuestoPar float not null check (impuestoPar > 0),
	impuestoLle float not null check (impuestoLle > 0),
	codCiudad varchar(6) not null foreign key references Ciudades(codigo)
)
go

create table Vuelos
(
	codigo varchar(15) CHECK (codigo LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][A-Z][A-Z][A-Z]') PRIMARY KEY,
	precioPasaj float not null check (precioPasaj > 0),
	fechaSalida datetime not null check (fechaSalida >= GETDATE()),
	fechaLlegada datetime not null,
	cantAsientos int not null check (cantAsientos between 100 AND 300),
	check (fechaLlegada > fechaSalida),
	codOrigen varchar(3) not null foreign key references Aeropuertos(codigo),
	codDestino varchar(3) not null foreign key references Aeropuertos(codigo)
)
go

create table Empleados
(
	usuario varchar(30)  Primary Key,
	nombre varchar(20) not null,
	contraseña varchar (15) not null,
	labor varchar(15) not null check( labor in('Vendedor','Gerente', 'Admin'))
)
go

create table Clientes
(
	pasaporte varchar(9) check(pasaporte like '%[a-z]%') Primary Key,
	nomCliente varchar(20) not null,
	contraseña varchar (15) not null,
	tarjeta varchar(16) check(tarjeta like '%[0-9]%' and len(tarjeta) = 16)
)
go

create table Pasajes
(
	numVenta int identity(1, 1) primary key,
	fechaCompra datetime not null check (fechaCompra >= cast(GETDATE()as date)),
	preTotal float not null check (preTotal > 0),
	pasCliente varchar(9) not null foreign key references Clientes(pasaporte),
	codVuelo varchar(15) not null foreign key references Vuelos(codigo)
)
go

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

insert Ciudades (codigo, nombre, pais) Values ('mvduru', 'Montevideo', 'Uruguay')
insert Ciudades (codigo, nombre, pais) Values ('punest', 'Punta del Este', 'Uruguay')
insert Ciudades (codigo, nombre, pais) Values ('bsasar', 'Buenos Aires', 'Argentina')
insert Ciudades (codigo, nombre, pais) Values ('sanpab', 'San Pablo', 'Brasil')
insert Ciudades (codigo, nombre, pais) Values ('cuscop', 'Cusco', 'Peru')
insert Ciudades (codigo, nombre, pais) Values ('london', 'Londres', 'Ingleterra')
insert Ciudades (codigo, nombre, pais) Values ('parisf', 'Paris', 'Francia')
insert Ciudades (codigo, nombre, pais) Values ('floita', 'Florencia', 'Italia')
insert Ciudades (codigo, nombre, pais) Values ('caiegy', 'Cairo', 'Egipto')
insert Ciudades (codigo, nombre, pais) Values ('nycusa', 'New York', 'Estados Unidos')
insert Ciudades (codigo, nombre, pais) Values ('baresp', 'Barcelona', 'España')
insert Ciudades (codigo, nombre, pais) Values ('aklnze', 'Auckland', 'Nueva Zelanda')
insert Ciudades (codigo, nombre, pais) Values ('casbla', 'Casablanca', 'Marruecos')
go

insert Aeropuertos (codigo, nombre, direccion, impuestoPar, impuestoLle, codCiudad) Values ('mvd', 'Carrasco', 'Antonio Artigas 101', 15, 10, 'mvduru'),
                                                                                          ('pde', 'Laguna del Sauce', 'Ruta 113', 15, 10, 'punest'),
                                                                                          ('eze', 'Ezeiza', 'Pablo Riccheri Km 33', 10, 5, 'bsasar'),
                                                                                          ('gru', 'Guarulhos', 'Rod. Hélio Smidt', 15, 10, 'sanpab'),
                                                                                          ('cuz', 'Alejandro Velasco', 'Av. Velasco Astete', 15, 10, 'cuscop'),
                                                                                          ('lhr', 'Heathrow', 'Hartmann Rd', 20, 15, 'london'),
                                                                                          ('cdg', 'Charles de Gaulle', '95700 Roissy', 15, 10, 'parisf'),
                                                                                          ('flr', 'Peretola', 'Via del Termine', 15, 10, 'floita'),
                                                                                          ('cai', 'El Cairo', 'El Nozha', 10, 5, 'caiegy'),
                                                                                          ('jfk', 'Kennedy', 'Queens 11430', 20, 15, 'nycusa'),
                                                                                          ('lga', 'La Guardia', 'Queens 11371', 20, 15, 'nycusa'),
                                                                                          ('bar', 'Tarradellas', '820 Prat Llobregat', 10, 10, 'baresp'),
                                                                                          ('akl', 'Auckland', 'Ray Emery Drive', 15, 10, 'aklnze'),
                                                                                          ('cmn', 'Mohammed V', 'P3038', 10, 5, 'casbla')
go

set dateformat ymd

insert Vuelos (codigo, precioPasaj, fechaSalida, fechaLlegada, cantAsientos, codOrigen, codDestino) Values ('202611051200MVD', 2500, '2026-11-05 12:00', '2026-11-06 23:00', 250, 'mvd', 'cai')
insert Vuelos (codigo, precioPasaj, fechaSalida, fechaLlegada, cantAsientos, codOrigen, codDestino) Values ('202611100930CUZ', 7500, '2026-11-10 09:30', '2026-11-11 14:53', 250, 'cuz', 'flr')
insert Vuelos (codigo, precioPasaj, fechaSalida, fechaLlegada, cantAsientos, codOrigen, codDestino) Values ('202611180725CMN', 4000, '2026-11-18 07:25', '2026-11-19 11:45', 100, 'cmn', 'bar')
insert Vuelos (codigo, precioPasaj, fechaSalida, fechaLlegada, cantAsientos, codOrigen, codDestino) Values ('202611240400CAI', 6000, '2026-11-24 04:00', '2026-11-25 22:22', 240, 'cai', 'lhr')
go

insert Empleados (usuario, nombre, contraseña, labor) Values ('44574978', 'Gonzalo', '1234567', 'Admin')
insert Empleados (usuario, nombre, contraseña, labor) Values ('47776661', 'Sofia', '666555', 'Vendedor')
insert Empleados (usuario, nombre, contraseña, labor) Values ('12223334', 'Fabián', 'uruguay20', 'Gerente')
go

insert Clientes (pasaporte, nomCliente, contraseña, tarjeta) Values ('c12345678', 'Javier Bardem', 'madrid123', '4444555566667666')
insert Clientes (pasaporte, nomCliente, contraseña, tarjeta) Values ('d98765432', 'Pablo Falcon', 'argentina2022', '8888555523239999')
go

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

--****************************************
-- AEROPUERTO
Create PROC AgregarAeropuerto
@Codigo VARCHAR(3),
@Nombre VARCHAR (20),
@Direccion VARCHAR(20),
@ImpuestoPar float, @ImpuestoLle float,
@CodCIUDAD VARCHAR (6)
AS
BEGIN
	if exists (select * from Aeropuertos where codigo = @Codigo)
		return -1
	if not exists (select * from Ciudades where codigo = @CodCIUDAD)
		return -2
		
	INSERT Aeropuertos(codigo, nombre, direccion, impuestoPar, impuestoLle, codCiudad) Values (@Codigo, @Nombre, @Direccion, @ImpuestoPar, @ImpuestoLle, @CodCIUDAD) -- no me reconoce telefono, ver
	if(@@error != 0)
	
		return -3

	return 1
END
GO

CREATE PROC BuscarAeropuerto
@Codigo VARCHAR(3)
as
begin
	Select *
	From Aeropuertos
	where codigo = @Codigo
end
go

CREATE PROC ModificarAeropuerto
@Codigo VARCHAR(3), 
@Nombre VARCHAR (20),
@Direccion VARCHAR(20),
@ImpuestoPar float, @ImpuestoLle float,
@CodCIUDAD VARCHAR (6)
as
begin
	IF Not exists(select * from Aeropuertos where codigo = @Codigo)
		return -1
	
	IF Not exists(select * from Ciudades where codigo = @CodCIUDAD)
		return -2

	update Aeropuertos
	Set nombre = @Nombre, direccion = @Direccion, impuestoPar = @ImpuestoPar, impuestoLle = @ImpuestoLle, codCiudad = @CodCIUDAD
	where codigo = @Codigo
	if (@@ERROR != 0)
		return -3
	else
		return 1
End
go

Create PROC EliminarAeropuerto
@Codigo VARCHAR(3) 
as
Begin
	IF NOT exists(select * from Aeropuertos where codigo = @Codigo)
		return -1

	IF exists(select * from Vuelos where codOrigen = @Codigo or codDestino = @Codigo)
		return -2

	delete from Aeropuertos where codigo = @Codigo
	if(@@ERROR != 0)
		return -3
	else
		return 1
End
go

--****************************************
-- CIUDAD

create proc AgregarCiudad
@Codigo varchar(6),
@Nombre varchar (15),
@Pais varchar(15)
as
begin
	if  exists (select * from Ciudades where codigo = @codigo)
		return -1

	insert  Ciudades (codigo, nombre, pais) 
		values (@Codigo, @Nombre, @Pais)

	if(@@error != 0)
		return -2
	else
		return 1
end
go

Create proc BuscarCiudad
@Codigo varchar(6)
as 
begin
	select * 
	from Ciudades where codigo = @Codigo
end
go

create proc ModificarCiudad
@Codigo varchar (6),
@Nombre varchar(15),
@Pais varchar(15)
as
begin
	if not exists(select codigo from Ciudades where codigo = @Codigo)
		return -1
	
	
	update Ciudades
	set nombre = @Nombre, pais =@Pais
	where 
	codigo=@Codigo

	if (@@error != 0)
		return -2
	else 
		return 1
end
go

create proc EliminarCiudad
@Codigo varchar(6)
as
begin
	if not exists (select * from Ciudades where codigo = @codigo)
		return -1
	if exists (select * from Aeropuertos where codCiudad = @codigo)
		return -2
	
	delete Ciudades
	where
	codigo=@codigo

	if(@@error != 0)
		return -3
	else
		return 1
end
go

--****************************************
-- EMPLEADOS

Create proc BuscarEmpleado
	@Usuario varchar(30)
as
begin
	select * from Empleados 
	where usuario = @Usuario
end
go

--****************************************
-- CLIENTE

Create proc AgregarCliente
	@Pasaporte varchar(9),
	@NomCliente varchar(20),
	@contraseña varchar (15),
	@Tarjeta varchar(16)
as
begin
	if exists(select * from clientes where pasaporte = @Pasaporte)
		return -1
	
	insert into clientes (pasaporte,nomCliente, contraseña, tarjeta)
	values (@Pasaporte,@NomCliente, @contraseña, @Tarjeta)

	if (@@ERROR != 0)
		return -2
	else 
		return 1
end
go

Create proc BuscarCliente
	@Pasaporte varchar(9)
as
begin
	select * from clientes 
	where pasaporte=@Pasaporte
end
go

Create proc ModificarCliente
	@Pasaporte varchar(9),
	@NomCliente varchar(20),
	@contraseña varchar (15),
	@Tarjeta varchar(16)
as
begin
	if not exists(select * from clientes where pasaporte = @Pasaporte)
		return -1
	
	update Clientes set nomCliente=@NomCliente, contraseña=@contraseña, tarjeta = @Tarjeta
	where pasaporte=@Pasaporte

	if (@@ERROR != 0)
		return -2
	else 
		return 1
end
go

Create proc EliminarCliente
@Pasaporte varchar(9)
as
begin
	if not exists (select * from clientes where pasaporte=@Pasaporte)
		return -1
	if exists ( select * from Pasajes where pasCliente = @Pasaporte)
		return -2
	
	delete from clientes
	where pasaporte = @Pasaporte

	if (@@ERROR !=0)
		return -3
	else 
		return 1
end
go

--****************************************
-- VUELOS

Create proc AgregarVuelo
	@Codigo varchar(15),
	@PrecioPasaj float, 
	@FechaSalida datetime,
	@FechaLlegada datetime,
	@CantAsientos int ,
	@CodOrigen varchar(3),
	@CodDestino varchar(3)
as
begin
	if exists (select * from vuelos where codigo = @Codigo)
		return -1
	if not exists (select * from Aeropuertos where codigo = @CodOrigen)
		return -2
	if not exists (select * from Aeropuertos where codigo = @CodDestino)
		return -3
	if @CodOrigen = @CodDestino
    return -4

	insert Vuelos (codigo,precioPasaj,fechaSalida,fechaLlegada,cantAsientos,codOrigen,codDestino)
	values (@Codigo,@PrecioPasaj,@FechaSalida,@FechaLlegada,@CantAsientos,@CodOrigen,@CodDestino)
	if (@@ERROR != 0)
		return -5
	else
		return 1
end
go

Create proc BuscarVuelo
	@Codigo varchar(15)
as
begin
	select * from Vuelos 
	where codigo = @Codigo
end
go

--****************************************
-- PASAJES

Create proc AgregarVentaPasaje
	@PasCliente varchar(9),
	@CodVuelo varchar(15)
as
begin
	DECLARE @PreTotal float

	if not exists(select * from vuelos where codigo = @CodVuelo)
		return -1

	if not exists (select * from clientes where pasaporte = @PasCliente)
		return -2

	if (select COUNT (*) as 'asientosVendidos' from Pasajes where codVuelo = @CodVuelo) >= (select cantAsientos from Vuelos where codigo = @CodVuelo)
		return -3

	if (select fechaSalida from Vuelos where codigo = @CodVuelo) < GETDATE()
    return -4

	select @PreTotal = V.precioPasaj + AO.impuestoPar + AD.impuestoLle
	from Vuelos V inner join Aeropuertos AO on V.codOrigen = AO.codigo inner join Aeropuertos AD on V.codDestino = AD.codigo
	where V.codigo = @CodVuelo

	insert Pasajes (fechaCompra, preTotal, pasCliente, codVuelo) Values (GETDATE(), @PreTotal, @PasCliente, @CodVuelo)

	if (@@ERROR != 0 )
		return -5
	else
		return 1
end
go

CREATE PROCEDURE ExistePasajeParaClienteYVuelo
    @PasCliente VARCHAR(9),
    @CodVuelo VARCHAR(15)
AS
BEGIN
    SELECT COUNT(*)
    FROM Pasajes
    WHERE pasCliente = @PasCliente AND codVuelo = @CodVuelo;
END;
GO

------------------------------------------------------------------------------------------------------------------

Create proc ListadoAeropuertos
as
Begin
	select * from Aeropuertos
End
go

-- execute ListadoAeropuertos

Create proc ListadoPartida
	@codAeropuerto varchar(3)
as
begin
	select *
		from 
		Vuelos
		where 
		codOrigen = @codAeropuerto and
		fechaSalida >= getdate()
	order by 
		fechaSalida asc
end
go

-- exec listadoPartida cai

Create proc ListadoArribos
@codAeropuerto varchar (3)
as
begin
	select *
	from 
		Vuelos 
	where codDestino = @codAeropuerto and
		fechaLlegada >= getdate()
	order by 
		fechaLlegada asc
end
go

-- exec listadoArribos cai

create proc ListadoHistoricoCompras
	@pasCodigo varchar (9)
as
begin
	select * 
	from pasajes 
	where pasCliente=@pasCodigo
	order by fechaCompra desc
end
go


