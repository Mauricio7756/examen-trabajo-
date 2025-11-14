CREATE DATABASE BibliotecaBD;
GO
USE BibliotecaBD;
GO
CREATE TABLE Libros (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Titulo NVARCHAR(255),
    Autor NVARCHAR(255),
    Editorial NVARCHAR(255),
    Paginas INT,
    Idioma NVARCHAR(100),
    Categoria NVARCHAR(100),
    Año NVARCHAR(10),
    Descripcion NVARCHAR(MAX),
    Portada NVARCHAR(MAX),
    Pdf NVARCHAR(MAX)
);
GO

CREATE TABLE Usuarios (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Correo NVARCHAR(100) UNIQUE NOT NULL,
    Contraseña NVARCHAR(100) NOT NULL,
    Tipo NVARCHAR(10) CHECK (Tipo IN ('lector', 'admin')) DEFAULT 'lector'
);
GO

CREATE TABLE Prestamos (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Id_Usuario INT NOT NULL,
    Id_Libro INT NOT NULL,
    Fecha_Prestamo DATETIME DEFAULT GETDATE(),
    Estado NVARCHAR(10) CHECK (Estado IN ('activo', 'devuelto')) DEFAULT 'activo',
    FOREIGN KEY (Id_Usuario) REFERENCES Usuarios(Id),
    FOREIGN KEY (Id_Libro) REFERENCES Libros(Id)
);
GOx