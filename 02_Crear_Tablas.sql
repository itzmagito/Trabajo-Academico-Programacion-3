-- ================================
-- SCRIPT 01: CREACIÓN DE TABLAS
-- ================================

-- Tabla Especialidad
CREATE TABLE Especialidad (
    idEspecialidad INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- Tabla Usuario
CREATE TABLE Usuario (
    username VARCHAR(50) PRIMARY KEY,
    password VARCHAR(100) NOT NULL,
    rol ENUM('PACIENTE', 'MEDICO', 'ADMINISTRADOR')
) ENGINE=InnoDB;

-- Tabla Persona
CREATE TABLE Persona (
    docIdentidad VARCHAR(20) PRIMARY KEY,
    nombres VARCHAR(100),
    apellidoPaterno VARCHAR(50),
    apellidoMaterno VARCHAR(50),
    telefono VARCHAR(20),
    direccion VARCHAR(255),
    email VARCHAR(100),
    fechaNacimiento DATE,
    genero CHAR(1),
    foto MEDIUMBLOB,
    username VARCHAR(50) UNIQUE,
    FOREIGN KEY (username) REFERENCES Usuario(username)
) ENGINE=InnoDB;

-- Tabla Medico
CREATE TABLE Medico (
    codigoMedico VARCHAR(20) PRIMARY KEY,
    numeroColegiatura VARCHAR(20),
    idEspecialidad INT,
    activo INT,
    FOREIGN KEY (idEspecialidad) REFERENCES Especialidad(idEspecialidad),
    FOREIGN KEY (codigoMedico) REFERENCES Persona(docIdentidad)
) ENGINE=InnoDB;

-- Tabla Paciente
CREATE TABLE Paciente (
    codigoPaciente VARCHAR(20) PRIMARY KEY,
    tipoSangre VARCHAR(10),
    peso DOUBLE,
    altura DOUBLE,
    activo INT,
    FOREIGN KEY (codigoPaciente) REFERENCES Persona(docIdentidad)
) ENGINE=InnoDB;

-- Tabla Administrador
CREATE TABLE Administrador (
    codigoAdministrador VARCHAR(20) PRIMARY KEY,
    activo INT,
    FOREIGN KEY (codigoAdministrador) REFERENCES Persona(docIdentidad)
) ENGINE=InnoDB;

-- Tabla Disponibilidad
CREATE TABLE Disponibilidad (
    idDisponibilidad INT AUTO_INCREMENT PRIMARY KEY,
    dia ENUM('LUNES','MARTES','MIERCOLES','JUEVES','VIERNES','SABADO','DOMINGO') NOT NULL,
    horaInicio TIME NOT NULL,
    horaFin TIME NOT NULL,
    codigoMedico VARCHAR(20),
    FOREIGN KEY (codigoMedico) REFERENCES Medico(codigoMedico)
) ENGINE=InnoDB;

-- Tabla Empresa
CREATE TABLE Empresa (
    idEmpresa INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ruc VARCHAR(20) NOT NULL,
    telefonoDeContacto VARCHAR(20),
    logo MEDIUMBLOB,
    linkInstagram VARCHAR(255),
    linkFacebook VARCHAR(255)
) ENGINE=InnoDB;

-- Tabla Local
CREATE TABLE Local (
    idLocal INT AUTO_INCREMENT PRIMARY KEY,
    direccion VARCHAR(255),
    ubigeo VARCHAR(10),
    ciudad VARCHAR(100),
    departamento VARCHAR(100),
    idEmpresa INT,
    activo INT,
    FOREIGN KEY (idEmpresa) REFERENCES Empresa(idEmpresa)
) ENGINE=InnoDB;

-- Tabla intermedia localEspecialidad
CREATE TABLE LocalEspecialidad (
	idLocal INT,
    idEspecialidad INT,
    PRIMARY KEY (idLocal, idEspecialidad),
    FOREIGN KEY (idLocal) REFERENCES Local(idLocal),
    FOREIGN KEY (idEspecialidad) REFERENCES Especialidad(idEspecialidad)
) ENGINE=InnoDB;

-- Tabla Consultorio
CREATE TABLE Consultorio (
    idConsultorio INT AUTO_INCREMENT PRIMARY KEY,
    numConsultorio INT,
    piso INT,
    idLocal INT,
    activo INT,
    codigoMedico VARCHAR(20),
    FOREIGN KEY (codigoMedico) REFERENCES Medico(codigoMedico),
    FOREIGN KEY (idLocal) REFERENCES Local(idLocal)
) ENGINE=InnoDB;

-- Tabla CitaMedica
CREATE TABLE CitaMedica (
    idCitaMedica INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    precio DOUBLE,
    estado ENUM('PROGRAMADA', 'CANCELADA', 'REALIZADA') NOT NULL,
    modalidad ENUM('PRESENCIAL', 'VIRTUAL') NOT NULL,
    codigoPaciente VARCHAR(20),
    codigoMedico VARCHAR(20),
    idConsultorio INT,
    FOREIGN KEY (codigoPaciente) REFERENCES Paciente(codigoPaciente),
    FOREIGN KEY (codigoMedico) REFERENCES Medico(codigoMedico),
    FOREIGN KEY (idConsultorio) REFERENCES Consultorio(idConsultorio)
) ENGINE=InnoDB;

-- Tabla HistorialClinico
CREATE TABLE HistorialClinico (
    idHistorial INT AUTO_INCREMENT PRIMARY KEY,
    fechaCreacion DATE,
    obsGenerales VARCHAR(200),
    codigoPaciente VARCHAR(20),
    idCitaMedica INT,
    FOREIGN KEY (idCitaMedica) REFERENCES CitaMedica(idCitaMedica),
    FOREIGN KEY (codigoPaciente) REFERENCES Paciente(codigoPaciente)
) ENGINE=InnoDB;

-- Tabla Diagnostico
CREATE TABLE Diagnostico (
    idDiagnostico INT AUTO_INCREMENT PRIMARY KEY,
    descripcionDiagnostico VARCHAR(200),
    fecha DATE,
    idCitaMedica INT UNIQUE,
    FOREIGN KEY (idCitaMedica) REFERENCES CitaMedica(idCitaMedica)
) ENGINE=InnoDB;

-- Tabla Tratamiento
CREATE TABLE Tratamiento (
	idTratamiento INT AUTO_INCREMENT PRIMARY KEY,
    descripcionTratamiento VARCHAR(200),
    idCitaMedica INT UNIQUE,
    FOREIGN KEY (idCitaMedica) REFERENCES CitaMedica(idCitaMedica)
) ENGINE=InnoDB;

