-- =========================================
-- | SCRIPT 04: Procedimientos Almacenados |
-- =========================================

-- ===========
-- | PERSONA | -----------------------------------------------------------------------------------------------------------------
-- ===========

DELIMITER $$
CREATE PROCEDURE insertar_persona (
    IN p_docIdentidad VARCHAR(20),
    IN p_nombres VARCHAR(100),
    IN p_apellidoPaterno VARCHAR(50),
    IN p_apellidoMaterno VARCHAR(50),
    IN p_telefono VARCHAR(20),
    IN p_direccion VARCHAR(255),
    IN p_email VARCHAR(100),
    IN p_fechaNacimiento DATE,
    IN p_genero CHAR(1),
    IN p_foto MEDIUMBLOB,
    IN p_username VARCHAR(50)
)
BEGIN
    INSERT INTO Persona (docIdentidad, nombres, apellidoPaterno, apellidoMaterno, telefono, direccion, email, fechaNacimiento, genero, foto, username)
    VALUES (p_docIdentidad, p_nombres, p_apellidoPaterno, p_apellidoMaterno, p_telefono, p_direccion, p_email, p_fechaNacimiento, p_genero, p_foto, p_username);
END$$

CREATE PROCEDURE actualizar_persona (
    IN p_docIdentidad VARCHAR(20),
    /*
    IN p_nombres VARCHAR(100),
    IN p_apellidoPaterno VARCHAR(50),
    IN p_apellidoMaterno VARCHAR(50),
    */
    IN p_telefono VARCHAR(20),
    IN p_direccion VARCHAR(255),
    IN p_email VARCHAR(100)
    /*
    IN p_fechaNacimiento DATE,
    IN p_genero CHAR(1)
    */
)
BEGIN
    UPDATE Persona
    SET /*nombres = p_nombres,
        apellidoPaterno = p_apellidoPaterno,
        apellidoMaterno = p_apellidoMaterno,*/
        telefono = p_telefono,
        direccion = p_direccion,
        email = p_email
        /*fechaNacimiento = p_fechaNacimiento,
        genero = p_genero*/
    WHERE docIdentidad = p_docIdentidad;
END$$

CREATE PROCEDURE eliminar_persona (
    IN p_docIdentidad VARCHAR(20)
)
BEGIN
    DELETE FROM Persona WHERE docIdentidad = p_docIdentidad;
END$$

CREATE PROCEDURE obtener_persona_por_id (
    IN p_docIdentidad VARCHAR(20)
)
BEGIN
    SELECT * FROM Persona WHERE docIdentidad = p_docIdentidad;
END$$

CREATE PROCEDURE listar_personas()
BEGIN
    SELECT * FROM Persona;
END$$

-- ===========
-- | USUARIO | -----------------------------------------------------------------------------------------------------------------
-- ===========

CREATE PROCEDURE insertar_usuario (
    IN p_username VARCHAR(50),
    IN p_password VARCHAR(100)
)
BEGIN
    INSERT INTO Usuario (username, password)
    VALUES (p_username, p_password);
END$$

CREATE PROCEDURE actualizar_usuario (
    IN p_username VARCHAR(50),
    IN p_password VARCHAR(100)
)
BEGIN
    UPDATE Usuario
    SET password = p_password
    WHERE username = p_username;
END$$

CREATE PROCEDURE eliminar_usuario (
    IN p_username VARCHAR(50)
)
BEGIN
    DELETE FROM Usuario WHERE username = p_username;
END$$

CREATE PROCEDURE obtener_usuario_por_username (
    IN p_username VARCHAR(50)
)
BEGIN
    SELECT * FROM Usuario WHERE username = p_username;
END$$

CREATE PROCEDURE listar_usuarios()
BEGIN
    SELECT * FROM Usuario;
END$$

-- ==========
-- | MEDICO | -----------------------------------------------------------------------------------------------------------------
-- ==========

CREATE PROCEDURE insertar_medico (
    IN p_numeroColegiatura VARCHAR(20),
    IN p_docIdentidad VARCHAR(20)
)
BEGIN
    INSERT INTO Medico (numeroColegiatura, docIdentidad, activo)
    VALUES (p_numeroColegiatura, p_docIdentidad, 1);
END$$

-- Pq se actualizaria la colegiatura?
CREATE PROCEDURE actualizar_medico (
    IN p_codigoMedico INT,
    IN p_numeroColegiatura VARCHAR(20)
)
BEGIN
    UPDATE Medico
    SET numeroColegiatura = p_numeroColegiatura
    WHERE codigoMedico = p_codigoMedico;
END$$


CREATE PROCEDURE eliminar_medico (
    IN p_codigoMedico INT
)
BEGIN
    UPDATE Medico SET activo = 0 WHERE codigoMedico = p_codigoMedico;
END$$

CREATE PROCEDURE obtener_medico_por_id (
    IN p_codigoMedico INT
)
BEGIN
    SELECT * FROM Medico WHERE codigoMedico = p_codigoMedico;
END$$

CREATE PROCEDURE listar_medicos()
BEGIN
    SELECT * FROM Medico WHERE activo = 1;
END$$

-- ============
-- | PACIENTE | -----------------------------------------------------------------------------------------------------------------
-- ============

CREATE PROCEDURE insertar_paciente (
    IN p_tipoSangre VARCHAR(10),
    IN p_peso DOUBLE,
    IN p_altura DOUBLE,
    IN p_docIdentidad VARCHAR(20)
)
BEGIN
    INSERT INTO Paciente (tipoSangre, peso, altura, docIdentidad, activo)
    VALUES (p_tipoSangre, p_peso, p_altura, p_docIdentidad, 1);
END$$
CREATE PROCEDURE actualizar_paciente (
    IN p_codigoPaciente INT,
    -- IN p_tipoSangre VARCHAR(10),
    IN p_peso DOUBLE,
    IN p_altura DOUBLE
)
BEGIN
    UPDATE Paciente
    SET -- tipoSangre = p_tipoSangre,
        peso = p_peso,
        altura = p_altura
    WHERE codigoPaciente = p_codigoPaciente;
END$$

CREATE PROCEDURE eliminar_paciente (
    IN p_codigoPaciente INT
)
BEGIN
    UPDATE Paciente SET activo = 0 WHERE codigoPaciente = p_codigoPaciente;
END$$

CREATE PROCEDURE obtener_paciente_por_id (
    IN p_codigoPaciente INT
)
BEGIN
    SELECT * FROM Paciente WHERE codigoPaciente = p_codigoPaciente;
END$$

CREATE PROCEDURE listar_pacientes()
BEGIN
    SELECT * FROM Paciente WHERE activo = 1;
END$$

-- =================
-- | ADMINISTRADOR | -----------------------------------------------------------------------------------------------------------------
-- =================

CREATE PROCEDURE insertar_administrador (
    IN p_codigoAdministrador VARCHAR(20)
)
BEGIN
    INSERT INTO Administrador (codigoAdministrador, activo)
    VALUES (p_codigoAdministrador, 1);
END$$

-- Que actualizaria???
CREATE PROCEDURE actualizar_administrador (
    IN p_codigoAdministrador INT
)
BEGIN
    UPDATE Administrador
    SET activo = 1
    WHERE codigoAdministrador = p_codigoAdministrador;
END$$

CREATE PROCEDURE eliminar_administrador (
    IN p_codigoAdministrador INT
)
BEGIN
    UPDATE Administrador SET activo = 0 WHERE codigoAdministrador = p_codigoAdministrador;
END$$

CREATE PROCEDURE obtener_administrador_por_id (
    IN p_codigoAdministrador INT
)
BEGIN
    SELECT * FROM Administrador WHERE codigoAdministrador = p_codigoAdministrador;
END$$

CREATE PROCEDURE listar_administradores()
BEGIN
    SELECT * FROM Administrador WHERE activo = 1;
END$$

-- ===============
-- | CITA MÉDICA | -----------------------------------------------------------------------------------------------------------------
-- ===============

CREATE PROCEDURE insertar_cita_medica (
	OUT idCita INT,
    IN p_fecha DATE,
    IN p_hora TIME,
    IN p_precio DOUBLE,
    IN p_estado ENUM('PROGRAMADA', 'CANCELADA', 'REALIZADA'),
    IN p_modalidad ENUM('PRESENCIAL', 'VIRTUAL'),
    IN p_codigoPaciente VARCHAR(20),
    IN p_codigoMedico VARCHAR(20),
    IN p_idConsultorio INT
)
BEGIN
    INSERT INTO CitaMedica (fecha, hora, precio, estado, modalidad, codigoPaciente, codigoMedico, idConsultorio)
    VALUES (p_fecha, p_hora, p_precio, p_estado, p_modalidad, p_codigoPaciente, p_codigoMedico, p_idConsultorio);
    SET idCita = @@last_insert_id;
END$$

CREATE PROCEDURE actualizar_cita_medica (
    IN p_idCitaMedica INT,
    IN p_estado ENUM('PROGRAMADA', 'CANCELADA', 'REALIZADA')
)
BEGIN
    UPDATE CitaMedica
    SET estado = p_estado
    WHERE idCitaMedica = p_idCitaMedica;
END$$

CREATE PROCEDURE eliminar_cita_medica (
    IN p_idCitaMedica INT
)
BEGIN
    UPDATE CitaMedica
    SET estado = 'CANCELADA'
    WHERE idCitaMedica = p_idCitaMedica AND estado = 'PROGRAMADA';
END$$

CREATE PROCEDURE obtener_cita_medica_por_id (
    IN p_idCitaMedica INT
)
BEGIN
    SELECT * FROM CitaMedica WHERE idCitaMedica = p_idCitaMedica;
END$$

CREATE PROCEDURE listar_citas_medicas()
BEGIN
    SELECT * FROM CitaMedica;
END$$

-- ====================
-- | REPROGRAMAR CITA | -----------------------------------------------------------------------------------------------------------------
-- ====================

CREATE PROCEDURE reprogramar_cita (
    IN p_idCitaMedica INT,
    IN p_nuevaFecha DATE,
    IN p_nuevaHora TIME
)
BEGIN
    UPDATE CitaMedica
    SET fecha = p_nuevaFecha,
        hora = p_nuevaHora
    WHERE idCitaMedica = p_idCitaMedica AND estado = 'PROGRAMADA';
END$$

-- ===============
-- | DIAGNÓSTICO | -----------------------------------------------------------------------------------------------------------------
-- ===============

CREATE PROCEDURE insertar_diagnostico (
    IN p_idCitaMedica INT,
    IN p_descripcion VARCHAR(255),
    IN p_fecha DATE
)
BEGIN
    INSERT INTO Diagnostico (idDiagnostico, descripcionDiagnostico, fecha)
    VALUES (p_idCitaMedica, p_descripcion, p_fecha);
END$$

CREATE PROCEDURE actualizar_diagnostico (
    IN p_idDiagnostico INT,
    IN p_descripcion VARCHAR(255),
    IN p_fecha DATE
)
BEGIN
    UPDATE Diagnostico
    SET descripcionDiagnostico = p_descripcion,
        fecha = p_fecha
    WHERE idDiagnostico = p_idDiagnostico;
END$$

-- Pq se eliminaria?
CREATE PROCEDURE eliminar_diagnostico (
    IN p_idDiagnostico INT
)
BEGIN
    DELETE FROM Diagnostico WHERE idDiagnostico = p_idDiagnostico;
END$$

-- Listamos por id o mejor por citamedica
CREATE PROCEDURE obtener_diagnostico_por_id (
    IN p_idDiagnostico INT
)
BEGIN
    SELECT * FROM Diagnostico WHERE idDiagnostico = p_idDiagnostico;
END$$

CREATE PROCEDURE listar_diagnosticos()
BEGIN
    SELECT * FROM Diagnostico;
END$$

-- ===============
-- | TRATAMIENTO | --------------------------------------------------------------------------------------------------------
-- ===============

CREATE PROCEDURE insertar_tratamiento (
    IN p_idCitaMedica INT,
    IN p_descripcion VARCHAR(255)
)
BEGIN
    INSERT INTO Tratamiento (idTratamiento, descripcionTratamiento)
    VALUES (p_idCitaMedica, p_descripcion);
END$$

CREATE PROCEDURE actualizar_tratamiento (
    IN p_idTratamiento INT,
    IN p_descripcion VARCHAR(255)
)
BEGIN
    UPDATE Tratamiento
    SET descripcionTratamiento = p_descripcion
    WHERE idTratamiento = p_idTratamiento;
END$$

-- Pq se eliminaria?
CREATE PROCEDURE eliminar_tratamiento (
    IN p_idTratamiento INT
)
BEGIN
    DELETE FROM Tratamiento WHERE idTratamiento = p_idTratamiento;
END$$

-- Listamos por id o mejor por citamedica
CREATE PROCEDURE obtener_tratamiento_por_id (
    IN p_idTratamiento INT
)
BEGIN
    SELECT * FROM Tratamiento WHERE idTratamiento = p_idTratamiento;
END$$

CREATE PROCEDURE listar_tratamientos()
BEGIN
    SELECT * FROM Tratamiento;
END$$

-- =========
-- | LOCAL | ------------------------------------------------------------------------------------------------------------
-- =========

CREATE PROCEDURE insertar_local (
    OUT _idLocal INT,
    IN _direccion VARCHAR(255),
    IN _ubigeo VARCHAR(10),
    IN _ciudad VARCHAR(100),
    IN _departamento VARCHAR(100),
    IN _idEmpresa INT
)
BEGIN
    INSERT INTO Local (direccion, ubigeo, ciudad, departamento, idEmpresa, activo)
    VALUES (_direccion, _ubigeo, _ciudad, _departamento, _idEmpresa, 1);
    SET _idLocal = @@last_insert_id;
END$$

CREATE PROCEDURE actualizar_local (
    IN _idLocal INT,
    IN _direccion VARCHAR(255),
    IN _ubigeo VARCHAR(10),
    IN _ciudad VARCHAR(100),
    IN _departamento VARCHAR(100)
)
BEGIN
    UPDATE Local
    SET direccion = _direccion,
        ubigeo = _ubigeo,
        ciudad = _ciudad,
        departamento = _departamento
    WHERE idLocal = _idLocal;
END$$

CREATE PROCEDURE eliminar_local (
    IN _idLocal INT
)
BEGIN
    UPDATE Local SET activo = 0 WHERE idLocal = _idLocal;
END$$

CREATE PROCEDURE obtener_local_por_id (
    IN _idLocal INT
)
BEGIN
    SELECT * FROM Local WHERE idLocal = _idLocal;
END$$

CREATE PROCEDURE listar_locales()
BEGIN
    SELECT * FROM Local WHERE activo = 1;
END$$

-- ===========
-- | EMPRESA | --------------------------------------------------------------------------------------------------------
-- ===========

CREATE PROCEDURE insertar_empresa (
    OUT _idEmpresa INT,
    IN _nombre VARCHAR(100),
    IN _ruc VARCHAR(20),
    IN _telefonoDeContacto VARCHAR(20),
    IN _logo MEDIUMBLOB,
    IN _linkInstagram VARCHAR(255),
    IN _linkFacebook VARCHAR(255)
)
BEGIN
    INSERT INTO Empresa (nombre, ruc, telefonoDeContacto, logo, linkInstagram, linkFacebook)
    VALUES (_nombre, _ruc, _telefonoDeContacto, _logo, _linkInstagram, _linkFacebook);
    SET _idEmpresa = @@last_insert_id;
END$$

CREATE PROCEDURE actualizar_empresa (
    IN _idEmpresa INT,
    -- IN _nombre VARCHAR(100),
    -- IN _ruc VARCHAR(20),
    IN _telefonoDeContacto VARCHAR(20),
    IN _linkInstagram VARCHAR(255),
    IN _linkFacebook VARCHAR(255)
)
BEGIN
    UPDATE Empresa
    SET -- nombre = _nombre,
        -- ruc = _ruc,
        telefonoDeContacto = _telefonoDeContacto,
        linkInstagram = _linkInstagram,
        linkFacebook = _linkFacebook
    WHERE idEmpresa = _idEmpresa;
END$$

CREATE PROCEDURE obtener_empresa_por_id (
    IN _idEmpresa INT
)
BEGIN
    SELECT * FROM Empresa WHERE idEmpresa = _idEmpresa;
END$$

CREATE PROCEDURE listar_empresas()
BEGIN
    SELECT * FROM Empresa;
END$$

-- =====================
-- | HISTORIAL CLÍNICO | -----------------------------------------------------------------------------------------------------------------
-- =====================

CREATE PROCEDURE insertar_historial_clinico (
    OUT _idHistorial INT,
    IN _fechaCreacion DATE,
    IN _obsGenerales VARCHAR(200),
    IN _codigoPaciente VARCHAR(20),
    IN _idCitaMedica INT
)
BEGIN
    INSERT INTO HistorialClinico (fechaCreacion, obsGenerales, codigoPaciente, idCitaMedica)
    VALUES (_fechaCreacion, _obsGenerales, _codigoPaciente, _idCitaMedica);
    SET _idHistorial = @@last_insert_id;
END$$

CREATE PROCEDURE actualizar_historial_clinico (
    IN _idHistorial INT,
    IN _obsGenerales VARCHAR(200)
)
BEGIN
    UPDATE HistorialClinico
    SET obsGenerales = _obsGenerales
    WHERE idHistorial = _idHistorial;
END$$

-- se eliminaria?
CREATE PROCEDURE eliminar_historial_clinico (
    IN _idHistorial INT
)
BEGIN
    DELETE FROM HistorialClinico WHERE idHistorial = _idHistorial;
END$$

CREATE PROCEDURE obtener_historial_por_id (
    IN _idHistorial INT
)
BEGIN
    SELECT * FROM HistorialClinico WHERE idHistorial = _idHistorial;
END$$

CREATE PROCEDURE listar_historiales_paciente (
    IN _codigoPaciente VARCHAR(20)
)
BEGIN
    SELECT * FROM HistorialClinico WHERE codigoPaciente = _codigoPaciente;
END$$

-- ==================
-- | DISPONIBILIDAD | -----------------------------------------------------------------------------------------------------------------
-- ==================

CREATE PROCEDURE insertar_disponibilidad (
    OUT _idDisponibilidad INT,
    IN _dia ENUM('LUNES','MARTES','MIERCOLES','JUEVES','VIERNES','SABADO','DOMINGO'),
    IN _horaInicio TIME,
    IN _horaFin TIME,
    IN _codigoMedico VARCHAR(20)
)
BEGIN
    INSERT INTO Disponibilidad (dia, horaInicio, horaFin, codigoMedico)
    VALUES (_dia, _horaInicio, _horaFin, _codigoMedico);
    SET _idDisponibilidad = @@last_insert_id;
END$

CREATE PROCEDURE actualizar_disponibilidad (
    IN _idDisponibilidad INT,
    IN _dia ENUM('LUNES','MARTES','MIERCOLES','JUEVES','VIERNES','SABADO','DOMINGO'),
    IN _horaInicio TIME,
    IN _horaFin TIME
)
BEGIN
    UPDATE Disponibilidad
    SET dia = _dia,
        horaInicio = _horaInicio,
        horaFin = _horaFin
    WHERE idDisponibilidad = _idDisponibilidad;
END$$

CREATE PROCEDURE obtener_disponibilidad_por_id (
    IN _idDisponibilidad INT
)
BEGIN
    SELECT * FROM Disponibilidad WHERE idDisponibilidad = _idDisponibilidad;
END$$

CREATE PROCEDURE listar_todas_disponibilidades()
BEGIN
    SELECT * FROM Disponibilidad;
END$$

-- ===============
-- | CONSULTORIO | -----------------------------------------------------------------------------------------------------------------
-- ===============

CREATE PROCEDURE insertar_consultorio (
    OUT _idConsultorio INT,
    IN _numConsultorio INT,
    IN _piso INT,
    IN _idLocal INT,
    IN _activo BOOLEAN
)
BEGIN
    INSERT INTO Consultorio (numConsultorio, piso, idLocal, activo)
    VALUES (_numConsultorio, _piso, _idLocal, _activo);
    SET _idConsultorio = @@last_insert_id;
END$$

-- se actualiza? si está en remodelación o pasa algo nomás creo
CREATE PROCEDURE actualizar_consultorio (
    IN _idConsultorio INT,
    IN _numConsultorio INT,
    IN _piso INT
)
BEGIN
    UPDATE Consultorio
    SET numConsultorio = _numConsultorio,
        piso = _piso
    WHERE idConsultorio = _idConsultorio;
END$$

CREATE PROCEDURE eliminar_consultorio (
    IN _idConsultorio INT
)
BEGIN
    UPDATE Consultorio SET activo = 0 WHERE idConsultorio = _idConsultorio;
END$$

CREATE PROCEDURE obtener_consultorio_por_id (
    IN _idConsultorio INT
)
BEGIN
    SELECT * FROM Consultorio WHERE idConsultorio = _idConsultorio;
END$$

CREATE PROCEDURE listar_consultorios()
BEGIN
    SELECT * FROM Consultorio WHERE activo = 1;
END$$

-- ===========================================
-- | LOCAL - ESPECIALIDAD (tabla intermedia) | -----------------------------------------------------------------------------------------------------------------
-- ===========================================

CREATE PROCEDURE insertar_local_especialidad (
    IN _idLocal INT,
    IN _idEspecialidad INT
)
BEGIN
    INSERT INTO LocalEspecialidad (idLocal, idEspecialidad)
    VALUES (_idLocal, _idEspecialidad);
END$$

CREATE PROCEDURE eliminar_local_especialidad (
    IN _idLocal INT,
    IN _idEspecialidad INT
)
BEGIN
    DELETE FROM LocalEspecialidad
    WHERE idLocal = _idLocal AND idEspecialidad = _idEspecialidad;
END$$

CREATE PROCEDURE listar_especialidades_por_local (
    IN _idLocal INT
)
BEGIN
    SELECT E.* FROM LocalEspecialidad LE
    JOIN Especialidad E ON LE.idEspecialidad = E.idEspecialidad
    WHERE LE.idLocal = _idLocal;
END$$


-- ========================================================================================================================
-- 													EXTRA
-- ========================================================================================================================

-- ==========================
-- | FUNCIONALIDAD DE LOGIN | -----------------------------------------------------------------------------------------------------------------
-- ==========================

CREATE PROCEDURE login_usuario (
    IN _username VARCHAR(50),
    IN _password VARCHAR(100)
)
BEGIN
    SELECT * FROM Usuario
    WHERE username = _username AND password = _password;
END$$

-- ========================
-- | ROLES DEL USUARIO EN LOGIN | -----------------------------------------------------------------------------------------------------------------
-- ========================

CREATE PROCEDURE obtener_roles_usuario (
    IN _username VARCHAR(50)
)
BEGIN
    SELECT rol FROM UsuarioRol WHERE username = _username;
END$$

-- =======================
-- | REPORTES POR FECHAS | -----------------------------------------------------------------------------------------------------------------
-- =======================

-- Citas médicas dentro de un rango de fechas
CREATE PROCEDURE reporte_citas_por_fecha (
    IN _fechaInicio DATE,
    IN _fechaFin DATE
)
BEGIN
    SELECT * FROM CitaMedica
    WHERE fecha BETWEEN _fechaInicio AND _fechaFin;
END$$

-- Diagnósticos por fecha
CREATE PROCEDURE reporte_diagnosticos_por_fecha (
    IN _fechaInicio DATE,
    IN _fechaFin DATE
)
BEGIN
    SELECT * FROM Diagnostico
    WHERE fecha BETWEEN _fechaInicio AND _fechaFin;
END$$

-- =========================================
-- | OBTENER CITAS POR LOCAL Y CONSULTORIO | -----------------------------------------------------------------------------------------------------------------
-- =========================================

CREATE PROCEDURE obtener_citas_por_local_y_consultorio (
    IN _idLocal INT,
    IN _idConsultorio INT
)
BEGIN
    SELECT C.*
    FROM CitaMedica C
    JOIN Consultorio CO ON C.idConsultorio = CO.idConsultorio
    WHERE CO.idLocal = _idLocal
      AND CO.idConsultorio = _idConsultorio
    ORDER BY C.fecha ASC, C.hora ASC;
END$$

-- =======================================
-- | OBTENER DIAGNOSTICO POR CITA MEDICA | -----------------------------------------------------------------------------------------------------------------
-- =======================================

CREATE PROCEDURE obtener_diagnostico_por_cita (
    IN _idCitaMedica INT
)
BEGIN
    SELECT * FROM Diagnostico
    WHERE idDiagnostico = _idCitaMedica;
END$$

-- =======================================
-- | OBTENER TRATAMIENTO POR CITA MEDICA | -----------------------------------------------------------------------------------------------------------------
-- =======================================

CREATE PROCEDURE obtener_tratamiento_por_cita (
    IN _idCitaMedica INT
)
BEGIN
    SELECT * FROM Tratamiento
    WHERE idTratamiento = _idCitaMedica;
END$$

-- =======================================
-- | LISTAR TODAS LAS CITAS DE UN MEDICO | -----------------------------------------------------------------------------------------------------------------
-- =======================================

CREATE PROCEDURE listar_citas_por_medico (
    IN _codigoMedico VARCHAR(20)
)
BEGIN
    SELECT * FROM CitaMedica
    WHERE codigoMedico = _codigoMedico
    ORDER BY fecha ASC, hora ASC;
END$$

-- =========================================
-- | LISTAR TODAS LAS CITAS DE UN PACIENTE | -----------------------------------------------------------------------------------------------------------------
-- =========================================

CREATE PROCEDURE listar_citas_por_paciente (
    IN _codigoPaciente VARCHAR(20)
)
BEGIN
    SELECT * FROM CitaMedica
    WHERE codigoPaciente = _codigoPaciente
    ORDER BY fecha ASC, hora ASC;
END$$

-- ===============================
-- | PROXIMA CITA DE UN PACIENTE | -----------------------------------------------------------------------------------------------------------------
-- ===============================

CREATE PROCEDURE obtener_proxima_cita_por_paciente (
    IN _codigoPaciente VARCHAR(20)
)
BEGIN
    SELECT * FROM CitaMedica
    WHERE codigoPaciente = _codigoPaciente
      AND fecha >= CURDATE()
      AND estado = 'PROGRAMADA'
    ORDER BY fecha ASC, hora ASC
    LIMIT 1;
END$$

-- ========================
-- | PROXIMA DE UN MEDICO | -----------------------------------------------------------------------------------------------------------------
-- ========================

CREATE PROCEDURE obtener_proxima_cita_por_medico (
    IN _codigoMedico VARCHAR(20)
)
BEGIN
    SELECT * FROM CitaMedica
    WHERE codigoMedico = _codigoMedico
      AND fecha >= CURDATE()
      AND estado = 'PROGRAMADA'
    ORDER BY fecha ASC, hora ASC
    LIMIT 1;
END$$

-- =================================================
-- | LISTAR TODAS LAS CITAS FUTURAS DE UN PACIENTE | -----------------------------------------------------------------------------------------------------------------
-- =================================================

CREATE PROCEDURE listar_citas_futuras_por_paciente (
    IN _codigoPaciente VARCHAR(20)
)
BEGIN
    SELECT * FROM CitaMedica
    WHERE codigoPaciente = _codigoPaciente
      AND fecha >= CURDATE()
      AND estado = 'PROGRAMADA'
    ORDER BY fecha ASC, hora ASC;
END$$

-- ===============================================
-- | LISTAR TODAS LAS CITAS FUTURAS DE UN MEDICO | -----------------------------------------------------------------------------------------------------------------
-- ===============================================

CREATE PROCEDURE listar_citas_futuras_por_medico (
    IN _codigoMedico VARCHAR(20)
)
BEGIN
    SELECT * FROM CitaMedica
    WHERE codigoMedico = _codigoMedico
      AND fecha >= CURDATE()
      AND estado = 'PROGRAMADA'
    ORDER BY fecha ASC, hora ASC;
END$$