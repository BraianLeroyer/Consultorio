
package com.company.consultorio.validacion;

import java.util.List;

public class ValidacionException extends Exception{ 
    private List<String> errores;
     
     public ValidacionException(List<String> errores) {
        this.errores = errores;
    }
     public List<String> getErrores() {
        return errores;
    }
}
