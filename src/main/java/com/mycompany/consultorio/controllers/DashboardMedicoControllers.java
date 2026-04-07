package com.mycompany.consultorio.controllers;

import com.company.consultorio.dao.FichadaDao;
import com.company.consultorio.dao.TurnoDao;
import com.mycompany.consultorio.model.Fichada;
import com.mycompany.consultorio.model.Medico;
import com.mycompany.consultorio.model.Turno;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard-medico")
public class DashboardMedicoControllers extends HttpServlet {

    private TurnoDao turnoDao = new TurnoDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Medico medicoLogueado = (Medico) session.getAttribute("medico");

        if (medicoLogueado == null) {
            response.sendRedirect("login-medico.jsp");
            return;
        }
        FichadaDao fichadaDao = new FichadaDao(); // O el que uses
        Fichada miFichada = fichadaDao.buscarPorMedico(medicoLogueado.getId());

        request.setAttribute("fichada", miFichada);
        
        
        List<Turno> susTurnos = turnoDao.listarTurnosPorMedico(medicoLogueado.getId());
        request.setAttribute("listaTurnos", susTurnos);

        request.getRequestDispatcher("/WEB-INF/dashboard-medico.jsp").forward(request, response);
    }
}
