
package pe.edu.pucp.usuario.dao;

import java.util.ArrayList;
import pe.edu.pucp.usuario.model.Paciente;

public interface PacienteDAO {
    String insertar(Paciente paciente);
    int modificar(Paciente paciente);
    int eliminar(String codigoPaciente);
    ArrayList<Paciente> listarTodas();
    Paciente obtenerPorId (String codigoPaciente);
}
