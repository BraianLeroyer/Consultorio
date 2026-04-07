package com.mycompany.consultorio.controllers;

import com.company.consultorio.dao.UsuarioDao;
import com.company.consultorio.validacion.RegistroUtil;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.mycompany.consultorio.model.Usuario;
import com.company.consultorio.validacion.ValidacionException;
import java.util.List;

@WebServlet(name = "UsuarioControllers", urlPatterns = {"/usuario"})

public class UsuarioControllers extends HttpServlet {

    private UsuarioDao usuarioDao;

    @Override
    public void init() throws ServletException {
        super.init();

        this.usuarioDao = new UsuarioDao();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {

            Usuario nuevo = RegistroUtil.procesarRegistro(request);
            usuarioDao.save(nuevo);
            response.sendRedirect("login.jsp?registro=ok");

        } catch (ValidacionException e) {

            List<String> errores = e.getErrores();

            request.setAttribute("listaErrores", errores);

            request.getRequestDispatcher("/registro.jsp").forward(request, response);
        }
    }
}
