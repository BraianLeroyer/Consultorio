
package com.company.consultorio.dao;

import com.mycompany.consultorio.model.Turno;
import com.mycompany.consultorio.model.Usuario;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

public class ConsultorioDao {
    private final SessionFactory sessionFactory;

    
    public ConsultorioDao(SessionFactory sessionFactory) {
        this.sessionFactory = sessionFactory;
    }

    // Crear una nueva consulta
    public void crearConsulta(Turno consulta) {
        try (Session session = sessionFactory.openSession()) {
            Transaction tx = session.beginTransaction();
            session.persist(consulta);
            tx.commit();
        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("Error al crear la consulta: " + e.getMessage());
        }
    }

    // Obtener consultas por paciente
    public List<Turno> findByPaciente(Usuario paciente) {
        try (Session session = sessionFactory.openSession()) {
            return session.createQuery("FROM Consulta WHERE paciente = :paciente", Turno.class)
                         .setParameter("paciente", paciente)
                         .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("Error al obtener consultas por paciente: " + e.getMessage());
        }
    }

 
}

