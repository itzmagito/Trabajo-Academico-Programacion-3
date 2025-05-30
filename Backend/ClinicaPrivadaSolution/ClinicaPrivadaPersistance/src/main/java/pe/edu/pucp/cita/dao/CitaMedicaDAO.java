package pe.edu.pucp.cita.dao;

import java.time.LocalDate;
import java.util.ArrayList;
import pe.edu.pucp.cita.model.CitaMedica;
import pe.edu.pucp.dao.ICrud;

public interface CitaMedicaDAO extends ICrud<CitaMedica>{
    int modificarCitaMedico(CitaMedica citaMedica);
    int modificarCitaPaciente(CitaMedica citaMedica);
    int cancelarCitaMedica(int idCitaMedica);
    ArrayList<CitaMedica> obtenerCitasPorFecha(LocalDate fechaInicio, LocalDate fechaFin);
}
