package com.company.consultorio.validacion;

import com.mycompany.consultorio.model.Medico;
import jakarta.servlet.http.HttpServletRequest;
import java.util.ArrayList;
import org.mindrot.jbcrypt.BCrypt;

public class RegistroMedicoUtil {

    public static Medico procesarRegistro(HttpServletRequest request) throws ValidacionException {
        ArrayList<String> listaErrores = new ArrayList<>();
        
        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String dni = request.getParameter("dni");
        String especialidad = request.getParameter("especialidad");
        String licencia = request.getParameter("licencia");
        String pass = request.getParameter("password");
        String passConfirm = request.getParameter("confirmPassword");

        String regexTexto = "^[A-Za-zñÑáéíóúÁÉÍÓÚüÜ\\s]+$";
        String regexPass = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d).{8,}$";
        String dniLimpio = (dni != null) ? dni.replaceAll("[^0-9]", "") : "";

       
        if (!nombre.matches(regexTexto)) {
            listaErrores.add("El nombre es incorrecto");
        }
        if (!apellido.matches(regexTexto)) {
            listaErrores.add("El apellido es incorrecto");
        }
        if (dniLimpio.length() != 8) {
            listaErrores.add("El DNI debe tener 8 números");
        }
       

        if (!pass.matches(regexPass)) {
            listaErrores.add("La contraseña debe tener 8 caracteres, mayúscula, minúscula y número");
        }

        if (!pass.equals(passConfirm)) {
            listaErrores.add("Las contraseñas no coinciden");
        }

        if (!listaErrores.isEmpty()) {
            throw new ValidacionException(listaErrores);
        }

        String hash = BCrypt.hashpw(pass, BCrypt.gensalt());
        return new Medico(nombre.trim(), apellido.trim(), dniLimpio, especialidad, licencia , hash);
    }

}


