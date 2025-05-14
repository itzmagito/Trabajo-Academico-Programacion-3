package pe.edu.pucp.usuario.dao;

import pe.edu.pucp.dao.ICrud;
import pe.edu.pucp.usuario.model.Persona;

public interface PersonaDAO extends ICrud<Persona>{
    int obtenerPorIdPadre(String docIdentidad);
    int eliminar(String idModelo);
}
