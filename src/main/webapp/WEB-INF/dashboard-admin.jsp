<%@page language="java" contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="jakarta.tags.core" %>
        <jsp:include page="includes/common-head.jsp"></jsp:include>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

        <div class="w-100 text-center py-2 m-3" style="color: #6c757d; font-size: 1.1rem;">
            Bienvenido ${user.nombre}!<br>
            <span class="badge bg-danger rounded-pill px-3 py-2 shadow-sm">Perfil Administrador</span>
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
                                <a href="#turnos"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center active"
                                    onclick="showSection(event, 'turnos')" title="Confirmar Turnos">
                                    <i class="bi bi-calendar-check fs-5 me-3"></i> <span
                                        class="d-none d-sm-inline">Confirmar Turnos</span>
                                </a>
                            </li>
                            <li class="w-100">
                                <a href="#medicos"
                                    class="nav-link px-3 py-3 sidebar-link rounded-3 fw-medium d-flex align-items-center"
                                    onclick="showSection(event, 'medicos')" title="Ver Médicos">
                                    <i class="bi bi-person-badge fs-5 me-3"></i> <span class="d-none d-sm-inline">Ver
                                        Médicos</span>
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
                        </ul>
                        <div class="dropdown mt-auto pb-3">
                            <a href="#" class="d-flex align-items-center text-dark text-decoration-none dropdown-toggle"
                                id="dropdownUser1" data-bs-toggle="dropdown" aria-expanded="false">
                                <img src="https://ui-avatars.com/api/?name=Admin&background=dc3545&color=fff" alt="user"
                                    width="32" height="32" class="rounded-circle me-2">
                                <span class="d-none d-sm-inline mx-1">Administrador</span>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end text-small shadow"
                                aria-labelledby="dropdownUser1">
                                <li><a class="dropdown-item" href="#" onclick="showSection(event, 'perfil')">Ver
                                        Perfil</a></li>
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
                        <h1 class="h3 fw-bold text-primary-custom">Dashboard Administrador</h1>
                    </div>

                    <!-- Confirmar Turnos Section -->
                    <section id="turnos" class="content-section">
                        <div class="card shadow-sm mb-4">
                            <div
                                class="card-header bg-primary-custom text-white d-flex justify-content-between align-items-center">
                                <div><i class="bi bi-calendar-check me-2"></i> Confirmar Turnos</div>

                                <!-- Filtro de Especialidad -->
                                <div class="w-25">
                                    <select id="filtroEspecialidad" class="form-select form-select-sm"
                                        onchange="filtrarTurnos()">
                                        <option value="Todas">Todas las especialidades</option>
                                        <option value="Pediatra">Pediatra</option>
                                        <option value="Cardiología">Cardiología</option>
                                        <option value="Clínica Médica">Clínica Médica</option>
                                    </select>
                                </div>
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle" id="tablaTurnos">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Paciente</th>
                                                <th>Especialidad</th>
                                                <th>Médico Asignado</th>
                                                <th>Fecha</th>
                                                <th>Estado</th>
                                                <th>Acciones</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="t" items="${turnos}">
                                                <tr data-especialidad="${t.medico.especialidad}">
                                                    <td>${t.paciente.nombre},${t.paciente.apellido}</td>
                                                    <td><span class="badge bg-info">${t.medico.especialidad}</span></td>
                                                    <td>Dr ${t.medico.nombre}, ${t.medico.apellido}</td>
                                                    <td>${t.fecha}</td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${t.estado == 'PENDIENTE'}">
                                                                <span
                                                                    class="badge bg-warning text-dark">PENDIENTE</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="badge bg-success">CONFIRMADO</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td>
                                                        <c:if test="${t.estado == 'PENDIENTE'}">
                                                            <button id="confirmar-turno" class="btn btn-sm btn-success"
                                                                onclick="confirmarTurno(this, '${t.id}')">Confirmar</button>
                                                        </c:if>
                                                        <c:if test="${t.estado != 'PENDIENTE'}">
                                                            <button class="btn btn-sm btn-secondary"
                                                                disabled>Confirmado</button>
                                                        </c:if>

                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            <c:if test="${empty turnos}">
                                                <tr>
                                                    <td colspan="6" class="text-center">No hay turnos</td>
                                                </tr>
                                            </c:if>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </section>

                    <!-- Ver Médicos Section -->
                    <section id="medicos" class="content-section d-none">
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary-custom text-white">
                                <i class="bi bi-person-badge me-2"></i> Gestión de Médicos
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Médico</th>
                                                <th>Especialidad</th>
                                                <th>Acciones</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="m" items="${medicos}">
                                                <tr>
                                                    <td>
                                                        <div class="d-flex align-items-center">
                                                            <img src="https://ui-avatars.com/api/?name=${m.nombre}+${m.apellido}&background=random"
                                                                alt="img" class="rounded-circle me-2" width="30">
                                                            Dr. ${m.nombre}, ${m.apellido}
                                                        </div>
                                                    </td>
                                                    <td>${m.especialidad}</td>
                                                    <td>
                                                        <button class="btn btn-sm btn-danger"
                                                            onclick="darDeBaja(this, 'Dr. Martín Martínez')"><i
                                                                class="bi bi-trash"></i> Dar de baja</button>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </section>

                    <!-- Mi Perfil Section -->
                    <section id="perfil" class="content-section d-none">
                        <div class="card shadow-sm mb-4">
                            <div class="card-header bg-primary-custom text-white">
                                <i class="bi bi-person-circle me-2"></i> Mi Perfil (Admin)
                            </div>
                            <div class="card-body">
                                <div class="row g-4">
                                    <div class="col-lg-4 text-center">
                                        <img src="https://ui-avatars.com/api/?name=Admin&background=dc3545&color=fff"
                                            class="rounded-circle mb-3" width="120" height="120" alt="Avatar">
                                        <h5 class="fw-bold">Administrador del Sistema</h5>
                                        <p class="text-muted">Acceso Total</p>
                                    </div>
                                    <div class="col-lg-8">
                                        <p>Panel de administración de datos operacionales.</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>

                </main>
            </div>
        </div>

        <!-- Bootstrap Icons CDN -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
        <!-- SweetAlert2 -->
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <!-- Dashboard Javascript (Misma estructura de dashboard-medico) -->
        <script src="${pageContext.request.contextPath}/assets/js/dashboard-funciones.js"></script>
        <script src="${pageContext.request.contextPath}/assets/js/funciones.js"></script>

        <!-- Lógica JS específica para el Admin Dashboard -->
        <script>
            // Filtro de especialidad en Turnos
            function filtrarTurnos() {
                const select = document.getElementById('filtroEspecialidad');
                const valorFiltro = select.value;
                const filas = document.querySelectorAll('#tablaTurnos tbody tr');

                filas.forEach(fila => {
                    const especialidadFila = fila.getAttribute('data-especialidad');
                    if (valorFiltro === 'Todas' || especialidadFila === valorFiltro) {
                        fila.style.display = ''; // Mostrar fila
                    } else {
                        fila.style.display = 'none'; // Ocultar fila
                    }
                });
            }

            function confirmarTurno(btn, id) {
                console.log("Enviando ID:", id);

                Swal.fire({
                    title: '¿Confirmar este turno?',
                    text: "El paciente será notificado al igual que el médico.",
                    icon: 'question',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Sí, confirmar'
                }).then((result) => {
                    if (result.isConfirmed) {

                        const params = new URLSearchParams();
                        params.append('id', id);

                        fetch('confirmar-turno', {
                            method: 'POST',
                            headers: {
                                'Content-Type': 'application/x-www-form-urlencoded'
                            },
                            body: params
                        })
                            .then(response => response.json())
                            .then(data => {
                                if (data.status === 'success' || data.success) {
                                    let tr = btn.closest('tr');
                                    let tdEstado = tr.querySelector('td:nth-child(5)');
                                    tdEstado.innerHTML = '<span class="badge bg-success">CONFIRMADO</span>';

                                    btn.className = 'btn btn-sm btn-secondary';
                                    btn.innerText = 'Confirmado';
                                    btn.disabled = true;

                                    Swal.fire(
                                        '¡Confirmado!',
                                        'El turno ha sido confirmado.',
                                        'success'
                                    ).then(() => {
                                        window.location.reload();
                                    });
                                } else {
                                    Swal.fire('Error', data.message || 'No se pudo confirmar.', 'error');
                                }
                            })
                            .catch(error => {
                                console.error('Error:', error);
                                Swal.fire('Error', 'No se pudo conectar con el servidor.', 'error');
                            });
                    }
                });
            }

            // Botón Dar de Baja Médico
            function darDeBaja(btn, medicoNombre) {
                Swal.fire({
                    title: '¿Dar de baja?',
                    text: "Vas a dar de baja a " + medicoNombre + ". ¡Esta acción no se puede deshacer de forma fácil!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#d33',
                    cancelButtonColor: '#6c757d',
                    confirmButtonText: 'Sí, dar de baja',
                    cancelButtonText: 'Cancelar'
                }).then((result) => {
                    if (result.isConfirmed) {
                        // Simular eliminación de fila
                        let tr = btn.closest('tr');
                        tr.remove();

                        Swal.fire(
                            '¡Eliminado!',
                            'El médico ha sido dado de baja del sistema.',
                            'success'
                        )
                    }
                });
            }
        </script>