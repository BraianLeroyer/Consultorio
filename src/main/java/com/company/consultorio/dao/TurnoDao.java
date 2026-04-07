package com.company.consultorio.dao;

import com.mycompany.consultorio.model.Turno;
import com.mycompany.consultorio.util.HibernateUtil;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class TurnoDao {

    public void registrarTurno(Turno turno) {
        if (turno == null) {
            throw new IllegalArgumentException("El turno no puede ser null");
        }

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();

            session.persist(turno);

            transaction.commit();

        } catch (Exception e) {
            if (transaction != null) {
                try {
                    transaction.rollback();
                } catch (Exception rollbackEx) {
                    throw new RuntimeException("Error " + e.getMessage(), e);

                }
            }
            throw new RuntimeException("Error al registrar el turno: " + e.getMessage(), e);
        }
    }

    public List<Turno> listarPorMedico(int idMedico) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM Turno t WHERE t.medico.id = :idMedico ORDER BY t.fecha";
            return session.createQuery(hql, Turno.class)
                    .setParameter("idMedico", idMedico)
                    .getResultList();
        }
    }

    public List<Turno> listarTurnosPorMedico(int idMedico) {
        if (idMedico <= 0) {
            throw new IllegalArgumentException("El ID del médico no puede ser menor o igual a 0");
        }

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            String hql = """
            FROM Turno t 
            JOIN FETCH t.paciente 
            WHERE t.medico.id = :idMedico
            ORDER BY t.fecha
            """;

            return session.createQuery(hql, Turno.class)
                    .setParameter("idMedico", idMedico)
                    .getResultList();

        } catch (Exception e) {
            throw new RuntimeException("Error al listar turnos del médico ID: " + idMedico, e);
        }
    }

    public List<Turno> listarPorPaciente(int idPaciente) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM Turno t WHERE t.paciente.id = :idPac ORDER BY t.fecha DESC";
            List<Turno> resultado = session.createQuery(hql, Turno.class)
                    .setParameter("idPac", idPaciente)
                    .getResultList();
            return resultado;
        } catch (Exception e) {
            throw new RuntimeException("Error al listar turnos del paciente ID: " + idPaciente, e);
        }
    }

    public List<Turno> listarTodosLosTurnos() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM Turno t "
                    + "JOIN FETCH t.paciente "
                    + "JOIN FETCH t.medico "
                    + "ORDER BY t.fecha DESC";

            return session.createQuery(hql, Turno.class).getResultList();
        } catch (Exception e) {
            throw new RuntimeException("Error al listar todos los turnos para el Admin", e);
        }
    }

    public void actualizar(Turno turno) {
        if (turno == null) {
            throw new IllegalArgumentException("El turno no puede ser null");
        }

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();

            session.merge(turno);
            tx.commit();

        } catch (Exception e) {
            throw new RuntimeException("Error al actualizar turno ID " + turno.getId(), e);
        }
    }

    public Turno buscarPorId(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Turno.class, id);
        }
    }
}
