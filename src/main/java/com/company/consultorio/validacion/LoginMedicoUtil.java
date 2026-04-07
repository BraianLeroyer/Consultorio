package com.company.consultorio.validacion;

import com.company.consultorio.dao.MedicoDao;
import com.mycompany.consultorio.model.Medico;
import jakarta.servlet.http.HttpServletRequest;
import java.util.ArrayList;
import org.mindrot.jbcrypt.BCrypt;

public class LoginMedicoUtil {

    public static Medico autenticarMedico(HttpServletRequest request, MedicoDao dao) throws IllegalArgumentException, ValidacionException {
        String licencia = request.getParameter("licencia");
        String password = request.getParameter("password");
        ArrayList<String> listaErrores = new ArrayList<>();
        String regexPassword = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d).{8,}$";

        if (password == null || password.trim().isEmpty()) {
            listaErrores.add("La contraseña es obligatoria.");
        }
        if (licencia == null || licencia.trim().isEmpty()) {
            listaErrores.add("La contraseña es obligatoria.");
        }
        if (password != null && !password.trim().isEmpty() && !password.matches(regexPassword)) {
            listaErrores.add("La contraseña no cumple con los requisitos.");
        }

        Medico medico = dao.findByLicencia(licencia);
        if (medico != null && BCrypt.checkpw(password, medico.getPassword())) {
            return medico;
        }else {
            listaErrores.add("Credenciales incorrectas. Por favor, revisa tu licencia y contraseña.");
            throw new ValidacionException(listaErrores);
        }
    }
}
