
package pe.edu.pucp.empresa.dao;

import java.util.ArrayList;
import pe.edu.pucp.empresa.model.Local;

public interface LocalDAO {
    int insertar(Local local);
    int modificar(Local local);
    int eliminar(int local);
    ArrayList<Local> listarTodas();
    Local obtenerLocalPorId(int idLocal);
}
