package com.company.consultorio.dao;

import com.mycompany.consultorio.model.Medico;
import com.mycompany.consultorio.util.HibernateUtil;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

public class MedicoDao implements Dao<Medico> {

    private final SessionFactory sessionFactory;

    public MedicoDao() {
        this.sessionFactory = HibernateUtil.getSessionFactory();

    }

    public MedicoDao(SessionFactory sessionFactory) {
        this.sessionFactory = sessionFactory;
    }

    @Override
    public void save(Medico medico) {
        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();
            session.persist(medico);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) {
                try {
                    transaction.rollback();
                } catch (Exception rollbackEx) {
                }
            }
            throw new RuntimeException("Error al registrar el medico", e);
        }

    }

    @Override
    public List<Medico> findAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Medico", Medico.class).list();
        }
    }

    public Medico buscarPorEspecialidad(String especialidad) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.createQuery(
                    "FROM Medico m WHERE LOWER(m.especialidad) = LOWER(:esp)",
                    Medico.class)
                    .setParameter("esp", especialidad.trim())
                    .setMaxResults(1)
                    .uniqueResult();

        } catch (Exception e) {
            throw new RuntimeException("Error al buscar médico por especialidad: " + especialidad, e);
        }
    }

    @Override
    public Medico findById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Medico.class, id);
        }
    }

    public Medico findByLicencia(String licencia) {
        String licenciaLimpia = (licencia != null) ? licencia.trim() : "";

        if (licenciaLimpia.isEmpty()) {
            throw new IllegalArgumentException("La licencia no puede estar vacía");
        }

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            String hql = "FROM Medico m WHERE LOWER(m.licencia) = LOWER(:licencia)";

            return session.createQuery(hql, Medico.class)
                    .setParameter("licencia", licenciaLimpia)
                    .uniqueResult();

        } catch (Exception e) {
            throw new RuntimeException("Error al buscar médico por licencia: " + licenciaLimpia, e);
        }
    }

}
