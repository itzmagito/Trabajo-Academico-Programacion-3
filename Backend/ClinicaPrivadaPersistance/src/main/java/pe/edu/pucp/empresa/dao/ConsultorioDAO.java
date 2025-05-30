package pe.edu.pucp.empresa.dao;

import pe.edu.pucp.dao.ICrud;
import pe.edu.pucp.empresa.model.Consultorio;

public interface ConsultorioDAO extends ICrud<Consultorio>{
    Consultorio obtenerPorId(int idConsultorio);
}
