<%@page language="java" contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="jakarta.tags.core" %>
        <jsp:include page="includes/common-head.jsp"></jsp:include>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

        <div class="w-100 text-center py-2 m-3" style="color: #6c757d; font-size: 1.1rem;">
            Bienvenido Dr! ${medico.nombre} ${medico.apellido} Gestiona tus consultas<br>
            <span class="badge bg-info rounded-pill px-3 py-2 shadow-sm">Perfil Profesional</span>

        </div>
        <div class="container-fluid">
            <div class="row flex-nowrap">
                <nav class="col-auto col-md-3 col-xl-2 px-sm-2 px-0 bg-white border-end min-vh-100">
                    <div
                        class="d-flex flex-column align-items-center align-items-sm-start px-3 pt-2 text-dark min-vh-100">
                        <a href="/" class="d-flex align-items-center pb-3 mb-md-0 me-md-auto text-decoration-none">
                            <span class="fs-4 fw-bold text-primary-custom">Consultorio</span>
                        </a>
                        <ul class="nav flex-column mb-sm-auto mb-0 align-items-center align-items-sm-start w-100 mt-4 gap-2"
                            id="menu">
                            <li class="w-100">
                                <a href="#pacientes"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center active"
                                    onclick="showSection(event, 'pacientes')" title="Pacientes">
                                    <i class="bi bi-people fs-5 me-3"></i> <span
                                        class="d-none d-sm-inline">Pacientes</span>
                                </a>
                            </li>
                            <li class="w-100">
                                <a href="#confirmados"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center"
                                    onclick="showSection(event, 'confirmados')" title="Confirmados">
                                    <i class="bi bi-check-circle fs-5 me-3"></i> <span
                                        class="d-none d-sm-inline">Confirmados</span>
                                </a>
                            </li>
                            <li class="w-100">
                                <a href="#fichada"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center"
                                    onclick="showSection(event, 'fichada')" title="Mi Fichada">
                                    <i class="bi bi-calendar3 fs-5 me-3"></i> <span class="d-none d-sm-inline">Mi
                                        Fichada</span>
                                </a>
                            </li>
                            <li class="w-100">
                                <a href="#perfil"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center"
                                    onclick="showSection(event, 'perfil')" title="Mi Perfil">
                                    <i class="bi bi-person-circle fs-5 me-3"></i> <span class="d-none d-sm-inline">Mi
                                        Perfil</span>
                                </a>
                            </li>
                            <li class="w-100">
                                <a href="#configuracion"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center"
                                    onclick="showSection(event, 'configuracion')" title="Configuración">
                                    <i class="bi bi-gear fs-5 me-3"></i> <span
                                        class="d-none d-sm-inline">Configuración</span>
                                </a>
                            </li>
                        </ul>
                        <div class="dropdown mt-auto pb-3">
                            <a href="#" class="d-flex align-items-center text-dark text-decoration-none dropdown-toggle"
                                id="dropdownUser1" data-bs-toggle="dropdown" aria-expanded="false">
                                <img src="https://ui-avatars.com/api/?name=Doctor&background=3fbbc0&color=fff"
                                    alt="user" width="32" height="32" class="rounded-circle me-2">
                                <span class="d-none d-sm-inline mx-1">Dr. Médico</span>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end text-small shadow"
                                aria-labelledby="dropdownUser1">
                                <li><a class="dropdown-item" href="#" onclick="showSection(event, 'perfil')">Ver
                                        Perfil</a></li>
                                <li><a class="dropdown-item" href="#"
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

                <!-- Main Content -->
                <main class="col py-3 px-4">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h1 class="h3 fw-bold text-primary-custom">Dashboard Médico</h1>
                    </div>

                    <!-- Pacientes Section -->
                    <section id="pacientes" class="content-section">
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary-custom text-white">
                                <i class="bi bi-people me-2"></i> Pacientes Pendientes
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle">
                                        <thead class="table-light">
                                            <tr>
                                                <th>paciente</th>
                                                <th>Obra Social</th>
                                                <th>Motivos</th>
                                                <th>Fecha</th>
                                                <th>Estado</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="t" items="${listaTurnos}">
                                                <tr>
                                                    <td>${t.paciente.apellido}, ${t.paciente.nombre}</td>
                                                    <td>${t.seguro}</td>
                                                    <td>${t.motivos}</td>

                                                    <td>${t.fecha}</td>
                                                    <td>
                                                        <span
                                                            class="badge ${t.estado == 'PENDIENTE' ? 'bg-warning text-dark' : 'bg-success'}">
                                                            ${t.estado}
                                                        </span>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            <c:if test="${empty listaTurnos}">
                                                <td colspan="4" class="text-center text-muted py-4">No tienes
                                                    Pacientes en el dia de hoy.</td>
                                            </c:if>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </section>

                    <!-- Confirmados Section -->
                    <section id="confirmados" class="content-section d-none">
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary-custom text-white">
                                <i class="bi bi-check-circle me-2"></i> Pacientes Confirmados
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Nombres</th>
                                                <th>Obra Social</th>
                                                <th>Motivos</th>
                                                <th>Fecha</th>
                                                <th>Estado</th>
                                            </tr>
                                        </thead>
                                        <tbody>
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

                    <!-- Mi Fichada Section -->
                    <section id="fichada" class="content-section d-none">
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary-custom text-white">
                                <i class="bi bi-calendar3 me-2"></i> Mi Fichada Laboral
                            </div>
                            <div class="card-body">
                                <form id="form-fichada" action="guardar-fichada" method="POST">
                                    <div class="row g-3">
                                        <div class="col-md-6">
                                            <label class="form-label">Lunes</label>
                                            <div class="input-group">
                                                <input type="time" name="lunes_desde" class="form-control"
                                                    value="09:00">
                                                <span class="input-group-text">a</span>
                                                <input type="time" name="lunes_hasta" class="form-control"
                                                    value="12:00">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Martes</label>
                                            <div class="input-group">
                                                <input type="time" name="martes_desde" class="form-control"
                                                    value="09:00">
                                                <span class="input-group-text">a</span>
                                                <input type="time" name="martes_hasta" class="form-control"
                                                    value="12:00">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Miércoles</label>
                                            <div class="input-group">
                                                <input type="time" name="miercoles_desde" class="form-control"
                                                    value="09:00">
                                                <span class="input-group-text">a</span>
                                                <input type="time" name="miercoles_hasta" class="form-control"
                                                    value="12:00">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Jueves</label>
                                            <div class="input-group">
                                                <input type="time" name="jueves_desde" class="form-control">
                                                <span class="input-group-text">a</span>
                                                <input type="time" name="jueves_hasta" class="form-control">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Viernes</label>
                                            <div class="input-group">
                                                <input type="time" name="viernes_desde" class="form-control">
                                                <span class="input-group-text">a</span>
                                                <input type="time" name="viernes_hasta" class="form-control">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Sábado</label>
                                            <div class="input-group">
                                                <input type="time" name="sabado_desde" class="form-control">
                                                <span class="input-group-text">a</span>
                                                <input type="time" name="sabado_hasta" class="form-control">
                                            </div>
                                        </div>
                                        <div class="col-12">
                                            <button type="submit" class="btn btn-primary-custom">Guardar
                                                Fichada</button>
                                            <button type="button" class="btn btn-info text-white ms-2"
                                                data-bs-toggle="modal" data-bs-target="#modalHorarios">Mis
                                                horarios</button>
                                        </div>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </section>

                    <!-- Mi Perfil Section -->
                    <section id="perfil" class="content-section d-none">
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary-custom text-white">
                                <i class="bi bi-person-circle me-2"></i> Mi Perfil
                            </div>
                            <div class="card-body">
                                <div class="row g-4">
                                    <div class="col-lg-4 text-center">
                                        <img src="https://ui-avatars.com/api/?name=Doctor&background=3fbbc0&color=fff"
                                            class="rounded-circle mb-3" width="120" height="120" alt="Avatar">
                                        <h5 class="fw-bold">Dr. Médico</h5>
                                        <p class="text-muted">Médico General</p>
                                        <button class="btn btn-outline-primary-custom mt-2">Cambiar Foto</button>
                                    </div>
                                    <div class="col-lg-8">
                                        <form>
                                            <div class="row g-3">
                                                <div class="col-md-6">
                                                    <label class="form-label">Nombre</label>
                                                    <input type="text" class="form-control" value="Dr.">
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label">Apellido</label>
                                                    <input type="text" class="form-control" value="Médico">
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label">Email</label>
                                                    <input type="email" class="form-control" value="doctor@ejemplo.com">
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

        <!-- Modal Mis Horarios -->
        <div class="modal fade" id="modalHorarios" tabindex="-1" aria-labelledby="modalHorariosLabel"
            aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header bg-info text-white">
                        <h5 class="modal-title" id="modalHorariosLabel"><i class="bi bi-clock me-2"></i>Mis Horarios
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"
                            aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="table-responsive">
                            <table class="table table-bordered table-striped text-center align-middle">
                                <thead class="table-light">
                                    <tr>
                                        <th>Día</th>
                                        <th>Horario</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td class="fw-bold">Lunes</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty fichada.lunesDesde}">de ${fichada.lunesDesde}
                                                    a ${fichada.lunesHasta}</c:when>
                                                <c:otherwise>No definido</c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold">Martes</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty fichada.martesDesde}">de
                                                    ${fichada.martesDesde} a ${fichada.martesHasta}</c:when>
                                                <c:otherwise>No definido</c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold">Miércoles</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty fichada.miercolesDesde}">de
                                                    ${fichada.miercolesDesde} a ${fichada.miercolesHasta}</c:when>
                                                <c:otherwise>No definido</c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold">Jueves</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty fichada.juevesDesde}">de
                                                    ${fichada.juevesDesde} a ${fichada.juevesHasta}</c:when>
                                                <c:otherwise>No definido</c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold">Viernes</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty fichada.viernesDesde}">de
                                                    ${fichada.viernesDesde} a ${fichada.viernesHasta}</c:when>
                                                <c:otherwise>No definido</c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="fw-bold">Sábado</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty fichada.sabadoDesde}">de
                                                    ${fichada.sabadoDesde} a ${fichada.sabadoHasta}</c:when>
                                                <c:otherwise>No definido</c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cerrar</button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Bootstrap Icons CDN -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="${pageContext.request.contextPath}/assets/js/dashboard-funciones.js"></script>