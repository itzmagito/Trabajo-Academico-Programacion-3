package pe.edu.pucp.usuario.dao;

import pe.edu.pucp.dao.ICrud;
import pe.edu.pucp.usuario.model.Medico;

public interface MedicoDAO extends ICrud<Medico>{
    public Medico obtenerPorId(String codigoMedico);
    int eliminar(String codigoMedico);
}
