<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ page import="com.odontoweb.dao.CitaDAO" %>
<%@ page import="com.odontoweb.dao.PacienteDAO" %>
<%@ page import="com.odontoweb.dao.Conexion" %>
<%@ page import="com.odontoweb.modelo.Cita" %>
<%@ page import="com.odontoweb.modelo.Paciente" %>
<%@ page import="java.util.List" %>
<%@ page import="java.sql.*" %>
<%
    // Protección de sesión
    if (session.getAttribute("usuarioLogueado") == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    // Instanciamos los DAOs para cargar los selectores y la tabla
    CitaDAO citaDao = new CitaDAO();
    PacienteDAO pacienteDao = new PacienteDAO();

    List<Cita> listaCitas = citaDao.listar();
    List<Paciente> listaPacientes = pacienteDao.listar();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Agenda de Citas - OdontoWeb</title>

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
                Agenda y Control de Citas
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
                    <i class="bi bi-calendar-plus-fill"></i>
                    Agendar Nueva Cita Médica
                </h5>
            </div>

            <div class="card-body">

                <form action="CitaController" method="post" class="row g-3">

                    <div class="col-md-4">
                        <label class="form-label fw-semibold text-secondary">Seleccionar Paciente</label>
                        <select class="form-select" name="txtIdPaciente" required>
                            <option value="">-- Seleccione un paciente --</option>
                            <% for(Paciente p : listaPacientes) { %>
                            <option value="<%= p.getIdPaciente() %>"><%= p.getApellidos() %>, <%= p.getNombres() %> (C.I. <%= p.getCi() %>)</option>
                            <% } %>
                        </select>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label fw-semibold text-secondary">Odontólogo Asignado</label>
                        <select class="form-select" name="txtIdPersonal" required>
                            <option value="">-- Seleccione el personal --</option>
                            <%
                                // Consulta rápida inline para no saturar con otro DAO solo para el listado del personal
                                try (Connection conn = Conexion.getConexion();
                                     Statement st = conn.createStatement();
                                     ResultSet rs = st.executeQuery("SELECT id_personal, nombres FROM personal")) {
                                    while(rs.next()) {
                            %>
                            <option value="<%= rs.getInt("id_personal") %>"><%= rs.getString("nombres") %></option>
                            <%
                                    }
                                } catch(Exception e) { e.printStackTrace(); }
                            %>
                        </select>
                    </div>

                    <div class="col-md-2">
                        <label class="form-label fw-semibold text-secondary">Fecha de la Cita</label>
                        <input type="date" class="form-control" name="txtFechaCita" required>
                    </div>

                    <div class="col-md-2">
                        <label class="form-label fw-semibold text-secondary">Hora de la Cita</label>
                        <input type="time" class="form-control" name="txtHoraCita" required>
                    </div>

                    <div class="col-md-8">
                        <label class="form-label fw-semibold text-secondary">Motivo de la Consulta</label>
                        <input type="text" class="form-control" name="txtMotivo" placeholder="Ej: Revisión general, Dolor agudo..." required>
                    </div>

                    <div class="col-12">
                        <button type="submit" class="btn btn-success">
                            <i class="bi bi-save-fill"></i>
                            Registrar Turno Médico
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
                    Cronograma de Turnos
                </h5>

            </div>

            <div class="table-responsive">

                <table class="table table-hover align-middle mb-0">

                    <thead>

                    <tr>

                        <th>ID</th>
                        <th>Fecha</th>
                        <th>Hora</th>
                        <th>Paciente</th>
                        <th>Odontólogo</th>
                        <th>Motivo</th>
                        <th>Estado</th>

                    </tr>

                    </thead>

                    <tbody>

                    <% if (listaCitas.isEmpty()) { %>

                    <tr>
                        <td colspan="7" class="text-center text-muted py-4">
                            No hay citas agendadas programadas.
                        </td>
                    </tr>

                    <% } else {
                        for (Cita c : listaCitas) {
                            String claseBadge = "bg-warning text-dark";
                            if(c.getEstadoCita().equalsIgnoreCase("ATENDIDA")) claseBadge = "bg-success";
                            if(c.getEstadoCita().equalsIgnoreCase("CANCELADA")) claseBadge = "bg-danger";
                    %>

                    <tr>

                        <td class="fw-bold text-secondary"><%= c.getIdCita() %></td>
                        <td class="text-primary fw-semibold"><%= c.getFechaCita() %></td>
                        <td><%= c.getHoraCita().substring(0, 5) %></td>
                        <td class="fw-semibold"><%= c.getNombrePaciente() %></td>
                        <td><%= c.getNombrePersonal() %></td>
                        <td><%= c.getMotivo() %></td>
                        <td><span class="badge <%= claseBadge %>"><%= c.getEstadoCita() %></span></td>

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
