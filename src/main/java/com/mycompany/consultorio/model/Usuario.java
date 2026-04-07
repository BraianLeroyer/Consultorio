package com.mycompany.consultorio.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "usuarios")
public class Usuario {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", updatable = false, nullable = false)
    private int id;

    @Column(name = "nombre", nullable = false)
    String nombre;

    @Column(name = "apellido", nullable = false)
    String apellido;

    @Column(name = "dni", unique = true)
    String dni;

    @Column(name = "gmail", nullable = false)
    String gmail;

    @Column(name = "password", nullable = false)
    String password;

    @Column(name = "rol")
    String rol = "PACIENTE";

    public Usuario() {
    }

    public Usuario(String nombre, String apellido, String dni, String gmail, String password) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.dni = dni;
        this.gmail = gmail;
        this.password = password;

    }



    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getApellido() {
        return apellido;
    }

    public void setApellido(String apellido) {
        this.apellido = apellido;
    }

    public String getGmail() {
        return gmail;
    }

    public void setGmail(String gmail) {
        this.gmail = gmail;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getDni() {
        return dni;
    }

    public void setDni(String dni) {
        this.dni = dni;
    }

    public String getRol() {
        return rol;
    }

    public void setRol(String rol) {
        this.rol = rol;
    }

}
