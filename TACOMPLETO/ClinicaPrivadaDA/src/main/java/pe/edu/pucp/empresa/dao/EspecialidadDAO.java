/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package pe.edu.pucp.empresa.dao;

import java.util.ArrayList;
import pe.edu.pucp.empresa.model.Especialidad;

public interface EspecialidadDAO {
    int insertar(Especialidad especialidad);
    int modificar(Especialidad especialidad);
    ArrayList<Especialidad> listarTodas();
    Especialidad obtenerPorId(int idEspecialidad);
}

