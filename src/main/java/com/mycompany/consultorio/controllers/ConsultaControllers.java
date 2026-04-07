package com.mycompany.consultorio.controllers;

import com.company.consultorio.dao.MedicoDao;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import com.company.consultorio.dao.TurnoDao;
import com.company.consultorio.validacion.TurnoUtil;
import com.company.consultorio.validacion.ValidacionException;
import com.mycompany.consultorio.model.Turno;
import com.mycompany.consultorio.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/consultorio")
public class ConsultaControllers extends HttpServlet {

    private TurnoDao turnoDao;
    private MedicoDao medicoDao;

    @Override
    public void init() throws ServletException {
        this.turnoDao = new TurnoDao();
        this.medicoDao = new MedicoDao();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Configuración inicial de JSON (se pone una sola vez al principio)
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        Usuario paciente = (Usuario) session.getAttribute("user");

        if (paciente == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED); // 401
            String jsonError = """
            {
                "status": "error",
                "message": "Sesión expirada. Por favor, reingrese."
            }
            """;
            response.getWriter().write(jsonError);
            response.getWriter().flush();
            return;
        }

        try {
            Turno nuevoTurno = TurnoUtil.validarTodoElTurno(request, medicoDao);
            turnoDao.registrarTurno(nuevoTurno);

            String json = """
            {
                "status": "success",
                "message": "Turno solicitado con éxito. Aguarde confirmación."
            }
            """;

            response.setStatus(HttpServletResponse.SC_OK); // 200
            response.getWriter().write(json);
            response.getWriter().flush();

        } catch (ValidacionException e) {
            String mensaje = String.join(" - ", e.getErrores());

            String json = String.format("""
            {
                "status": "error",
                "message": "%s"
            }
            """, escapeJson(mensaje));

            response.setStatus(HttpServletResponse.SC_BAD_REQUEST); // 400
            response.getWriter().write(json);
            response.getWriter().flush();

        } catch (Exception e) {
            e.printStackTrace(); // Para que veas el error en el log del servidor

            String json = """
            {
                "status": "error",
                "message": "Error interno del servidor. Intente más tarde."
            }
            """;

            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR); // 500
            response.getWriter().write(json);
            response.getWriter().flush();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Usuario user = (Usuario) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            List<Turno> misTurnos = turnoDao.listarPorPaciente(user.getId());
            System.out.println("DAO: Se encontraron " + (misTurnos != null ? misTurnos.size() : 0) + " turnos.");
            request.setAttribute("misTurnos", misTurnos);

            request.getRequestDispatcher("/WEB-INF/consultorio.jsp").forward(request, response);

        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    private String escapeJson(String str) {
        if (str == null) {
            return "";
        }
        return str.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r");
    }
}
