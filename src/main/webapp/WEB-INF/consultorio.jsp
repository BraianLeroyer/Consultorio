<%@page language="java" contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="jakarta.tags.core" %>
        <jsp:include page="includes/common-head.jsp"></jsp:include>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">


        <div class="w-100 text-center py-2 m-3" style="color: #6c757d; font-size: 1.1rem;">
            Bienvenido! ${user.nombre} ${user.apellido} Gestiona tus turnos<br>
            <span class="badge bg-info rounded-pill px-3 py-2 shadow-sm">Perfil de Usuario</span>
        </div>

        <div class="container-fluid">
            <div class="row flex-nowrap">
                <!-- Sidebar -->
                <nav class="col-auto col-md-3 col-xl-2 px-sm-2 px-0 bg-white border-end min-vh-100">
                    <div
                        class="d-flex flex-column align-items-center align-items-sm-start px-3 pt-2 text-dark min-vh-100">
                        <a href="#"
                            class="d-flex align-items-center pb-3 mb-md-0 me-md-auto text-dark text-decoration-none">
                            <span class="fs-4 fw-bold text-primary-custom">Consultorio</span>
                        </a>
                        <ul class="nav flex-column mb-sm-auto mb-0 align-items-center align-items-sm-start w-100 mt-4 gap-2"
                            id="menu">
                            <li class="w-100">
                                <a href="#consulta"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center"
                                    title="Consulta">
                                    <i class="bi bi-calendar-plus fs-5 me-3"></i> <span
                                        class="d-none d-sm-inline">Consulta</span>
                                </a>
                            </li>
                            <li class="w-100">
                                <a href="#lista"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center"
                                    title="Mi Lista">
                                    <i class="bi bi-list-ul fs-5 me-3"></i> <span class="d-none d-sm-inline">Mi
                                        Lista</span>
                                </a>
                            </li>
                            <li class="w-100">
                                <a href="#atencion"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center"
                                    title="Atención">
                                    <i class="bi bi-exclamation-triangle fs-5 me-3"></i> <span
                                        class="d-none d-sm-inline">Atención</span>
                                </a>
                            </li>

                            <li class="w-100">
                                <a href="#perfil"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center"
                                    title="Mi Perfil">
                                    <i class="bi bi-person-circle fs-5 me-3"></i> <span class="d-none d-sm-inline">Mi
                                        Perfil</span>
                                </a>
                            </li>
                            <li class="w-100">
                                <a href="#configuracion"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center"
                                    title="Configuración">
                                    <i class="bi bi-gear fs-5 me-3"></i> <span
                                        class="d-none d-sm-inline">Configuración</span>
                                </a>
                            </li>
                        </ul>
                        <div class="dropdown mt-auto pb-3">
                            <a href="#" class="d-flex align-items-center text-dark text-decoration-none dropdown-toggle"
                                id="dropdownUser1" data-bs-toggle="dropdown" aria-expanded="false">
                                <img src="https://ui-avatars.com/api/?name=${user.nombre}, ${user.apellido}&background=3fbbc0&color=fff"
                                    alt="user" width="32" height="32" class="rounded-circle me-2">
                                <span class="d-none d-sm-inline mx-1">${user.nombre} ${user.apellido}</span>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end text-small shadow"
                                aria-labelledby="dropdownUser1">
                                <li><a class="dropdown-item" href="#perfil" onclick="showSection(event, 'perfil')">Ver
                                        Perfil</a></li>
                                <li><a class="dropdown-item" href="#configuracion"
                                        onclick="showSection(event, 'configuracion')">Configuración</a></li>
                                <li>
                                    <hr class="dropdown-divider">
                                </li>
                                <li><a class="dropdown-item text-danger" href="#" onclick="logout()">Cerrar Sesión</a>
                                </li>
                            </ul>
                        </div>
                    </div>
                </nav>

                <!-- Main Content Area -->
                <main class="col px-4 py-3 min-vh-100 bg-light">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h1 class="h3 fw-bold text-primary-custom">Dashboard Paciente</h1>
                    </div>
                    <!-- Consulta Section -->
                    <section id="consulta" class="content-section">
                        <h2 class="h3 fw-bold text-primary-custom mb-4">Consulta</h2>
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary-custom text-white">
                                <i class="bi bi-calendar-plus me-2"></i> Pida un turno médico
                            </div>
                            <div class="card-body">
                                <form id="consultorio" method="POST" action="consultorio">
                                    <div class="row g-4 px-3">
                                        <div class="col-12">
                                            <label for="seguro" class="form-label fw-bold text-secondary">¿Tiene Obra
                                                social?</label>
                                            <select name="seguro" id="seguro" class="form-select">
                                                <option value="no">No</option>
                                                <option value="seros">Seros</option>
                                                <option value="pami">Pami</option>
                                            </select>
                                        </div>
                                        <div class="col-12">
                                            <label for="especialista" class="form-label fw-bold text-secondary">¿Con qué
                                                especialista se debe
                                                atender?</label>
                                            <select name="especialista" id="especialista" class="form-select">
                                                <option value="">Seleccione una opción</option>
                                                <option value="Odontologo">Odontología</option>
                                                <option value="Pediatra">Pediatra</option>
                                                <option value="Cardiologo">Cardiólogo</option>
                                                <option value="Medico Clinico">Médico Clínico</option>
                                                <option value="Dermatologia">Dermatología</option>
                                            </select>
                                            <div id="horario-pediatra" class="text-info mt-2" style="display: none;">
                                                <i class="bi bi-info-circle"></i> El pediatra atiende de Lun a Jue, de
                                                9am a 12pm.
                                            </div>
                                            <div id="horario-odontologo" class="text-info mt-2" style="display: none;">
                                                <i class="bi bi-info-circle"></i> El odontólogo atiende de Lun a Jue, de
                                                9am a 12pm.
                                            </div>
                                            <div id="horario-cardiologo" class="text-info mt-2" style="display: none;">
                                                <i class="bi bi-info-circle"></i> El cardiólogo atiende de Lun a Mié, de
                                                9am a 12pm.
                                            </div>
                                            <div id="horario-clinico" class="text-info mt-2" style="display: none;">
                                                <i class="bi bi-info-circle"></i> El médico clínico atiende de Lun a
                                                Mié, de
                                                9am a 12pm.
                                            </div>
                                            <div id="horario-dermatologia" class="text-info mt-2"
                                                style="display: none;">
                                                <i class="bi bi-info-circle"></i> Dermatología atiende de Mar a Vie, de
                                                9am a 12pm.
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <label for="fecha" class="form-label fw-bold text-secondary">Fecha</label>
                                            <input type="date" name="fecha" id="fecha" class="form-control">
                                        </div>
                                        <div class="col-12">
                                            <label for="motivos" class="form-label fw-bold text-secondary">Motivo de
                                                consulta</label>
                                            <input type="text" name="motivos" id="motivos" class="form-control"
                                                placeholder="Ingrese su consulta">
                                        </div>
                                        <div class="col-12 mt-4">
                                            <button type="submit"
                                                class="btn btn-primary-custom w-100 rounded-pill fw-bold text-uppercase tracking-wide">
                                                <i class="bi bi-check2-circle me-2"></i> Pedir Turno
                                            </button>
                                        </div>
                                    </div>
                                </form>

                                <div id="resultados-turno" class="alert alert-info mt-4 d-none">
                                    <h5 class="alert-heading">Resultado de la solicitud</h5>
                                    <div id="mensaje-resultado"></div>
                                </div>
                            </div>
                        </div>

                    </section>

                    <!-- Ver Lista Section -->
                    <section id="lista" class="content-section d-none">
                        <h2 class="h3 fw-bold text-primary-custom mb-4">Mi Lista</h2>
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary-custom text-white">
                                <i class="bi bi-list-ul me-2"></i> Mi Turno
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Especialista</th>
                                                <th>Fecha</th>
                                                <th>Obra Social</th>
                                                <th>Estado</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="t" items="${misTurnos}">
                                                <tr>
                                                    <td>${t.medico.apellido}, ${t.medico.nombre}</td>

                                                    <td>${t.fecha}</td>
                                                    <td>${t.motivos}</td>
                                                    <td>
                                                        <span
                                                            class="badge ${t.estado == 'PENDIENTE' ? 'bg-warning text-dark' : 'bg-success'}">
                                                            ${t.estado}
                                                        </span>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            <c:if test="${empty misTurnos}">
                                                <tr>
                                                    <td colspan="4" class="text-center text-muted py-4">No tenés turnos
                                                        agendados aún.</td>
                                                </tr>
                                            </c:if>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </section>

                    <!-- Atención Section -->
                    <section id="atencion" class="content-section d-none">
                        <h2 class="h3 fw-bold text-primary-custom mb-4">Atención</h2>
                        <div class="row g-4">
                            <div class="col-md-6">
                                <div class="card border-warning shadow-sm">
                                    <div class="card-header bg-warning text-dark">
                                        <i class="bi bi-exclamation-triangle me-2"></i> Alertas Pendientes
                                    </div>
                                    <div class="card-body">
                                        <p class="mb-3">Hay 5 elementos que requieren atención inmediata.</p>
                                        <button class="btn btn-warning">Ver Alertas</button>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="card border-danger shadow-sm">
                                    <div class="card-header bg-danger text-white">
                                        <i class="bi bi-exclamation-octagon me-2"></i> Problemas Críticos
                                    </div>
                                    <div class="card-body">
                                        <p class="mb-3">2 problemas críticos requieren resolución urgente.</p>
                                        <button class="btn btn-danger">Resolver Ahora</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <!-- Mi Perfil Section -->
                    <section id="perfil" class="content-section d-none">
                        <h2 class="h3 fw-bold text-primary-custom mb-4">Mi Perfil</h2>
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary-custom text-white">
                                <i class="bi bi-person-circle me-2"></i> Mi Perfil
                            </div>
                            <div class="card-body">
                                <div class="row g-4">
                                    <div class="col-lg-4 text-center">
                                        <img src="https://ui-avatars.com/api/?name=${user.nombre}, ${user.apellido}&background=3fbbc0&color=fff"
                                            class="rounded-circle mb-3" width="120" height="120" alt="Avatar">
                                        <h5 class="fw-bold">${user.nombre}, ${user.apellido}</h5>
                                        <p class="text-muted">${user.rol}</p>
                                        <button class="btn btn-outline-primary-custom mt-2">Cambiar Foto</button>
                                    </div>
                                    <div class="col-lg-8">
                                        <form>
                                            <div class="row g-3">
                                                <div class="col-md-6">
                                                    <label class="form-label">Nombre</label>
                                                    <input type="text" class="form-control" value="Usuario">
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label">Apellido</label>
                                                    <input type="text" class="form-control" value="Apellido">
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label">Email</label>
                                                    <input type="email" class="form-control" value="email@ejemplo.com">
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label">Teléfono</label>
                                                    <input type="tel" class="form-control" value="+1234567890">
                                                </div>
                                                <div class="col-12">
                                                    <button type="submit" class="btn btn-primary-custom">Guardar
                                                        Cambios</button>
                                                </div>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <!-- Configuración Section -->
                    <section id="configuracion" class="content-section d-none">
                        <h2 class="h3 fw-bold text-primary-custom mb-4">Configuración</h2>
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary-custom text-white">
                                <i class="bi bi-gear me-2"></i> Configuración
                            </div>
                            <div class="card-body">
                                <h5 class="mb-3">Configuraciones Generales</h5>
                                <div class="form-check form-switch mb-3">
                                    <input class="form-check-input" type="checkbox" id="notificacionesEmail" checked>
                                    <label class="form-check-label" for="notificacionesEmail">Notificaciones por
                                        email</label>
                                </div>
                                <div class="form-check form-switch mb-3">
                                    <input class="form-check-input" type="checkbox" id="modoOscuro">
                                    <label class="form-check-label" for="modoOscuro">Modo oscuro</label>
                                </div>
                                <hr>
                                <h5 class="mb-3">Seguridad</h5>
                                <button class="btn btn-outline-primary-custom mb-2"><i class="bi bi-key me-2"></i>
                                    Cambiar contraseña</button>
                                <button class="btn btn-outline-primary-custom mb-2"><i
                                        class="bi bi-shield-lock me-2"></i> Configurar autenticación de dos
                                    factores</button>
                                <hr>
                                <button class="btn btn-primary-custom me-2">Guardar Configuración</button>
                                <button class="btn btn-secondary">Restablecer</button>
                            </div>
                        </div>
                    </section>
                </main>
            </div>
        </div>

        <!-- Bootstrap Icons CDN -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.js"></script>

        <script src="${pageContext.request.contextPath}/assets/js/funciones.js"></script>