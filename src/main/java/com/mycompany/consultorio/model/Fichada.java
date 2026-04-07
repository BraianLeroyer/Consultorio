
package com.mycompany.consultorio.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import java.time.LocalTime;

@Entity
@Table(name = "fichadas")
public class Fichada {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @OneToOne
    @JoinColumn(name = "medico_id", unique = true)
    private Medico medico;

    @Column(name = "lunes_desde")
    private LocalTime lunesDesde;
    
    @Column(name = "lunes_hasta")
    private LocalTime lunesHasta;
    
    @Column(name = "martes_desde")
    private LocalTime martesDesde;
    
    @Column(name = "martes_hasta")
    private LocalTime martesHasta;

    @Column(name = "miercoles_desde")
    private LocalTime miercolesDesde;
    
    @Column(name = "miercoles_hasta")
    private LocalTime miercolesHasta;

    @Column(name = "jueves_desde")
    private LocalTime juevesDesde;
    
    @Column(name = "jueves_hasta")
    private LocalTime juevesHasta;

    @Column(name = "viernes_desde")
    private LocalTime viernesDesde;
    
    @Column(name = "viernes_hasta")
    private LocalTime viernesHasta;

    @Column(name = "sabado_desde")
    private LocalTime sabadoDesde;
    
    @Column(name = "sabado_hasta")
    private LocalTime sabadoHasta;
    public Fichada(){
        
    }
    public Fichada(int id, Medico medico, LocalTime lunesDesde, LocalTime lunesHasta, LocalTime martesDesde, LocalTime martesHasta, LocalTime miercolesDesde, LocalTime miercolesHasta, LocalTime juevesDesde, LocalTime juevesHasta, LocalTime viernesDesde, LocalTime viernesHasta, LocalTime sabadoDesde, LocalTime sabadoHasta) {
        this.id = id;
        this.medico = medico;
        this.lunesDesde = lunesDesde;
        this.lunesHasta = lunesHasta;
        this.martesDesde = martesDesde;
        this.martesHasta = martesHasta;
        this.miercolesDesde = miercolesDesde;
        this.miercolesHasta = miercolesHasta;
        this.juevesDesde = juevesDesde;
        this.juevesHasta = juevesHasta;
        this.viernesDesde = viernesDesde;
        this.viernesHasta = viernesHasta;
        this.sabadoDesde = sabadoDesde;
        this.sabadoHasta = sabadoHasta;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Medico getMedico() {
        return medico;
    }

    public void setMedico(Medico medico) {
        this.medico = medico;
    }

    public LocalTime getLunesDesde() {
        return lunesDesde;
    }

    public void setLunesDesde(LocalTime lunesDesde) {
        this.lunesDesde = lunesDesde;
    }

    public LocalTime getLunesHasta() {
        return lunesHasta;
    }

    public void setLunesHasta(LocalTime lunesHasta) {
        this.lunesHasta = lunesHasta;
    }

    public LocalTime getMartesDesde() {
        return martesDesde;
    }

    public void setMartesDesde(LocalTime martesDesde) {
        this.martesDesde = martesDesde;
    }

    public LocalTime getMartesHasta() {
        return martesHasta;
    }

    public void setMartesHasta(LocalTime martesHasta) {
        this.martesHasta = martesHasta;
    }

    public LocalTime getMiercolesDesde() {
        return miercolesDesde;
    }

    public void setMiercolesDesde(LocalTime miercolesDesde) {
        this.miercolesDesde = miercolesDesde;
    }

    public LocalTime getMiercolesHasta() {
        return miercolesHasta;
    }

    public void setMiercolesHasta(LocalTime miercolesHasta) {
        this.miercolesHasta = miercolesHasta;
    }

    public LocalTime getJuevesDesde() {
        return juevesDesde;
    }

    public void setJuevesDesde(LocalTime juevesDesde) {
        this.juevesDesde = juevesDesde;
    }

    public LocalTime getJuevesHasta() {
        return juevesHasta;
    }

    public void setJuevesHasta(LocalTime juevesHasta) {
        this.juevesHasta = juevesHasta;
    }

    public LocalTime getViernesDesde() {
        return viernesDesde;
    }

    public void setViernesDesde(LocalTime viernesDesde) {
        this.viernesDesde = viernesDesde;
    }

    public LocalTime getViernesHasta() {
        return viernesHasta;
    }

    public void setViernesHasta(LocalTime viernesHasta) {
        this.viernesHasta = viernesHasta;
    }

    public LocalTime getSabadoDesde() {
        return sabadoDesde;
    }

    public void setSabadoDesde(LocalTime sabadoDesde) {
        this.sabadoDesde = sabadoDesde;
    }

    public LocalTime getSabadoHasta() {
        return sabadoHasta;
    }

    public void setSabadoHasta(LocalTime sabadoHasta) {
        this.sabadoHasta = sabadoHasta;
    }
    
    
}
