<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("usuarioLogueado") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Dashboard - OdontoWeb</title>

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
                Dashboard General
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

        <div class="row g-4">

        <!-- TABLA -->

        <div class="card shadow-sm border-0 mt-5">

            <div class="card-header bg-success text-white">

                <h5 class="mb-0">
                    <i class="bi bi-calendar2-week"></i>
                    Control de Citas Recientes
                </h5>

            </div>

            <div class="table-responsive">

                <table class="table table-hover align-middle mb-0">

                    <thead>

                    <tr>

                        <th>Fecha</th>
                        <th>Paciente</th>
                        <th>Tratamiento</th>
                        <th>Estado</th>

                    </tr>

                    </thead>

                    <tbody>

                    <tr>

                        <td>01-Jul-2026</td>
                        <td>Juan Pérez Ramos</td>
                        <td>Profilaxis Dental</td>
                        <td><span class="badge bg-success">Atendido</span></td>

                    </tr>

                    <tr>

                        <td>01-Jul-2026</td>
                        <td>Carlos Mendoza</td>
                        <td>Endodoncia Molar</td>
                        <td><span class="badge bg-success">Atendido</span></td>

                    </tr>

                    <tr>

                        <td>02-Jul-2026</td>
                        <td>Betshabe Belén</td>
                        <td>Ortodoncia Control</td>
                        <td><span class="badge bg-warning text-dark">Pendiente</span></td>

                    </tr>

                    </tbody>

                </table>

            </div>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
