package com.company.consultorio.validacion;

import com.company.consultorio.dao.MedicoDao;
import com.mycompany.consultorio.model.Medico;
import com.mycompany.consultorio.model.Turno;
import com.mycompany.consultorio.model.Usuario;
import jakarta.servlet.http.HttpServletRequest;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class TurnoUtil {

    public static Turno validarTodoElTurno(HttpServletRequest request, MedicoDao medicoDao) throws ValidacionException {
        List<String> errores = new ArrayList<>();

        Usuario paciente = (Usuario) request.getSession().getAttribute("user");
        String idMedStr = request.getParameter("especialista");
        String fechaStr = request.getParameter("fecha");
        String motivos = request.getParameter("motivos");

        String seguro = request.getParameter("seguro");

        if (estaVacio(idMedStr, fechaStr, motivos)) {
            errores.add("Todos los campos con (*) son obligatorios.");
            throw new ValidacionException(errores);
        }

        Medico medicoObj = null;
        try {
            medicoObj = medicoDao.buscarPorEspecialidad(idMedStr);
            if (medicoObj == null) {
                errores.add("El médico seleccionado no existe.");
            }
        } catch (NumberFormatException e) {
            errores.add("ID de médico inválido.");
        }

        if (motivos != null && (motivos.trim().length() < 6 || motivos.trim().length() > 50)) {
            errores.add("El motivo debe tener entre 6 y 50 caracteres.");
        }

        LocalDate fechaValida = null;
        try {
            fechaValida = LocalDate.parse(fechaStr);
            LocalDate hoy = LocalDate.now();

            if (fechaValida.isBefore(hoy)) {
                errores.add("No se pueden pedir turnos para fechas pasadas.");
            } else if (fechaValida.equals(hoy)) {
                errores.add("Debes pedir el turno con 24hs de antelación.");
            } else if (medicoObj != null) {
                validarDiaSegunEspecialidad(fechaValida, medicoObj.getEspecialidad(), errores);
            }
        } catch (Exception e) {
            errores.add("Formato de fecha inválido.");
        }

        if (!errores.isEmpty()) {
            throw new ValidacionException(errores);
        }

        return new Turno(
                seguro,
                paciente,
                medicoObj,
                fechaValida,
                motivos
        );
    }

    private static void validarDiaSegunEspecialidad(LocalDate fecha, String esp, List<String> errores) {
        DayOfWeek dia = fecha.getDayOfWeek();
        String espLower = (esp != null) ? esp.toLowerCase() : "";

        switch (espLower) {
            case "pediatra":
                if (dia == DayOfWeek.FRIDAY || dia == DayOfWeek.SATURDAY || dia == DayOfWeek.SUNDAY) {
                    errores.add("Pediatría atiende de Lunes a Jueves.");
                }
                break;
            case "clinico":
                if (dia != DayOfWeek.TUESDAY && dia != DayOfWeek.WEDNESDAY && dia != DayOfWeek.THURSDAY) {
                    errores.add("Médico Clínico atiende de Martes a Jueves.");
                }
                break;

        }
    }

    private static boolean estaVacio(String... campos) {
        for (String s : campos) {
            if (s == null || s.trim().isEmpty()) {
                return true;
            }
        }
        return false;

    }
}
