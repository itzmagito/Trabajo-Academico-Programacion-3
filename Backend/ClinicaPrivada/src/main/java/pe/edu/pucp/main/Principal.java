 package pe.edu.pucp.main;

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

public class Principal {
    public static void main(String[] args){
        // Crear los BOs necesarios
        CitaMedicaBO citaMedicaBO = new CitaMedicaBO();
        DiagnosticoBO diagnosticoBO = new DiagnosticoBO();
        HistorialClinicoBO historialClinicoBO = new HistorialClinicoBO();
        TratamientoBO tratamientoBO = new TratamientoBO();

        // Crear un Médico (hereda de Persona)
        Medico medico = new Medico();
        medico.setDocIdentidad("DNI987654");
        medico.setNombre("Carlos");
        medico.setPrimerApellido("Lopez");
        medico.setSegundoApellido("Gonzales");
        medico.setTelefono("955532211");
        medico.setDireccion("Av. Siempre Viva 123");
        medico.setEmail("carlos.lopez@medico.com");
        medico.setSexo('M');
        medico.setCodigoMedico("M12345");
        medico.setNumeroColegiatura("123456789");
        medico.setEspecialidad(new Especialidad("Cardiología"));

        // Crear un Paciente (hereda de Persona)
        Paciente paciente = new Paciente();
        paciente.setDocIdentidad("DNI12345");
        paciente.setNombre("Ana");
        paciente.setPrimerApellido("Martínez");
        paciente.setSegundoApellido("Sánchez");
        paciente.setTelefono("991122233");
        paciente.setDireccion("Calle Ficticia 456");
        paciente.setEmail("ana.martinez@paciente.com");
        paciente.setSexo('F');
        paciente.setCodigoPaciente("P12345");

        // Crear una Cita Médica
        CitaMedica citaMedica = new CitaMedica();
        citaMedica.setIdCita(1);
        citaMedica.setFecha(LocalDate.of(2023, 9, 15));
        citaMedica.setHora(LocalTime.of(10, 30));
        citaMedica.setPrecio(150.0);
        citaMedica.setEstado(EstadoCita.PROGRAMADA);
        citaMedica.setModalidad(Modalidad.PRESENCIAL);
        citaMedica.setPaciente(paciente);
        citaMedica.setMedico(medico);
        citaMedica.setActivo(true);

        // Insertar la Cita Médica
        int idCita = citaMedicaBO.insertar(citaMedica);
        System.out.println("Cita médica insertada con ID: " + idCita);

        // Crear un Diagnóstico
        Diagnostico diagnostico = new Diagnostico();
        diagnostico.setDescripcionDiagnostico("Diagnóstico de prueba de Cardio");
        diagnostico.setFecha(LocalDate.of(2023, 9, 15));
        diagnostico.setActivo(true);

        // Insertar el Diagnóstico
        int idDiagnostico = diagnosticoBO.insertar(diagnostico);
        System.out.println("Diagnóstico insertado con ID: " + idDiagnostico);

        // Crear Historial Clínico
        HistorialClinico historialClinico = new HistorialClinico();
        historialClinico.setFechaCreacion(LocalDate.of(2023, 9, 15));
        historialClinico.setObsGenerales("Observación general para el paciente Ana Martínez.");
        historialClinico.setActivo(true);

        ArrayList<CitaMedica> citas = new ArrayList<>();
        citas.add(citaMedica);
        historialClinico.setCitasMedicas(citas);

        // Insertar Historial Clínico
        int idHistorial = historialClinicoBO.insertar(historialClinico);
        System.out.println("Historial clínico insertado con ID: " + idHistorial);

        // Crear un Tratamiento
        Tratamiento tratamiento = new Tratamiento();
        tratamiento.setDescripcionTratamiento("Tratamiento inicial para enfermedad cardiovascular");
        tratamiento.setActivo(true);

        // Insertar Tratamiento
        int idTratamiento = tratamientoBO.insertar(tratamiento);
        System.out.println("Tratamiento insertado con ID: " + idTratamiento);
    }
}








//ANTERIOR MAIN
//import java.time.LocalDate;
//import java.time.LocalTime;
//import java.util.ArrayList;
//import pe.edu.pucp.empresa.model.Especialidad;
//
//import pe.edu.pucp.usuario.dao.AdministradorDAO;
//import pe.edu.pucp.usuario.dao.MedicoDAO;
//import pe.edu.pucp.usuario.dao.PacienteDAO;
//import pe.edu.pucp.usuario.model.Administrador;
//import pe.edu.pucp.usuario.model.Medico;
//import pe.edu.pucp.usuario.model.Paciente;
//import pe.edu.pucp.usuario.model.Rol;
//import pe.edu.pucp.usuario.model.Usuario;
//import pe.edu.pucp.usuario.mysql.AdministradorMySQL;
//import pe.edu.pucp.usuario.mysql.MedicoMySQL;
//import pe.edu.pucp.cita.dao.CitaMedicaDAO;
//import pe.edu.pucp.cita.dao.DiagnosticoDAO;
//import pe.edu.pucp.cita.dao.TratamientoDAO;
//import pe.edu.pucp.cita.model.CitaMedica;
//import pe.edu.pucp.cita.model.Diagnostico;
//import pe.edu.pucp.cita.model.EstadoCita;
//import pe.edu.pucp.cita.model.Modalidad;
//import pe.edu.pucp.cita.model.Tratamiento;
//import pe.edu.pucp.cita.mysql.CitaMedicaMySQL;
//import pe.edu.pucp.cita.mysql.DiagnosticoMySQL;
//import pe.edu.pucp.cita.mysql.TratamientoMySQL;
//import pe.edu.pucp.empresa.dao.EspecialidadDAO;
//import pe.edu.pucp.empresa.dao.LocalDAO;
//import pe.edu.pucp.empresa.model.Consultorio;
//import pe.edu.pucp.empresa.model.Empresa;
//import pe.edu.pucp.empresa.model.Local;
//import pe.edu.pucp.empresa.mysql.EspecialidadMySQL;
//import pe.edu.pucp.empresa.mysql.LocalMySQL;
//import pe.edu.pucp.usuario.mysql.PacienteMySQL;
//
//
//public class Principal {
//     public static void main(String[] args){
//         /*
//        INSERT INTO Empresa (nombre, ruc, telefonoDeContacto, logo, linkInstagram, linkFacebook)
//        VALUES ('Clinica 123', '20512345679', '999999999', NULL, 'https://instagram.com/clinica123', 'https://facebook.com/clinica123');
//         */
//        EspecialidadDAO daoEspecialidad = new EspecialidadMySQL();
//        
//        Especialidad espe = new Especialidad("GERIATRIA PREVENTIVA");
//        daoEspecialidad.insertar(espe); // se autogenera el idEspecialidad
//        
//        Especialidad especialidad1 = new Especialidad("NEUROLOGIA");
//        daoEspecialidad.insertar(especialidad1);
//        
//        Especialidad especialidad2 = new Especialidad("PEDIATRIA");
//        daoEspecialidad.insertar(especialidad2);
//        
//       Rol r1=Rol.PACIENTE;
//       Usuario us=new Usuario("prueba1","12345",r1);
//       
//       Paciente paciente1= new Paciente("12345678","JOSE","AVALOS","RIVERA",
//       "123456789","Av los perritos 1123","pepito@hotmail.com",
//               LocalDate.of(1999,12,03),'M',us,"o+",80.4,1.90);
//       
//       
//       Rol r2=Rol.PACIENTE; 
//       Usuario us2=new Usuario("prueba2","14345",r2);
//       Paciente paciente2= new Paciente("00345678","JUAN","ANAYA","SALDAÑA",
//       "123456789","Av los gatitos 1123","juanito@hotmail.com",
//               LocalDate.of(1989,01,03),'M',us2,"o+",60.4,1.67);
//       
//       Rol r3=Rol.MEDICO;
//       //prboar la especlida bien
//       Usuario us3=new Usuario("prueba3","PRObando21",r3);
//       Medico medico1=new Medico("j1251251","PEDRO","ALVAREZ","CEVI",
//       "+51 51251214","Jr de la Union","pedrito51@yahoo.es",
//               LocalDate.of(1960,04,21),'M',us3,espe,"088586");
//       
//       Rol rx=Rol.PACIENTE;
//       Usuario usx=new Usuario("prueba1","12345",rx);
//       
//       Paciente pacientex= new Paciente("j1251251","PEDRO","ALVAREZ","CEVI",
//       "+51 51251214","Jr de la Union","pedrito51@yahoo.es",
//               LocalDate.of(1960,04,21),'M',usx,"o+",80.4,1.90);
//       
//       Rol rol4=Rol.ADMINISTRADOR;
//       Usuario us4=new Usuario("prueba4","ga13a45",rol4);
//       
//       Administrador admin1=new Administrador("51251251","JULIO CESAR",
//               "BARRIOS","LEON","+41 2512714","Calle las palmeiras 512",
//       "JulioBC@hotmail.com",LocalDate.of(2000,01,21),'M',us4);
//        System.out.println(paciente1);
//        System.out.println(paciente2);
//        System.out.println(medico1);
//        System.out.println(admin1);
//        
//       PacienteDAO daoPaciente=new PacienteMySQL();
//       MedicoDAO daoMedico=new MedicoMySQL();
//       AdministradorDAO daoAdministrador =new AdministradorMySQL();
//       daoPaciente.insertar(paciente1);
//       daoMedico.insertar(medico1);
//       daoAdministrador.insertar(admin1);
//       daoPaciente.insertar(paciente2);
//       daoPaciente.insertar(pacientex);
//       //PROBAR 2DO
//       Administrador adminModificado = new Administrador("51251251", "JULIO 2DO NOMBRE ANADIDO",
//        "RAMIREZ", "TORRES", "+41 9999999", "Nueva dirección 123",
//        "julio_modificado@email.com", LocalDate.of(2000, 01, 21), 'M', us4);
//       int filasAfectadas = daoAdministrador.modificar(adminModificado);
//        System.out.println("Filas modificadas: " + filasAfectadas);
//        
//        // probar 3ro elimin
//        int filasEliminadas = daoAdministrador.eliminar("51251251");
//        System.out.println("Filas eliminadas (desactivadas): " + filasEliminadas);
//        
//        // probar listar 
//        Administrador admin2 = new Administrador("11111111", "MARIA", "LOPEZ", "GARCIA", "999999999", "Calle 1",
//        "maria@email.com", LocalDate.of(1995, 5, 15), 'F', us4);
//        Administrador admin3 = new Administrador("22222222", "CARLOS", "RAMIREZ", "MORALES", "888888888", "Calle 2",
//                "carlos@email.com", LocalDate.of(1988, 8, 10), 'M', us4);
//        daoAdministrador.insertar(admin2);
//        daoAdministrador.insertar(admin3);
//        
//        
//        // listar
//        System.out.println("\n Lista de administradores:");
//        for (Administrador a : daoAdministrador.listarTodas()) {
//            System.out.println("- " + a);
//        }
//        
//        //obtener id
//        
//        System.out.println("\nBUSCAR ADMIN POR ID");
//        Administrador adminBuscado = daoAdministrador.obtenerPorId("11111111");
//        if (adminBuscado != null) {
//            System.out.println(" Administrador encontrado: " + adminBuscado);
//        } else {
//            System.out.println(" No se encontro ningun administrador con ese ID.");
//        }
//        
//         //probar medicos modificar
//        Usuario usMed1 = new Usuario("medico5", "clave5", Rol.MEDICO);
//        Usuario usMed2 = new Usuario("medico6", "clave6", Rol.MEDICO);
//        
//        Medico medicoA = new Medico("10000011", "ALBERTO", "TORRES", "HUAMAN",
//        "991122334", "Av. Salaverry 100", "alberto@hospital.com",
//        LocalDate.of(1970, 2, 15), 'M', usMed1, especialidad1, "CMP-A123");
//
//        Medico medicoB = new Medico("10000012", "PAULA", "GOMEZ", "ZEBALLOS",
//        "987654321", "Jr. Independencia 456", "paula@clinic.com",
//        LocalDate.of(1983, 12, 5), 'F', usMed2, especialidad2, "CMP-B456");
//        System.out.println("Insertamos medicos");
//        daoMedico.insertar(medicoA);
//        daoMedico.insertar(medicoB);
//
//        System.out.println("Se insertaron los 2 médicos.");
//        
//         //MODIFICAR EL 2DO MEDICO INSERTADO
//        medicoB.setNombre("PAULA RENATA");
//        medicoB.setDireccion("Av. race 9949");
//        medicoB.setNumeroColegiatura("CMP-MOD999");
//        int filasModificadas = daoMedico.modificar(medicoB);
//        System.out.println("filas modificadas: " + filasModificadas);       
//
//        //Eliminar (desactivar) al primer médico
//        int filasEliminadas4 = daoMedico.eliminar("j1251251");
//       System.out.println("Filas eliminadas (desactivadas): " + filasEliminadas4);      
//       //probar obtenr id medico
//        Medico medicoBuscado = daoMedico.obtenerPorId("10000011");
//        if (medicoBuscado != null) {
//            System.out.println(" Medico encontrado: " + medicoBuscado);
//        } else {
//            System.out.println(" No se encontro ningun medico con ese ID");
//        }
//        
//        
//         //listar metodo 
//         System.out.println(" LISTA DE MEDICOS:");
//        for (Medico m : daoMedico.listarTodas()) {
//           System.out.println("- " + m);
//       }
//        
//        //MODIFICAR PACIENTE, EL PACIETNE1 EN ESTE CASO
//        paciente1.setDireccion("Nueva. Direccion . 123432");
//        paciente1.setAltura(1.95);
//        int filasAfectadasModificarCliente = daoPaciente.modificar(paciente1);
//        System.out.println("Filas modificadas: " + filasAfectadasModificarCliente);
//        
//        // ELIMINAR ( cambio de estado ) dle paciente
//        int filasEliminadasPaciente = daoPaciente.eliminar("12345678");
//        System.out.println("Filas eliminadas (desactivadas): " + filasEliminadasPaciente);
//        //LISTAR PACIENTES
//        System.out.println("Lista de pacientes:");
//        for (Paciente p : daoPaciente.listarTodas()) {
//            System.out.println("- " + p);
//        }
//        //probar con id jose 12345678
//        System.out.println("Buscar paciente por ID:");
//        Paciente pacienteBuscado = daoPaciente.obtenerPorId("12345678"); // cambia por un docIdentidad real
//        if (pacienteBuscado != null) {
//            System.out.println("Paciente encontrado: " + pacienteBuscado);
//        } else {
//            System.out.println("No se encontro ningun paciente con ese ID");
//        }
//        LocalDAO localDAO = new LocalMySQL();
//        Empresa empresa = new Empresa();
//        empresa.setIdEmpresa(1);        //creado en la BD
//
//        //--Probando insertar
//        
//        Local local1 = new Local("Av. Javier Prado Este Cdra. 54 - Surco", "150101", "Lima", "Lima");
//        local1.setEmpresa(empresa);
//        local1.setActivo(true);
//        
//        localDAO.insertar(local1);
//
//        Local local2 = new Local("Calle Los Girasoles 123 - Los Olivos", "150102", "Lima", "Lima");
//        local2.setEmpresa(empresa);
//        local2.setActivo(true);
//
//        localDAO.insertar(local2);
//        
//        int idLocal = 1;  // Ya existe, hay que buscarlo
//        Local localResultado = localDAO.obtenerLocalPorId(idLocal);
//        
//        System.out.println(localResultado);
//        
//        if(localDAO.obtenerLocalPorId(idLocal).isActivo() != false){
//            Local localModificado = new Local();
//            localModificado.setIdLocal(idLocal);
//            localModificado.setDireccion("Av. Primavera 123");
//            localModificado.setUbigeo("150102");
//            localModificado.setCiudad("Lima");
//            localModificado.setDepartamento("Lima");
//
//            localModificado.setEmpresa(empresa);
//            localModificado.setActivo(true);
//
//            int resultadoMod = localDAO.modificar(localModificado);
//            if(resultadoMod == 0){
//                System.out.println("Error al modificar el local.");
//            }
//        } else {
//            System.out.println("No se encontró el local con id: " + idLocal);
//        }
//
//        //--Probando Eliminar   (activo = 0)
//
//        if(localDAO.obtenerLocalPorId(idLocal).isActivo() != false){
//            
//            int resultado = localDAO.eliminar(idLocal);
//            if(resultado == 0){
//                System.out.println("No se pudo eliminar el local.");
//            }
//        } else {
//            System.out.println("No se encontró el local con id: " + idLocal);
//        }        
//        
//        //--Probando Listar Locales
//        ArrayList<Local> locales = localDAO.listarTodas();
//        
//        for(Local l: locales){
//            System.out.println(l);
//        }
//        /*
//        INSERT INTO Consultorio(numConsultorio,piso,idLocal) values (19,2,1);
//        */
//        Consultorio con1 = new Consultorio(1, 21, 2);//debe haber un consultorio en la bd tambien 
//        CitaMedica cita1 = new CitaMedica( LocalDate.now(),  LocalTime.now(), 
//        EstadoCita.PROGRAMADA, 1500.50, Modalidad.PRESENCIAL);
//        cita1.setConsultorio(con1);
//        cita1.setPaciente(paciente1);
//        cita1.setMedico(medicoB);
//        CitaMedicaDAO daoCitaMedica = new CitaMedicaMySQL();
//        daoCitaMedica.insertar(cita1);
//        cita1.setModalidad(Modalidad.VIRTUAL);
//        daoCitaMedica.modificar(cita1);
//        daoCitaMedica.eliminar(1);
//        cita1.setEstado(EstadoCita.PROGRAMADA);
//        daoCitaMedica.modificar(cita1);
//         CitaMedica cita2 = daoCitaMedica.obtenerPorId(1);
//        System.out.println(cita2);
//        ArrayList<CitaMedica> citasMedicas = daoCitaMedica.listarTodas();
//        for(CitaMedica cita : citasMedicas){
//            System.out.println(cita);
//        }
//        Tratamiento trat = new Tratamiento();
//        trat.setDescripcionTratamiento("Paracetamol 400g por 5 dias");
//        TratamientoDAO daoTratamiento = new TratamientoMySQL();
//        daoTratamiento.insertar(trat, cita1.getIdCita());
//        Diagnostico diag = new Diagnostico();
//        diag.setDescripcionDiagnostico("Tiene covid");
//        DiagnosticoDAO daoDiagnostico = new DiagnosticoMySQL();
//        daoDiagnostico.insertar(diag, cita1.getIdCita());
//        trat.setDescripcionTratamiento("Ibuprofeno despues de cada comida");
//        diag.setDescripcionDiagnostico("Tiene tuberculosis");
//        daoTratamiento.modificar(trat, cita1.getIdCita());
//        daoDiagnostico.modificar(diag, cita1.getIdCita());
//    }
//
//}