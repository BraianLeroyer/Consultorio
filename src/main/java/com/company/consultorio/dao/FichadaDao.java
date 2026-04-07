package com.company.consultorio.dao;

import com.mycompany.consultorio.model.Fichada;
import com.mycompany.consultorio.util.HibernateUtil;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

public class FichadaDao implements Dao<Fichada> {

    private final SessionFactory sessionFactory;

    public FichadaDao() {
        this.sessionFactory = HibernateUtil.getSessionFactory();

    }

    public FichadaDao(SessionFactory sessionFactory) {
        this.sessionFactory = sessionFactory;
    }

    @Override
    public void save(Fichada fichada) {
        if (fichada == null) {
            throw new IllegalArgumentException("La fichada no puede ser null");
        }

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(fichada);
            transaction.commit();

        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) {
                transaction.rollback();
            }
            throw new RuntimeException("Error al guardar la fichada", e);
        }
    }

    public Fichada buscarPorMedico(int idMedico) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Fichada f WHERE f.medico.id = :id", Fichada.class)
                    .setParameter("id", idMedico)
                    .uniqueResult();
        }
    }

    @Override
    public Fichada findById(int id) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    @Override
    public List<Fichada> findAll() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}
