<%@page language="java" contentType="text/html" pageEncoding="UTF-8" %>

    <%@taglib prefix="c" uri="jakarta.tags.core" %>

        <%@include file="WEB-INF/includes/common-head.jsp" %>
            <%@include file="WEB-INF/includes/header-register.jsp" %>

                <%-- JSTL checks if the "listaErrores" attribute exists and is not empty --%>
                    <c:if test="${not empty listaErrores}">
                        <c:forEach var="error" items="${listaErrores}">
                            <li>${error}</li>
                        </c:forEach>
                    </c:if>

                    <div class="card shadow-lg mt-4" style="max-width: 40rem; width: 60%; margin: auto;">
                        <div class="card-body">
                            <div class="text-center mb-4">
                                <img src="assets/img/logo.png" alt="" class="img-fluid mb-2" style="max-height: 90px;">
                                <h5 class="card-title mt-2 mb-2">Iniciar sesión Con su Licencia medica</h5>
                                <p class="text-muted" style="font-size: 1rem;">
                                    Por favor, ingrese sus credenciales de su licencia medica para iniciar sesión.
                                </p>
                            </div>
                            <div class="row justify-content-center">
                                <div class="col-md-10">
                                    <form action="login-medico" method="post">
                                        <% if (request.getAttribute("mensajeError") !=null) {%>
                                            <div class="alert alert-danger">
                                                <span>
                                                    <%= request.getAttribute("mensajeError")%>
                                                </span>
                                            </div>
                                            <% }%>

                                                <div class="mb-3">
                                                    <label for="licencia" class="form-label">Licencia médica</label>
                                                    <input type="text" class="form-control custom-input" id="licencia"
                                                        name="licencia" placeholder="Ingrese su licencia médica"
                                                        required>
                                                </div>


                                                <div class="mb-3">
                                                    <label for="password" class="form-label">Contraseña</label>
                                                    <input type="password" class="form-control custom-input"
                                                        id="password" name="password"
                                                        placeholder="Ingrese su contraseña" required>
                                                </div>

                                                <button type="submit" class="btn btn-reg btn-lg w-100 mt-3">Iniciar
                                                    sesion</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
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
                            border-bottom: 2px solid #007bff;
                            outline: none;
                            background: transparent;
                        }
                    </style>