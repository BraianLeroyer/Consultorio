package com.mycompany.consultorio.util;

import org.hibernate.SessionFactory;
import org.hibernate.boot.Metadata;
import org.hibernate.boot.MetadataSources;
import org.hibernate.boot.registry.StandardServiceRegistry;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;

public class HibernateUtil {

    private static final SessionFactory sessionFactory = buildSessionFactory();

    private static SessionFactory buildSessionFactory() {
        try {
            // Carga la configuración de Hibernate desde hibernate.cfg.xml (o similar)
            final StandardServiceRegistry registry = new StandardServiceRegistryBuilder()
                    .configure() // Configura desde hibernate.cfg.xml
                    .build();
            Metadata metadata = new MetadataSources(registry)
                    .buildMetadata();
            return metadata.buildSessionFactory();
        } catch (Throwable ex) {
            System.err.println("Error al crear la sessionFacory ENTRE ACA " + ex);
            throw new ExceptionInInitializerError(ex);
        }
    }

    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }

    public static void shutdown() {
        if (sessionFactory != null) {
            sessionFactory.close();
        }
    }
    
    // Método de prueba para verificar la conexión y el esquema
    public static void testConnection() {
        try (SessionFactory sessionFactory = buildSessionFactory()) {
            System.out.println("Conexión a la base de datos exitosa y esquema validado.");
        } catch (Exception e) {
            System.err.println("Error al conectar o validar el esquema: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // Método main para ejecutar la prueba
    public static void main(String[] args) {
        testConnection();
    }
}
