
package pe.edu.pucp.usuario.dao;

import java.util.ArrayList;
import pe.edu.pucp.usuario.model.Administrador;

public interface AdministradorDAO {
    String insertar(Administrador admin);
    int modificar(Administrador admin);
    int eliminar(String codigoAdministrador);
    ArrayList<Administrador> listarTodas();
    Administrador obtenerPorId(String codigoAdministrador);

}
