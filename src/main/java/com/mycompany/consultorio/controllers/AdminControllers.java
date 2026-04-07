
package com.mycompany.consultorio.controllers;

import com.company.consultorio.dao.MedicoDao;
import com.company.consultorio.dao.TurnoDao;
import com.company.consultorio.dao.UsuarioDao;
import com.mycompany.consultorio.model.Medico;
import com.mycompany.consultorio.model.Turno;
import com.mycompany.consultorio.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard-admin")
public class AdminControllers  extends HttpServlet{
    private UsuarioDao usuarioDao;
    private MedicoDao medicoDao;
    private TurnoDao turnoDao;

    @Override
    public void init() {
        this.usuarioDao = new UsuarioDao();
        this.medicoDao = new MedicoDao();
        this.turnoDao = new TurnoDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Usuario user = (Usuario) session.getAttribute("user");

        if (user == null || !"ADMIN".equals(user.getRol())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "No tenés permiso para entrar acá.");
            return;
        }

        List<Usuario> todosLosPacientes = usuarioDao.findAll();
        List<Medico> todosLosMedicos = medicoDao.findAll();
        List<Turno> todosLosTurnos = turnoDao.listarTodosLosTurnos();
        request.setAttribute("pacientes", todosLosPacientes);
        request.setAttribute("medicos", todosLosMedicos);
        request.setAttribute("turnos", todosLosTurnos);
        request.getRequestDispatcher("/WEB-INF/dashboard-admin.jsp").forward(request, response);
    }
}

