
document.addEventListener('DOMContentLoaded', function () {
    const links = document.querySelectorAll('.sidebar-link');

    links.forEach(link => {
        link.addEventListener('click', function (event) {
            event.preventDefault();

            const sectionId = this.getAttribute('href').replace('#', '');

            gestionarNavegacion(sectionId, this);
        });
    });
});

function gestionarNavegacion(sectionId, linkActivo) {
    document.querySelectorAll('.content-section').forEach(s => s.classList.add('d-none'));

    document.querySelectorAll('.sidebar-link').forEach(l => l.classList.remove('active'));

    const target = document.getElementById(sectionId);
    if (target) {
        target.classList.remove('d-none');
        linkActivo.classList.add('active');
    }

}

function logout() {
    // Verificar si Swal existe
    if (typeof Swal === 'undefined') {
        alert('SweetAlert2 no está cargado correctamente');
        window.location.href = '/Consultorio/login.jsp';
        return;
    }

    Swal.fire({
        title: '¿Está seguro?',
        text: '¿Desea cerrar sesión?',
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Sí, cerrar sesión',
        cancelButtonText: 'Cancelar'
    }).then((result) => {
        if (result.isConfirmed) {
            Swal.fire({
                title: 'Sesión cerrada',
                text: 'Redirigiendo...',
                icon: 'success',
                timer: 1500,
                showConfirmButton: false
            }).then(() => {
                window.location.href = '/Consultorio/login.jsp';
            });
        }
    });
}

document.addEventListener('DOMContentLoaded', function () {
    const form = document.getElementById('consultorio');

    if (form) {
        form.addEventListener('submit', function (e) {
            e.preventDefault();

            const formData = new FormData(this);
            const data = new URLSearchParams(formData);
            fetch('consultorio', {
                method: 'POST',
                body: data,
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                }
            })
                .then(async res => {
                    const resultado = await res.json();
                    if (!res.ok) {

                        throw new Error(resultado.message || 'Error al procesar el turno');
                    }
                    return resultado;
                })
                .then(data => {
                    Swal.fire({
                        icon: "success",
                        title: "¡Turno agendado con éxito!",
                        timer: 1500
                    });
                    setTimeout(() => location.reload(), 1800);
                })
                .catch(err => {
                    const mensaje = err && err.message ? err.message : "Error en el servidor";
                    Swal.fire({
                        icon: "error",
                        title: "Oops...",
                        text: mensaje,
                    });
                });
        });
    }
});


document.addEventListener('DOMContentLoaded', function () {

    const especialistaSelect = document.getElementById('especialista');

    if (!especialistaSelect) return;

    const horarios = {
        'Odontologo': document.getElementById('horario-odontologo'),
        'Pediatra': document.getElementById('horario-pediatra'),
        'Cardiologo': document.getElementById('horario-cardiologo'),
        'Clinico': document.getElementById('horario-clinico'),
        'Dermatologia': document.getElementById('horario-dermatologia')
    };

    especialistaSelect.addEventListener('change', function () {

        Object.values(horarios).forEach(div => {
            if (div) div.style.display = 'none';
        });

        const valorSeleccionado = this.value;

        if (valorSeleccionado && horarios[valorSeleccionado]) {
            horarios[valorSeleccionado].style.display = 'block';
        }
    });

    especialistaSelect.dispatchEvent(new Event('change'));
});






