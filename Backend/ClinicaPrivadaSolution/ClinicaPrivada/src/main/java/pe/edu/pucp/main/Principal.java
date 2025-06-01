package pe.edu.pucp.main;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import pe.edu.pucp.cita.model.Diagnostico;
import pe.edu.pucp.cita.model.HistorialClinico;
import pe.edu.pucp.cita.model.Tratamiento;
import pe.edu.pucp.cita.model.CitaMedica;
import pe.edu.pucp.cita.bo.DiagnosticoBO;
import pe.edu.pucp.cita.bo.HistorialClinicoBO;
import pe.edu.pucp.cita.bo.TratamientoBO;
import pe.edu.pucp.cita.bo.CitaMedicaBO;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import pe.edu.pucp.cita.model.EstadoCita;
import pe.edu.pucp.cita.model.Modalidad;
import pe.edu.pucp.empresa.model.Especialidad;
import pe.edu.pucp.usuario.model.Medico;
import pe.edu.pucp.usuario.model.Paciente;
import pe.edu.pucp.usuario.bo.AdministradorBO;
import pe.edu.pucp.usuario.bo.MedicoBO;
import pe.edu.pucp.usuario.bo.PacienteBO;
import pe.edu.pucp.usuario.dao.PacienteDAO;
import pe.edu.pucp.usuario.model.Administrador;
import pe.edu.pucp.usuario.model.Rol;
import pe.edu.pucp.usuario.model.Usuario;
import pe.edu.pucp.usuario.mysql.PacienteMySQL;

import pe.edu.pucp.empresa.model.Empresa;
import pe.edu.pucp.empresa.model.Local;
import pe.edu.pucp.empresa.bo.EmpresaBO;
import pe.edu.pucp.empresa.bo.LocalBO;
import pe.edu.pucp.empresa.model.Departamento;

public class Principal {
    public static void main(String[] args) throws IOException, Exception{
        
        String rutaFoto = "C:/Users/Mathias/Desktop/TA LAB 8/AltF4-main/Backend/foto.png";
            byte[] foto = Files.readAllBytes(Paths.get(rutaFoto));
        Usuario usuario = new Usuario("usuarioPaciente3", "clave1234", Rol.PACIENTE);
        Usuario usuario2 = new Usuario("usuarioAdmin3", "clave1234", Rol.ADMINISTRADOR);
        Usuario usuario3 = new Usuario("usuarioMedico3", "clave1234", Rol.MEDICO);
        
        Paciente paciente = new Paciente("12445678","CARLOS","HUAYTA","RIVERA","123356789","Av los gatitos 1123","CarloHR@hotmail.com",LocalDate.of(1997, 12, 3),'M',foto,
                usuario,2,90.4,1.90
            ); 
        
        PacienteBO pacienteBO = new PacienteBO();
        pacienteBO.insertar((paciente));
        paciente.setAltura(1.95);
        pacienteBO.modificar(paciente);
       // pacienteBO.eliminar(paciente.getCodigoPaciente());
        ArrayList<Paciente> lista = pacienteBO.listarTodos();
        System.out.println("Lista de pacientes:");
        for(Paciente p: lista){
            System.out.println("- " + p.getNombre() + " " + p.getPrimerApellido());
        }
        
        Paciente pacienteobtenido = pacienteBO.obtenerPorId(paciente.getDocIdentidad());
        if(pacienteobtenido != null){
            System.out.println("Paciente encontrado: " + pacienteobtenido.getNombre());
        } else {
            System.out.println("Paciente no encontrado.");
        }
        System.out.println("AHORA PROBAMOS ADMINISTRADOR");
        // para administrador
        AdministradorBO adminBO = new AdministradorBO();
        Administrador admin = new Administrador(
        "10101010", "MARÍA", "TORRES", "VALDIVIA",
        "987654321", "Av. Principal 123", "maria.torres@email.com",
        LocalDate.of(1990, 3, 15), 'F',foto,usuario2);
        adminBO.insertar(admin);      
        admin.setDireccion("Nueva Direccion modificado");
        adminBO.modificar(admin);
        //adminBO.eliminar(admin.getDocIdentidad());
        admin.setActivo(true); // esto es para la lista ya que solo muestra activos
        
        ArrayList<Administrador> listaAdmins = adminBO.listarTodos();
        System.out.println("Lista de Admins:");
        for(Administrador a: listaAdmins){
            System.out.println("- " + a.getNombre() + " " + a.getPrimerApellido());
        }
        
        
        Administrador adminobtenido = adminBO.obtenerPorId(admin.getDocIdentidad());
        if(adminobtenido != null){
            System.out.println("Admin encontrado: " + adminobtenido.getNombre());
        } else {
            System.out.println("Admin no encontrado.");
        }
        
        System.out.println("AHORA PROBAMOS MEDICOS");
        // primer isnertamos en la bd
        Especialidad espe = new Especialidad();
        espe.setIdEspecialidad(1);
        
        Medico medi = new Medico("12464278","MATHIAS","SANCHEZ","RIVERA","123354389","Av los  perros  1123","asdd@hotmail.com",LocalDate.of(1997, 12, 3),'M',foto,
                usuario3,espe,"ASD-3244");
        MedicoBO medicoBO = new MedicoBO();
        medicoBO.insertar(medi);
        
        medi.setDireccion("Nueva dirección actualizada 789");
        medi.setNumeroColegiatura("CMP-456789");
        int resultadoModificar = medicoBO.modificar(medi);
        System.out.println("verificacion: " + resultadoModificar); // sale 1 funca, sale 0 no
        
        int resultadoEliminar = medicoBO.eliminar("12464278");
        System.out.println("Resultado de eliminar medico: " + resultadoEliminar); // misma lopgica
        
        ArrayList<Medico> medicos = medicoBO.listarTodos();
        for (Medico m : medicos) {
            System.out.println(" - " + m.getNombre() + " " + m.getPrimerApellido());
        }

        Medico medicoBuscado = medicoBO.obtenerPorId("12464278");
        if (medicoBuscado != null) {
            System.out.println("Medico encontrado: " + medicoBuscado.getNombre() + " " + medicoBuscado.getPrimerApellido());
        } else {
            System.out.println("no hubo medicos");
        }
        
        
        
        
        //Departamento id: 1, nombre: "Lima"
        
        //Ciudad id: 1, nombre: "Lima Metropolitana"
        
        // Crear Empresa
        Empresa empresa = new Empresa();
        empresa.setIdEmpresa(1);

        // Crear Local
        Local local = new Local("Av. Las Palmas 456", "150101", 1, 1);
        local.setActivo(true);
        local.setEmpresa(empresa);

        // Crear BO y llamar insertar
        LocalBO localBO = new LocalBO();
        localBO.insertar(local);

        
//        Encriptamiento encriptamiento = 
//                new Encriptamiento();
//        
//        System.out.println(encriptamiento.generarClave());
//        
//        String passwordencriptado = 
//                encriptamiento.encriptar("*C0mp1l4N0C0rr3#", 
//                "5rYFnCqDp3XsxOTjYoAB6A==");
//        System.out.println(passwordencriptado);
        
        
        
        
//        System.out.println("Resultado de insertar paciente: " + resultado);
            
        // Crear los BOs necesarios
//        CitaMedicaBO citaMedicaBO = new CitaMedicaBO();
//        DiagnosticoBO diagnosticoBO = new DiagnosticoBO();
//        HistorialClinicoBO historialClinicoBO = new HistorialClinicoBO();
//        TratamientoBO tratamientoBO = new TratamientoBO();
//
//        // Crear un Médico (hereda de Persona)
//        Medico medico = new Medico();
//        medico.setDocIdentidad("DNI987654");
//        medico.setNombre("Carlos");
//        medico.setPrimerApellido("Lopez");
//        medico.setSegundoApellido("Gonzales");
//        medico.setTelefono("955532211");
//        medico.setDireccion("Av. Siempre Viva 123");
//        medico.setEmail("carlos.lopez@medico.com");
//        medico.setSexo('M');
//        medico.setCodigoMedico("M12345");
//        medico.setNumeroColegiatura("123456789");
//        medico.setEspecialidad(new Especialidad("Cardiología"));
//
//        // Crear un Paciente (hereda de Persona)
//        Paciente paciente = new Paciente();
//        paciente.setDocIdentidad("DNI12345");
//        paciente.setNombre("Ana");
//        paciente.setPrimerApellido("Martínez");
//        paciente.setSegundoApellido("Sánchez");
//        paciente.setTelefono("991122233");
//        paciente.setDireccion("Calle Ficticia 456");
//        paciente.setEmail("ana.martinez@paciente.com");
//        paciente.setSexo('F');
//        paciente.setCodigoPaciente("P12345");
//
//        // Crear una Cita Médica
//        CitaMedica citaMedica = new CitaMedica();
//        citaMedica.setIdCita(1);
//        citaMedica.setFecha(LocalDate.of(2023, 9, 15));
//        citaMedica.setHora(LocalTime.of(10, 30));
//        citaMedica.setPrecio(150.0);
//        citaMedica.setEstado(EstadoCita.PROGRAMADA);
//        citaMedica.setModalidad(Modalidad.PRESENCIAL);
//        citaMedica.setPaciente(paciente);
//        citaMedica.setMedico(medico);
//        citaMedica.setActivo(true);
//
//        // Insertar la Cita Médica
//        int idCita = citaMedicaBO.insertar(citaMedica);
//        System.out.println("Cita médica insertada con ID: " + idCita);
//
//        // Crear un Diagnóstico
//        Diagnostico diagnostico = new Diagnostico();
//        diagnostico.setDescripcionDiagnostico("Diagnóstico de prueba de Cardio");
//        diagnostico.setFecha(LocalDate.of(2023, 9, 15));
//        diagnostico.setActivo(true);
//
//        // Insertar el Diagnóstico
//        int idDiagnostico = diagnosticoBO.insertar(diagnostico);
//        System.out.println("Diagnóstico insertado con ID: " + idDiagnostico);
//
//        // Crear Historial Clínico
//        HistorialClinico historialClinico = new HistorialClinico();
//        historialClinico.setFechaCreacion(LocalDate.of(2023, 9, 15));
//        historialClinico.setObsGenerales("Observación general para el paciente Ana Martínez.");
//        historialClinico.setActivo(true);
//
//        ArrayList<CitaMedica> citas = new ArrayList<>();
//        citas.add(citaMedica);
//        historialClinico.setCitasMedicas(citas);
//
//        // Insertar Historial Clínico
//        int idHistorial = historialClinicoBO.insertar(historialClinico);
//        System.out.println("Historial clínico insertado con ID: " + idHistorial);
//
//        // Crear un Tratamiento
//        Tratamiento tratamiento = new Tratamiento();
//        tratamiento.setDescripcionTratamiento("Tratamiento inicial para enfermedad cardiovascular");
//        tratamiento.setActivo(true);
//
//        // Insertar Tratamiento
//        int idTratamiento = tratamientoBO.insertar(tratamiento);
//        System.out.println("Tratamiento insertado con ID: " + idTratamiento);
    }
}

