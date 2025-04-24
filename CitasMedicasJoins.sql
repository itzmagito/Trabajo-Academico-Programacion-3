select c.fecha, c.codigoPaciente as CodPaciente, p.peso, c.codigoMedico as CodMedico ,m.numeroColegiatura as Colegiatura,
con.numConsultorio as 'Num. Consultorio', con.piso, l.direccion, t.idTratamiento,t.descripcionTratamiento as Tratamiento, d.idDiagnostico, d.descripcionDiagnostico as Diagnostico from CitaMedica c
inner join Paciente p on p.codigoPaciente=c.codigoPaciente
inner join Medico m on m.codigoMedico = c.codigoMedico
inner join Consultorio con on con.idConsultorio=c.idConsultorio
inner join Local l on con.idLocal=l.idLocal
inner join Tratamiento t on t.idCitaMedica=c.idCitaMedica
inner join Diagnostico d on t.idCitaMedica=c.idCitaMedica;