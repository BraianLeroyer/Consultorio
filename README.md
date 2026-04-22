# 🏥 Sistema de Gestión de Consultorio Médico

Este es un sistema integral para la gestión de turnos médicos, desarrollado con **Java Jakarta EE**, **Hibernate** y **PostgreSQL**. La aplicación permite a los pacientes solicitar turnos y a los administradores gestionar la agenda médica de forma eficiente.

## 🚀 Características principales

- **Gestión de Usuarios:** Registro e inicio de sesión con roles diferenciados (**PACIENTE** y **ADMIN**).
- **Seguridad:** Contraseñas protegidas mediante hasheo (BCrypt).
- **Dashboard de Paciente:** - Solicitud de turnos mediante formularios dinámicos.
    - Consulta de turnos agendados y su estado (Pendiente/Confirmado).
    - Edición de perfil personal.
- **Panel de Administración:**
    - Visualización de todos los turnos del sistema.
    - Confirmación de turnos asignando horarios específicos.
    - Gestión de disponibilidad de médicos y especialidades.

## 🛠️ Tecnologías utilizadas

* **Backend:** Java 17+, Jakarta EE (Servlets & JSP), Hibernate ORM.
* **Base de Datos:** PostgreSQL.
* **Frontend:** Bootstrap 5, JavaScript (Fetch API, SweetAlert2).
* **Gestión de Dependencias:** Maven.

## 📦 Instalación y Configuración

1. **Clonar el repositorio:**
   ```bash
   git clone [https://github.com/BraianLeroyer/Consultorio.git](https://github.com/BraianLeroyer/Consultorio.git)


Crear una base de datos en PostgreSQL llamada consultorio.

Configurar el archivo hibernate.cfg.xml con tus credenciales o usar un archivo .env.

Ejecución:

Abrir el proyecto en NetBeans o IntelliJ.

Configurar un servidor Apache Tomcat 10+.

Ejecutar el proyecto y acceder a http://localhost:8080/Consultorio.
Paciente: 


<img width="1350" height="633" alt="Captura de pantalla (16)" src="https://github.com/user-attachments/assets/f3ed0ac1-f346-4f2d-a651-8c7b0786b562" />
<img width="1360" height="634" alt="Captura de pantalla (17)" src="https://github.com/user-attachments/assets/f3178cd8-b89f-4633-b849-99ea866bdf3d" />
<img width="1339" height="622" alt="Captura de pantalla (26)" src="https://github.com/user-attachments/assets/a48fbd66-3953-4f1b-8eb6-6e18af86e779" />

Medico: 


<img width="1360" height="768" alt="Captura de pantalla (29)" src="https://github.com/user-attachments/assets/09bd80a4-bfba-4dbd-908e-34ccd8b87a59" />
<img width="1306" height="602" alt="Captura de pantalla (23)" src="https://github.com/user-attachments/assets/c2773917-73d0-43dc-977e-754a0ad02b93" />
<img width="1188" height="501"<img width="1168" height="532" alt="Captura de pantalla (25)" src="https://github.com/user-attachments/assets/c02fe09d-0ca4-4ddc-8406-23e6131c8100" />
<img width= "1339" height="501" <img width="1168" height="532"  alt="Captura de pantalla (24)" src="https://github.com/user-attachments/assets/88858c76-96d9-4888-af57-93d32b812862" />

ADMINISTRADOR:

<img width="1225" height="411" alt="Captura de pantalla (31)" src="https://github.com/user-attachments/assets/96c16ee1-5ee6-4a55-8bdd-b03a49c30595" />
<img width="1239" height="376" alt="Captura de pantalla (33)" src="https://github.com/user-attachments/assets/e4970ebd-0ee8-413c-9d71-8b96c43fe526" />
<img width="1003" height="470" alt="Captura de pantalla (32)" src="https://github.com/user-attachments/assets/926bff14-bc1a-48ef-99a6-8f6de914686c" />

