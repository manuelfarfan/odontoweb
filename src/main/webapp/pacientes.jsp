<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ page import="com.odontoweb.dao.PacienteDAO" %>
<%@ page import="com.odontoweb.modelo.Paciente" %>
<%@ page import="java.util.List" %>
<%
    // Protección de sesión
    if (session.getAttribute("usuarioLogueado") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
    // Instanciamos el DAO para traer la lista fresca de pacientes de la BD
    PacienteDAO dao = new PacienteDAO();
    List<Paciente> listaPacientes = dao.listar();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Pacientes - OdontoWeb</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>

        body{
            background:#f4f6f9;
            overflow-x:hidden;
        }

        /* SIDEBAR */

        .sidebar{
            width:260px;
            height:100vh;
            position:fixed;
            background:#212529;
            overflow-y:auto;
        }

        .logo{
            background:white;
            padding:25px;
            text-align:center;
            border-bottom:1px solid #ddd;
        }

        .logo h3{
            margin:0;
            font-weight:bold;
            color:#198754;
        }

        .logo small{
            color:#777;
        }

        .sidebar .nav-link{
            color:#adb5bd;
            padding:14px 20px;
            border-left:4px solid transparent;
        }

        .sidebar .nav-link:hover{
            background:#343a40;
            color:white;
        }

        .sidebar .nav-link.active{
            background:#2c3034;
            color:white;
            border-left:4px solid #198754;
        }

        .sidebar .nav-section{
            color:#6c757d;
            font-size:11px;
            font-weight:bold;
            letter-spacing:1px;
            padding:16px 20px 6px 20px;
            text-transform:uppercase;
        }

        /* CONTENIDO */

        .content{
            margin-left:260px;
        }

        .topbar{
            background:white;
            box-shadow:0 .125rem .25rem rgba(0,0,0,.075);
            height:70px;
        }

        .card-dashboard{
            border:none;
            border-radius:12px;
            box-shadow:0 .125rem .25rem rgba(0,0,0,.075);
            transition:.3s;
        }

        .card-dashboard:hover{
            transform:translateY(-5px);
        }

        .icon-box{
            width:60px;
            height:60px;
            border-radius:12px;
            display:flex;
            align-items:center;
            justify-content:center;
            color:white;
            font-size:28px;
        }

        .table thead{
            background:#198754;
            color:white;
        }

    </style>

</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar">

    <div class="logo">
        <h3>ODONTO<span class="text-dark">WEB</span></h3>
        <small>CLÍNICA ODONTOLÓGICA</small>
    </div>

    <ul class="nav flex-column mt-3">

        <li class="nav-item">
            <a class="nav-link" href="dashboard.jsp">
                <i class="bi bi-speedometer2"></i>
                Dashboard
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="pacientes.jsp">
                <i class="bi bi-people-fill"></i>
                Pacientes
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="citas.jsp">
                <i class="bi bi-calendar-event-fill"></i>
                Agenda de Citas
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="">
                <i class="bi bi-emoji-smile-upside-down-fill"></i>
                Odontograma
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="historial.jsp">
                <i class="bi bi-file-medical-fill"></i>
                Historial Clínico
            </a>
        </li>

        <li class="nav-section">Gestión Financiera</li>

        <li class="nav-item">
            <a class="nav-link" href="">
                <i class="bi bi-clipboard2-pulse-fill"></i>
                Tratamientos
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="">
                <i class="bi bi-cash-coin"></i>
                Pagos y Facturación
            </a>
        </li>

        <li class="nav-section">Administración</li>

        <li class="nav-item">
            <a class="nav-link" href="">
                <i class="bi bi-person-badge-fill"></i>
                Personal / Odontólogos
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="">
                <i class="bi bi-box-seam-fill"></i>
                Insumos
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link active" href="whatsapp.jsp">
                <i class="bi bi-whatsapp"></i>
                Notificaciones
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="">
                <i class="bi bi-shield-lock-fill"></i>
                Usuarios y Roles
            </a>
        </li>

    </ul>

</div>

<!-- CONTENIDO -->

<div class="content">

    <!-- TOPBAR -->

    <nav class="navbar navbar-expand-lg bg-white topbar px-4">

        <div class="container-fluid">

            <h3 class="mb-0">
                Módulo de Pacientes
            </h3>

            <div class="d-flex align-items-center">

                <span class="me-3 fw-semibold text-secondary">
                    <i class="bi bi-person-circle"></i>
                    <%= session.getAttribute("usuarioLogueado") %>
                </span>

                <a href="LogoutController" class="btn btn-danger">
                    <i class="bi bi-box-arrow-right"></i>
                    Salir
                </a>

            </div>

        </div>

    </nav>

    <!-- CONTENIDO -->

    <div class="container-fluid p-4">

        <%-- Mensajes de estado provenientes del controlador --%>
        <% if (request.getAttribute("mensaje") != null) { %>
        <div class="alert alert-success d-flex align-items-center" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i>
            <%= request.getAttribute("mensaje") %>
        </div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger d-flex align-items-center" role="alert">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>
            <%= request.getAttribute("error") %>
        </div>
        <% } %>



        <!-- FORMULARIO -->
        <div class="card card-dashboard mb-4">

            <div class="card-header bg-success text-white">
                <h5 class="mb-0">
                    <i class="bi bi-person-plus-fill"></i>
                    Registrar Nuevo Paciente
                </h5>
            </div>

            <div class="card-body">

                <form action="PacienteController" method="post" class="row g-3">

                    <div class="col-md-3">
                        <label class="form-label fw-semibold text-secondary">C.I. / Documento</label>
                        <input type="text" class="form-control" name="txtCi" required>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label fw-semibold text-secondary">Nombres</label>
                        <input type="text" class="form-control" name="txtNombres" required>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label fw-semibold text-secondary">Apellidos</label>
                        <input type="text" class="form-control" name="txtApellidos" required>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label fw-semibold text-secondary">Fecha de Nacimiento</label>
                        <input type="date" class="form-control" name="txtFechaNac" required>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label fw-semibold text-secondary">Género</label>
                        <select class="form-select" name="txtGenero">
                            <option value="Masculino">Masculino</option>
                            <option value="Femenino">Femenino</option>
                        </select>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label fw-semibold text-secondary">Teléfono (WhatsApp)</label>
                        <input type="text" class="form-control" name="txtWhatsapp" placeholder=" " required>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label fw-semibold text-secondary">Dirección</label>
                        <input type="text" class="form-control" name="txtDireccion">
                    </div>

                    <div class="col-md-2">
                        <label class="form-label fw-semibold text-secondary">Correo Electrónico</label>
                        <input type="email" class="form-control" name="txtCorreo">
                    </div>

                    <div class="col-12">
                        <button type="submit" class="btn btn-success">
                            <i class="bi bi-save-fill"></i>
                            Registrar Paciente
                        </button>
                    </div>

                </form>

            </div>

        </div>

        <!-- TABLA -->

        <div class="card shadow-sm border-0 mt-5">

            <div class="card-header bg-success text-white">

                <h5 class="mb-0">
                    <i class="bi bi-clipboard2-data"></i>
                    Listado de Pacientes Registrados
                </h5>

            </div>

            <div class="table-responsive">

                <table class="table table-hover align-middle mb-0">

                    <thead>

                    <tr>

                        <th>ID</th>
                        <th>C.I.</th>
                        <th>Paciente</th>
                        <th>Género</th>
                        <th>WhatsApp</th>
                        <th>Correo</th>

                    </tr>

                    </thead>

                    <tbody>

                    <% if (listaPacientes.isEmpty()) { %>

                    <tr>
                        <td colspan="6" class="text-center text-muted py-4">
                            No hay pacientes registrados aún.
                        </td>
                    </tr>

                    <% } else {
                        for (Paciente p : listaPacientes) { %>

                    <tr>

                        <td class="fw-bold text-secondary"><%= p.getIdPaciente() %></td>
                        <td><%= p.getCi() %></td>
                        <td class="fw-semibold"><%= p.getApellidos() %>, <%= p.getNombres() %></td>
                        <td><%= p.getGenero() %></td>
                        <td>
                            <span class="badge bg-success">
                                <i class="bi bi-whatsapp"></i>
                                <%= p.getTelefonoWhatsapp() %>
                            </span>
                        </td>
                        <td><%= p.getCorreo() != null ? p.getCorreo() : "-" %></td>

                    </tr>

                    <%   }
                    } %>

                    </tbody>

                </table>

            </div>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
