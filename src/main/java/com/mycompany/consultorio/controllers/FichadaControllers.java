package com.mycompany.consultorio.controllers;

import com.company.consultorio.dao.FichadaDao;
import com.mycompany.consultorio.model.Fichada;
import com.mycompany.consultorio.model.Medico;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalTime;

@WebServlet("/guardar-fichada")
public class FichadaControllers extends HttpServlet {

    private FichadaDao fichadaDao;

    @Override
    public void init() {
        this.fichadaDao = new FichadaDao();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        Medico medico = (Medico) session.getAttribute("medico");

        if (medico == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.getWriter().write("{\"status\":\"error\", \"message\":\"Sesión no válida\"}");
            return;
        }

        try {
            
            Fichada fichada = fichadaDao.buscarPorMedico(medico.getId());
            if (fichada == null) {
                fichada = new Fichada();
                fichada.setMedico(medico);
            }

            fichada.setLunesDesde(parseTime(request.getParameter("lunes_desde")));
            fichada.setLunesHasta(parseTime(request.getParameter("lunes_hasta")));

            fichada.setMartesDesde(parseTime(request.getParameter("martes_desde")));
            fichada.setMartesHasta(parseTime(request.getParameter("martes_hasta")));

            fichada.setMiercolesDesde(parseTime(request.getParameter("miercoles_desde")));
            fichada.setMiercolesHasta(parseTime(request.getParameter("miercoles_hasta")));

            fichada.setJuevesDesde(parseTime(request.getParameter("jueves_desde")));
            fichada.setJuevesHasta(parseTime(request.getParameter("jueves_hasta")));

            fichada.setViernesDesde(parseTime(request.getParameter("viernes_desde")));
            fichada.setViernesHasta(parseTime(request.getParameter("viernes_hasta")));

            fichada.setSabadoDesde(parseTime(request.getParameter("sabado_desde")));
            fichada.setSabadoHasta(parseTime(request.getParameter("sabado_hasta")));

            fichadaDao.save(fichada);

            response.getWriter().write("{\"status\":\"success\", \"message\":\"Fichada guardada correctamente\"}");

        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"status\":\"error\", \"message\":\"Error al procesar los horarios\"}");
        }
    }
    
    private LocalTime parseTime(String timeStr) {
        if (timeStr == null || timeStr.trim().isEmpty()) {
            return null; 
        }
        return LocalTime.parse(timeStr);
    }
}
