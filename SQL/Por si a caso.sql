DELIMITER $$

CREATE PROCEDURE listar_administradores()
BEGIN
    SELECT 
        p.docIdentidad, p.nombres, p.primerApellido, p.segundoApellido,
        p.telefono, p.direccion, p.email, p.fechaNacimiento, p.genero, p.foto,
        a.activo
    FROM Persona p
    INNER JOIN Administrador a ON p.docIdentidad = a.codigoAdministrador
    WHERE a.activo = 1;
END $$

CREATE PROCEDURE listar_administradores()
BEGIN
    SELECT 
        p.docIdentidad, p.nombres, p.primerApellido, p.segundoApellido, a.activo
    FROM Persona p
    INNER JOIN Administrador a ON p.docIdentidad = a.codigoAdministrador;
END $$