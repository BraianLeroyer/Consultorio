
function showSection(event, sectionName) {
    event.preventDefault();
    document.querySelectorAll('.content-section').forEach(section => {
        section.classList.add('d-none');
    });
    document.querySelectorAll('.sidebar-link').forEach(link => {
        link.classList.remove('active');
    });
    document.getElementById(sectionName).classList.remove('d-none');
    if (event.currentTarget) event.currentTarget.classList.add('active');
}

document.addEventListener('DOMContentLoaded', function () {
    showSection({ preventDefault: () => { } }, 'pacientes');
});

function logout() {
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
                text: 'Redirigiendo a la página de inicio de sesión...',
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
    const formFichada = document.getElementById('form-fichada');

    if (formFichada) {
        formFichada.addEventListener('submit', function (e) {
            e.preventDefault(); // Evita que la página se recargue

            const formData = new FormData(this);
            const data = new URLSearchParams(formData);

            fetch('guardar-fichada', {
                method: 'POST',
                body: data,
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                }
            })
                .then(response => response.json())
                .then(result => {
                    if (result.status === 'success') {
                        Swal.fire({
                            title: "Fichada guardada correctamente!",
                            icon: "success",
                            draggable: true
                        });
                    } else {
                        Swal.fire({
                            icon: "error",
                            title: "Oops...",
                            text: "No pudimos solucionar el problema!",
                        });
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    Swal.fire({
                        icon: "error",
                        title: "Oops...",
                        text: "Error al conectar el servidor!",
                    });
                });
        });
    }
});