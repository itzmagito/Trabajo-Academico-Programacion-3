
package pe.edu.pucp.usuario.dao;

import java.util.ArrayList;
import pe.edu.pucp.usuario.model.Medico;


public interface MedicoDAO {
    String insertar(Medico medico);
    int modificar(Medico medico);
    int eliminar(String codigo);
    ArrayList<Medico> listarTodas();
    public Medico obtenerPorId(String codigoMedico);
}
