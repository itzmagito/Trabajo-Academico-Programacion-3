/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package pe.edu.pucp.cita.dao;

import pe.edu.pucp.cita.model.Diagnostico;

public interface DiagnosticoDAO {
    int insertar(Diagnostico diagnostico, int idCita);
    int modificar(Diagnostico diagnostico, int idCita);
    //int eliminar(int idTratamiento);
    Diagnostico obtenerPorId(int idCita);
    //ArrayList<Tratamiento> listarTodas();
}
