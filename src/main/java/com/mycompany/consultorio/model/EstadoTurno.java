package com.mycompany.consultorio.model;


    public enum EstadoTurno {
        PENDIENTE, // El paciente lo pidió, el médico aún no lo vio.
        CONFIRMADO, // El médico aceptó la cita.
        RECHAZADO,   // El médico no puede atender ese día.
    
}
