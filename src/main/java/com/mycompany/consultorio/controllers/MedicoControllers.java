package com.mycompany.consultorio.controllers;

import com.company.consultorio.dao.MedicoDao;
import com.company.consultorio.validacion.RegistroMedicoUtil;
import com.company.consultorio.validacion.ValidacionException;
import com.mycompany.consultorio.model.Medico;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "MedicoControllers", urlPatterns = {"/medico"})

public class MedicoControllers extends HttpServlet {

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
            Medico nuevo = RegistroMedicoUtil.procesarRegistro(request);
            medicoDao.save(nuevo);
            response.sendRedirect("login-medico.jsp?registro=ok");

        } catch (ValidacionException e) {

            List<String> errores = e.getErrores();

            request.setAttribute("listaErrores", errores.toString());

            request.getRequestDispatcher("/registro.jsp").forward(request, response);
        }
    }
}
