package com.company.consultorio.validacion;

import com.company.consultorio.dao.UsuarioDao;
import com.mycompany.consultorio.model.Usuario;
import jakarta.servlet.http.HttpServletRequest;
import java.util.ArrayList;
import org.mindrot.jbcrypt.BCrypt;

public class LoginUtil {

    public static Usuario autenticarUsuario(HttpServletRequest request, UsuarioDao dao) throws IllegalArgumentException, ValidacionException {
        String email = request.getParameter("gmail");
        String password = request.getParameter("password");
        ArrayList<String> listaErrores = new ArrayList<>();

        if (email == null || email.trim().isEmpty()) {
            listaErrores.add("El email es obligatorio.");
        }
        if (password == null || password.trim().isEmpty()) {
            listaErrores.add("La contraseña es obligatoria.");
        }

        if (!listaErrores.isEmpty()) {
            throw new ValidacionException(listaErrores);
        }

        Usuario usuario = dao.findByEmail(email);
        if (usuario != null && BCrypt.checkpw(password, usuario.getPassword())) {
            return usuario;
        } else {
            listaErrores.add("Credenciales incorrectas. Por favor, revisa tu email y contraseña.");
            throw new ValidacionException(listaErrores);
        }
    }
}
