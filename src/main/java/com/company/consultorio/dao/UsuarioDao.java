package com.company.consultorio.dao;

import com.mycompany.consultorio.model.Usuario;
import com.mycompany.consultorio.util.HibernateUtil;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

public class UsuarioDao implements Dao<Usuario> {

    private final SessionFactory sessionFactory;

    public UsuarioDao() {
        this.sessionFactory = HibernateUtil.getSessionFactory();

    }


    public UsuarioDao(SessionFactory sessionFactory) {
        this.sessionFactory = sessionFactory;
    }

    @Override
    public void save(Usuario usuario) {
        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();
            session.persist(usuario);           
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) {
                try {
                    transaction.rollback();
                } catch (Exception rollbackEx) {
                }
            }
            throw new RuntimeException("Error al registrar el usuario", e);
        }
    }

    @Override
    public Usuario findById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Usuario.class, id);

        } catch (Exception e) {
            throw new RuntimeException("Error al buscar usuario por ID: " + id, e);
        }
    }

    public Usuario findByEmail(String email) {
        try (Session session = sessionFactory.openSession()) {
            return session.createQuery("FROM Usuario u WHERE u.gmail = :email", Usuario.class)
                    .setParameter("email", email)
                    .uniqueResult();
        } catch (Exception e) {
            throw new RuntimeException("Error al buscar por email: " + email, e);
        }
    }

    @Override
    public List<Usuario> findAll() {
        try (Session session = sessionFactory.openSession()) {
            return session.createQuery("FROM Usuario", Usuario.class).list();
        } catch (Exception e) {
            throw new RuntimeException("Error al listar usuarios", e);
        }
    }

    public Usuario findByDni(String dni) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Usuario WHERE dni = :dni", Usuario.class)
                    .setParameter("dni", dni)
                    .uniqueResult();
        } catch (Exception e) {
            throw new RuntimeException("Error al buscar usuario por DNI: " + dni, e);
        }
    }

}
