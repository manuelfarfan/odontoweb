<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ page import="com.odontoweb.dao.CitaDAO" %>
<%@ page import="com.odontoweb.dao.PlantillaDAO" %>
<%@ page import="com.odontoweb.modelo.Cita" %>
<%@ page import="java.util.List" %>
<%@ page import="java.net.URLEncoder" %>
<%
  if (session.getAttribute("usuarioLogueado") == null) {
    response.sendRedirect("index.jsp");
    return;
  }
  CitaDAO citaDao = new CitaDAO();
  PlantillaDAO plantillaDao = new PlantillaDAO();
  List<Cita> listaCitas = citaDao.listar();
%>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Panel de Notificaciones - OdontoWeb</title>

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

    .text-truncate-custom{
      max-width:280px;
      white-space:nowrap;
      overflow:hidden;
      text-overflow:ellipsis;
    }

  </style>

  <script type="text/javascript">
    function marcarEnviado(idCita, elemento) {
      fetch('MarcarEnvioController?idCita=' + idCita)
              .then(response => {
                if (response.ok) {
                  elemento.className = "btn btn-secondary btn-sm disabled";
                  elemento.removeAttribute("href");
                  elemento.removeAttribute("onclick");
                  elemento.innerHTML = '<i class="bi bi-check-circle-fill"></i> Enviado';
                }
              })
              .catch(error => console.error('Error:', error));
    }
  </script>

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
        Panel de Notificaciones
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


    <!-- TABLA -->

    <div class="card card-dashboard">

      <div class="card-header bg-success text-white">
        <h5 class="mb-0">
          <i class="bi bi-send-fill"></i>
          Enviar Notificaciones
        </h5>
      </div>

      <div class="table-responsive">

        <table class="table table-hover align-middle mb-0">

          <thead>

          <tr>

            <th>Fecha/Hora</th>
            <th>Paciente</th>
            <th>WhatsApp</th>
            <th>Mensaje Pre-generado</th>
            <th class="text-center">Acción</th>

          </tr>

          </thead>

          <tbody>

          <% if (listaCitas.isEmpty()) { %>

          <tr>
            <td colspan="5" class="text-center text-muted py-4">
              No hay citas agendadas.
            </td>
          </tr>

          <% } else {
            for (Cita c : listaCitas) {
              String mensajeFormateado = plantillaDao.obtenerMensajeFormateado(c.getIdCita(), 1);
              String textoCodificado = URLEncoder.encode(mensajeFormateado, "UTF-8");

              String telefonoPaciente = "";
              String estadoNotificacion = "PENDIENTE";
              try {
                java.sql.Connection con = com.odontoweb.dao.Conexion.getConexion();
                java.sql.PreparedStatement ps = con.prepareStatement("SELECT telefono_whatsapp, estado_notificacion FROM cita c INNER JOIN paciente p ON c.id_paciente = p.id_paciente WHERE c.id_cita = ?");
                ps.setInt(1, c.getIdCita());
                java.sql.ResultSet rs = ps.executeQuery();
                if(rs.next()) {
                  telefonoPaciente = rs.getString("telefono_whatsapp");
                  estadoNotificacion = rs.getString("estado_notificacion");
                }
                rs.close(); ps.close(); con.close();
              } catch(Exception e){}

              String urlFinal = "https://api.whatsapp.com/send?phone=" + telefonoPaciente + "&text=" + textoCodificado;
          %>

          <tr>

            <td>
              <span class="fw-bold text-primary"><%= c.getFechaCita() %></span>
              <span class="text-muted ms-1"><%= c.getHoraCita().substring(0,5) %></span>
            </td>
            <td class="fw-semibold"><%= c.getNombrePaciente() %></td>
            <td>
                            <span class="badge bg-success-subtle text-success border border-success-subtle py-2 px-2">
                                <i class="bi bi-telephone"></i>
                                <%= telefonoPaciente %>
                            </span>
            </td>
            <td class="text-muted fst-italic text-truncate-custom"><%= mensajeFormateado %></td>
            <td class="text-center">
              <% if ("ENVIADO".equalsIgnoreCase(estadoNotificacion)) { %>
              <button class="btn btn-secondary btn-sm disabled" style="width: 110px;">
                <i class="bi bi-check-circle-fill"></i> Enviado
              </button>
              <% } else { %>
              <a href="<%= urlFinal %>" target="_blank" class="btn btn-success btn-sm fw-bold shadow-sm d-inline-flex align-items-center justify-content-center gap-1" style="width: 110px;" onclick="marcarEnviado(<%= c.getIdCita() %>, this)">
                <i class="bi bi-whatsapp"></i> Enviar
              </a>
              <% } %>
            </td>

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
