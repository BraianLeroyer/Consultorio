<%@page language="java" contentType="text/html" pageEncoding="UTF-8" %>

    <%@taglib prefix="c" uri="jakarta.tags.core" %>


        <jsp:include page="/WEB-INF/includes/common-head.jsp" />
        <jsp:include page="/WEB-INF/includes/header-register.jsp" />

        <c:if test="${not empty listaErrores}">
            <c:forEach var="error" items="${listaErrores}">
                <li class="font-bold mb-2">${error}</li>
            </c:forEach>
        </c:if>

        <div class="card shadow-lg mt-4" style="max-width: 40rem; width: 60%; margin: auto;">
            <div class="card-body">
                <div class="text-center mb-4">
                    <img src="assets/img/logo.png" alt="" class="img-fluid mb-2" style="max-height: 90px;">
                    <h5 class="card-title mt-2 mb-2">Registro Profesional Medico</h5>
                    <p class="text-muted" style="font-size: 1rem;">
                        Complete el formulario para registrarse.<br>
                        Luego, deberá iniciar sesión para acceder al sistema.
                    </p>
                </div>
                <div class="row justify-content-center">
                    <div class="col-md-10">
                        <form action="medico" method="post">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label for="nombre" class="form-label">Nombre</label>
                                        <input type="text" class="form-control custom-input" id="nombre" name="nombre"
                                            placeholder="Ingrese su nombre" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="apellido" class="form-label">Apellido</label>
                                        <input type="text" class="form-control custom-input" id="apellido"
                                            name="apellido" placeholder="Ingrese su apellido" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="dni" class="form-label">DNI</label>
                                        <input type="text" class="form-control custom-input" id="dni" name="dni"
                                            placeholder="Ingrese su DNI" required>
                                    </div>


                                    <div class="mb-3">
                                        <label for="especialidad" class="form-label">Especialidad</label>
                                        <input type="text" class="form-control custom-input" id="especialidad"
                                            name="especialidad" placeholder="Ingrese su especialidad" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label for="licencia" class="form-label">Licencia Profesional </label>
                                        <input type="text" class="form-control custom-input" id="licencia"
                                            name="licencia" placeholder="Ingrese su licencia profesional" required>
                                    </div>

                                    <div class="mb-3">
                                        <label for="password" class="form-label">Contraseña</label>
                                        <input type="password" class="form-control custom-input" id="password"
                                            name="password" placeholder="Ingrese su contraseña" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="confirmPassword" class="form-label">Confirmar contraseña</label>
                                        <input type="password" class="form-control custom-input" id="confirmPassword"
                                            name="confirmPassword" placeholder="Confirme su contraseña" required>
                                    </div>
                                </div>
                            </div>
                            <button type="submit" class="btn btn-reg btn-lg w-100 mt-3">
                                Registrarse
                            </button>
                            <div class="form-check m-2 ">
                                <input type="checkbox" class="form-check-input" id="terminos" name="terminos" required>
                                <label class="form-check-label" for="terminos">
                                    Acepto los <a href="#">términos y condiciones</a>
                                </label>

                            </div>
                            <span class="text-center d-block">¿Ya tienes cuenta? <a href="login-medico.jsp">Iniciar
                                    sesión</a></span>
                            <div class="border-top border-2 my-3"
                                style="width: 80%; margin-left: auto; margin-right: auto;"></div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <jsp:include page="/WEB-INF/includes/common-scripts.jsp" />
        <jsp:include page="/WEB-INF/includes/footer-register.jsp" />
        <style>
            .custom-input {
                border: none;
                border-bottom: 2px solid #ccc;
                border-radius: 0;
                box-shadow: none;
                transition: border-color 0.3s;
                background: transparent;
            }

            .custom-input:focus,
            .custom-input:hover {
                border-bottom: 2px solid #007bffb6;
                outline: none;
                background: transparent;
            }
        </style>

        <script>
            function seleccionarRol(rol) {
                document.getElementById('inputTipoUsuario').value = rol;
                document.getElementById('formRegistro').submit();
            }
        </script>