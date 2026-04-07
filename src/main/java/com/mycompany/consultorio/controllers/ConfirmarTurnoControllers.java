package com.mycompany.consultorio.controllers;

import com.company.consultorio.dao.TurnoDao;
import com.mycompany.consultorio.model.Turno;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/confirmar-turno")
public class ConfirmarTurnoControllers extends HttpServlet {

    private TurnoDao turnoDao = new TurnoDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");

        try {
            int idTurno = Integer.parseInt(request.getParameter("id"));

            Turno turno = turnoDao.buscarPorId(idTurno); 

            if (turno != null) {
                turno.setEstado("CONFIRMADO");

                turnoDao.actualizar(turno);

                response.getWriter().write("{\"status\":\"success\", \"message\":\"Turno confirmado exitosamente.\"}");
            } else {
                response.getWriter().write("{\"status\":\"error\", \"message\":\"Turno no encontrado.\"}");
            }
        } catch (Exception e) {
            response.getWriter().write("{\"status\":\"error\", \"message\":\"Error interno.\"}");
        }

    }
}
