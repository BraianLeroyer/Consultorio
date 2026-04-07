package com.mycompany.consultorio.controllers;

import com.company.consultorio.dao.MedicoDao;
import com.company.consultorio.validacion.LoginMedicoUtil;
import com.company.consultorio.validacion.ValidacionException;
import com.mycompany.consultorio.model.Medico;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/login-medico")

public class LoginMedicoControllers extends HttpServlet {

    private MedicoDao medicoDao;

    @Override
    public void init() throws ServletException {
        super.init();
        this.medicoDao = new MedicoDao();

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Medico nuevoMedico = LoginMedicoUtil.autenticarMedico(request, medicoDao);

            HttpSession session = request.getSession();
            session.setAttribute("medico", nuevoMedico);

            response.sendRedirect("dashboard-medico");
        } catch (ValidacionException e) {

            List<String> errores = e.getErrores();

            request.setAttribute("listaErrores", errores);
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

}
