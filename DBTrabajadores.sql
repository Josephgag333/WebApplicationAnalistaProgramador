CREATE DATABASE TrabajadoresPrueba;
GO

USE TrabajadoresPrueba;
GO

CREATE TABLE dbo.Trabajadores
(
    TrabajadorId INT IDENTITY(1,1) PRIMARY KEY,
    Nombres NVARCHAR(100) NOT NULL,
    Apellidos NVARCHAR(100) NOT NULL,
    TipoDocumento VARCHAR(10) NOT NULL,
    NumeroDocumento VARCHAR(20) NOT NULL UNIQUE,
    Sexo CHAR(1) NOT NULL,
    FechaNacimiento DATE NOT NULL,
    FotoUrl NVARCHAR(300) NULL,
    Direccion NVARCHAR(200) NULL,
    Activo BIT NOT NULL DEFAULT (1),
    FechaRegistro DATETIME2(0) NOT NULL DEFAULT (SYSDATETIME()),
	CONSTRAINT CK_Sexo CHECK (Sexo IN ('M','F')),
	CONSTRAINT CK_TipoDocumento CHECK (TipoDocumento IN ('DNI','CE','PAS'))
);
GO

-- Listar 
CREATE OR ALTER PROCEDURE dbo.sp_Trabajador_Listar
    @Sexo CHAR(1) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        TrabajadorId,
        Nombres,
        Apellidos,
        TipoDocumento,
        NumeroDocumento,
        Sexo,
        FechaNacimiento,
        FotoUrl,
        Direccion,
        Activo,
        FechaRegistro
    FROM dbo.Trabajadores
    WHERE Activo = 1
      AND (@Sexo IS NULL OR Sexo = @Sexo)
    ORDER BY Apellidos, Nombres;
END;
GO
-- Listar por Id
CREATE OR ALTER PROCEDURE dbo.sp_Trabajador_ObtenerPorId
    @TrabajadorId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        TrabajadorId,
        Nombres,
        Apellidos,
        TipoDocumento,
        NumeroDocumento,
        Sexo,
        FechaNacimiento,
        FotoUrl,
        Direccion,
        Activo,
        FechaRegistro
    FROM dbo.Trabajadores
    WHERE TrabajadorId = @TrabajadorId
      AND Activo = 1;
END;
GO
-- Insertar
CREATE OR ALTER PROCEDURE dbo.sp_Trabajador_Insertar
    @Nombres NVARCHAR(100),
    @Apellidos NVARCHAR(100),
    @TipoDocumento VARCHAR(10),
    @NumeroDocumento VARCHAR(20),
    @Sexo CHAR(1),
    @FechaNacimiento DATE,
    @FotoUrl NVARCHAR(300) = NULL,
    @Direccion NVARCHAR(200) = NULL,
    @NuevoId INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Trabajadores
    (
        Nombres,
        Apellidos,
        TipoDocumento,
        NumeroDocumento,
        Sexo,
        FechaNacimiento,
        FotoUrl,
        Direccion,
        Activo
    )
    VALUES
    (
        @Nombres,
        @Apellidos,
        @TipoDocumento,
        @NumeroDocumento,
        @Sexo,
        @FechaNacimiento,
        @FotoUrl,
        @Direccion,
        1
    );

    SET @NuevoId = SCOPE_IDENTITY();
END;
GO
-- Actualizar
CREATE OR ALTER PROCEDURE dbo.sp_Trabajador_Actualizar
    @TrabajadorId INT,
    @Nombres NVARCHAR(100),
    @Apellidos NVARCHAR(100),
    @TipoDocumento VARCHAR(10),
    @NumeroDocumento VARCHAR(20),
    @Sexo CHAR(1),
    @FechaNacimiento DATE,
    @FotoUrl NVARCHAR(300) = NULL,
    @Direccion NVARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Trabajadores
    SET
        Nombres = @Nombres,
        Apellidos = @Apellidos,
        TipoDocumento = @TipoDocumento,
        NumeroDocumento = @NumeroDocumento,
        Sexo = @Sexo,
        FechaNacimiento = @FechaNacimiento,
        FotoUrl = @FotoUrl,
        Direccion = @Direccion
    WHERE TrabajadorId = @TrabajadorId
      AND Activo = 1;
END;
GO
-- Eliminar
CREATE OR ALTER PROCEDURE dbo.sp_Trabajador_Eliminar
    @TrabajadorId INT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Trabajadores
    SET Activo = 0
    WHERE TrabajadorId = @TrabajadorId;
END;
GO

INSERT INTO dbo.Trabajadores
(Nombres, Apellidos, TipoDocumento, NumeroDocumento, Sexo, FechaNacimiento, FotoUrl, Direccion) VALUES
('Carlos Alberto', 'Ramírez Torres', 'DNI', '70234561', 'M', '1990-03-15', 'https://mi-bucket-s3.s3.amazonaws.com/trabajadores/carlos-ramirez.jpg', 'Av. Universitaria 123, Lima'),
('María Fernanda', 'Gómez Salazar', 'DNI', '74890123', 'F', '1993-07-22', 'https://mi-bucket-s3.s3.amazonaws.com/trabajadores/maria-gomez.jpg', 'Jr. Las Flores 456, San Miguel'),
('José Luis', 'Pérez Rojas', 'DNI', '71548963', 'M', '1988-11-02', 'https://mi-bucket-s3.s3.amazonaws.com/trabajadores/jose-perez.jpg', 'Calle Lima 789, Miraflores'),
('Ana Patricia', 'Huamán Quispe', 'DNI', '75489631', 'F', '1995-01-30', 'https://mi-bucket-s3.s3.amazonaws.com/trabajadores/ana-huaman.jpg', 'Pasaje Los Olivos 321, Surco'),
('Luis Enrique', 'Salinas Paredes', 'CE',  'E12345678','M', '1985-05-09', 'https://mi-bucket-s3.s3.amazonaws.com/trabajadores/luis-salinas.jpg', 'Av. La Marina 2500, Pueblo Libre'),
('Rocío Daniela', 'Castro Vega', 'DNI', '70458796', 'F', '1992-09-18', 'https://mi-bucket-s3.s3.amazonaws.com/trabajadores/rocio-castro.jpg', 'Jr. Amazonas 147, La Molina'),
('Miguel Ángel', 'Sánchez León', 'DNI', '70123459', 'M', '1991-12-12', 'https://mi-bucket-s3.s3.amazonaws.com/trabajadores/miguel-sanchez.jpg', 'Av. Javier Prado 999, San Isidro'),
('Patricia Elena', 'Vargas Silva', 'DNI', '75896412', 'F', '1989-04-05', 'https://mi-bucket-s3.s3.amazonaws.com/trabajadores/patricia-vargas.jpg', 'Calle Los Cedros 85, San Borja'),
('Andrés Mauricio', 'Ruiz Carrillo', 'DNI', '70984563', 'M', '1994-06-27', 'https://mi-bucket-s3.s3.amazonaws.com/trabajadores/andres-ruiz.jpg', 'Av. Brasil 1500, Jesús María'),
('Lucía Carolina', 'Chávez Mendoza', 'DNI', '74589632', 'F', '1996-08-10', 'https://mi-bucket-s3.s3.amazonaws.com/trabajadores/lucia-chavez.jpg', 'Jr. San Martín 350, Cercado de Lima');
GO
