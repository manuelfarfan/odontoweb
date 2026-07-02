<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%
    // Si ya hay una sesión activa, saltamos directo al sistema
    if (session.getAttribute("usuarioLogueado") != null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Clínica Dental Beites - Tarija</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css" rel="stylesheet">
    <!-- Tipografías -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,300;0,9..144,500;0,9..144,600;1,9..144,400&family=Work+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>

        :root{
            --porcelain:#FAFAF8;
            --cloud:#F2F3F1;
            --pine:#0E3B2E;
            --pine-soft:#164A39;
            --brand:#198754;
            --mint:#DCEEE2;
            --ink:#1B211D;
            --gold:#C99A3D;
        }

        *{ box-sizing:border-box; }

        html{ scroll-behavior:smooth; }

        body{
            background:var(--porcelain);
            color:var(--ink);
            font-family:'Work Sans', sans-serif;
            overflow-x:hidden;
        }

        h1, h2, h3, .display-font{
            font-family:'Fraunces', serif;
        }

        .eyebrow{
            font-family:'Work Sans', sans-serif;
            font-weight:600;
            font-size:.75rem;
            letter-spacing:.14em;
            text-transform:uppercase;
            color:var(--brand);
        }

        /* MOLAR: elemento firma reutilizado como viñeta/divisor dental */
        .molar{
            width:14px;
            height:14px;
            display:inline-block;
            background:var(--brand);
            clip-path: path('M7 0C3.5 0 0 2.3 0 6.2c0 2.6 1.3 3.6 1.9 6.1.4 1.6.6 3 1.6 3.4.9.4 1.4-1.1 1.8-2.4.3-1 .6-1.7 1.7-1.7s1.4.7 1.7 1.7c.4 1.3.9 2.8 1.8 2.4 1-.4 1.2-1.8 1.6-3.4.6-2.5 1.9-3.5 1.9-6.1C14 2.3 10.5 0 7 0z');
        }

        /* NAVBAR */

        .navbar-clinica{
            background:rgba(14,59,46,.0);
            transition:.35s;
            padding:22px 0;
        }

        .navbar-clinica.scrolled{
            background:var(--pine);
            padding:12px 0;
            box-shadow:0 6px 24px rgba(0,0,0,.12);
        }

        .navbar-clinica .navbar-brand{
            display:flex;
            align-items:center;
            gap:12px;
            font-family:'Fraunces', serif;
            font-weight:600;
            font-size:1.15rem;
            color:white;
        }

        .navbar-clinica .navbar-brand span{
            color:var(--mint);
            font-weight:300;
            font-style:italic;
        }

        .logo-chip{
            background:white;
            border-radius:12px;
            padding:6px 10px;
            display:flex;
            align-items:center;
            box-shadow:0 4px 14px rgba(0,0,0,.12);
        }

        .logo-chip img{
            height:34px;
            width:auto;
            display:block;
            border-radius:6px;
        }

        .navbar-clinica .nav-link{
            color:rgba(255,255,255,.8);
            font-weight:500;
            margin:0 10px;
        }

        .navbar-clinica .nav-link:hover{
            color:white;
        }

        .btn-acceso{
            background:var(--brand);
            border:none;
            color:white;
            font-weight:600;
            padding:9px 22px;
            border-radius:30px;
            transition:.25s;
        }

        .btn-acceso:hover{
            background:#146c43;
            color:white;
            transform:translateY(-1px);
        }

        /* HERO */

        .hero{
            background:var(--pine);
            background-image:radial-gradient(circle at 85% 15%, var(--pine-soft) 0%, var(--pine) 55%);
            color:white;
            padding:170px 0 110px 0;
            position:relative;
            overflow:hidden;
        }

        .hero .eyebrow{ color:var(--mint); }

        .hero h1{
            font-size:3.2rem;
            font-weight:500;
            line-height:1.1;
            max-width:640px;
        }

        .hero h1 em{
            font-style:italic;
            font-weight:300;
            color:var(--mint);
        }

        .hero p.lead{
            color:rgba(255,255,255,.78);
            max-width:520px;
            font-size:1.1rem;
        }

        .hero-teeth{
            position:absolute;
            right:-60px;
            top:0;
            height:100%;
            opacity:.5;
        }

        .btn-hero-primary{
            background:var(--brand);
            border:none;
            color:white;
            font-weight:600;
            padding:13px 28px;
            border-radius:30px;
        }

        .btn-hero-primary:hover{ background:#146c43; color:white; }

        .btn-hero-secondary{
            background:transparent;
            border:1px solid rgba(255,255,255,.4);
            color:white;
            font-weight:600;
            padding:13px 28px;
            border-radius:30px;
        }

        .btn-hero-secondary:hover{
            border-color:white;
            background:rgba(255,255,255,.08);
            color:white;
        }

        .hero-stats{
            border-top:1px solid rgba(255,255,255,.15);
            margin-top:60px;
            padding-top:30px;
        }

        .hero-stats .num{
            font-family:'Fraunces', serif;
            font-size:2rem;
            color:var(--mint);
        }

        .hero-stats small{
            color:rgba(255,255,255,.6);
            text-transform:uppercase;
            letter-spacing:.08em;
            font-size:.72rem;
        }

        /* DIVISOR DENTAL */

        .divisor-dental{
            display:block;
            width:100%;
            line-height:0;
        }

        /* SECCIONES */

        section{ padding:90px 0; }

        .section-title{
            font-size:2.1rem;
            font-weight:500;
            max-width:560px;
        }

        .section-title em{
            font-style:italic;
            font-weight:300;
            color:var(--brand);
        }

        /* NOSOTROS */

        .card-valor{
            background:white;
            border-radius:18px;
            padding:30px 26px;
            height:100%;
            border:1px solid #EDEEEC;
            box-shadow:0 2px 10px rgba(14,59,46,.04);
        }

        .card-valor .molar-icon{
            width:46px;
            height:46px;
            border-radius:12px;
            background:var(--cloud);
            display:flex;
            align-items:center;
            justify-content:center;
            color:var(--brand);
            font-size:22px;
            margin-bottom:16px;
        }

        /* SERVICIOS */

        .servicios{ background:var(--cloud); }

        .card-servicio{
            background:white;
            border-radius:0 0 18px 18px;
            padding:30px 24px 26px 24px;
            height:100%;
            position:relative;
            border:1px solid #E7ECE9;
            transition:.25s;
        }

        .card-servicio:hover{
            transform:translateY(-6px);
            box-shadow:0 16px 30px rgba(14,59,46,.1);
        }

        /* muesca superior estilo molar, motivo firma de la clínica */
        .card-servicio::before{
            content:"";
            position:absolute;
            top:-14px;
            left:24px;
            width:34px;
            height:28px;
            background:var(--brand);
            clip-path:path('M17 0C7 0 0 6 0 15c0 6.5 3.2 9 4.7 15.3 1 4 1.5 7.5 4 8.5 2.2 1 3.4-2.8 4.5-6 .8-2.5 1.5-4.3 3.8-4.3s3 1.8 3.8 4.3c1.1 3.2 2.3 7 4.5 6 2.5-1 3-4.5 4-8.5C30.8 24 34 21.5 34 15 34 6 27 0 17 0z');
        }

        .card-servicio i{
            font-size:26px;
            color:var(--brand);
            margin-top:14px;
            display:block;
        }

        .card-servicio h5{
            font-family:'Fraunces', serif;
            margin-top:12px;
        }

        .card-servicio p{
            color:#5b655e;
            font-size:.92rem;
            margin-bottom:0;
        }

        /* NOTICIAS */

        .card-noticia{
            border-radius:18px;
            overflow:hidden;
            border:1px solid #E7ECE9;
            height:100%;
            background:white;
        }

        .noticia-img{
            height:170px;
            position:relative;
            overflow:hidden;
        }

        .noticia-img img{
            width:100%;
            height:100%;
            object-fit:cover;
            display:block;
        }

        .noticia-img::after{
            content:"";
            position:absolute;
            inset:0;
            background:linear-gradient(to top, rgba(14,59,46,.55) 0%, rgba(14,59,46,0) 55%);
        }

        .noticia-fecha{
            position:absolute;
            bottom:12px;
            left:16px;
            z-index:2;
            background:white;
            color:var(--pine);
            font-size:.7rem;
            font-weight:700;
            letter-spacing:.06em;
            text-transform:uppercase;
            padding:5px 12px;
            border-radius:20px;
        }

        .card-noticia .cuerpo{ padding:22px; }

        .card-noticia h5{
            font-family:'Fraunces', serif;
            font-size:1.15rem;
        }

        .card-noticia p{
            color:#5b655e;
            font-size:.92rem;
        }

        .link-leer{
            color:var(--brand);
            font-weight:600;
            font-size:.85rem;
            text-decoration:none;
        }

        .link-leer:hover{ color:var(--pine); }

        /* CONTACTO */

        .contacto{
            background:var(--pine);
            color:white;
        }

        .contacto .eyebrow{ color:var(--mint); }

        .info-contacto li{
            display:flex;
            gap:14px;
            margin-bottom:20px;
            color:rgba(255,255,255,.85);
        }

        .info-contacto i{
            color:var(--mint);
            font-size:1.2rem;
            margin-top:2px;
        }

        .mapa-frame{
            border-radius:16px;
            overflow:hidden;
            border:1px solid rgba(255,255,255,.15);
        }

        /* FOOTER */

        footer{
            background:#0A2A20;
            color:rgba(255,255,255,.55);
            padding:26px 0;
            font-size:.85rem;
        }

        footer a{ color:rgba(255,255,255,.75); text-decoration:none; }

        /* MODAL LOGIN */

        .modal-login .modal-content{
            border:none;
            border-radius:18px;
            overflow:hidden;
        }

        .modal-login .modal-header{
            background:var(--pine);
            color:white;
            border:none;
            padding:26px 30px 20px 30px;
        }

        .modal-login .modal-header .btn-close{ filter:invert(1); }

        .modal-login .modal-body{ padding:30px; }

        .modal-login .eyebrow{ color:var(--mint); }

        .btn-ingresar{
            background:var(--brand);
            border-color:var(--brand);
            font-weight:600;
            border-radius:10px;
        }

        .btn-ingresar:hover{
            background:#146c43;
            border-color:#146c43;
        }

        @media (max-width:768px){
            .hero{ padding:150px 0 80px 0; text-align:center; }
            .hero h1{ max-width:100%; font-size:2.4rem; }
            .hero p.lead{ max-width:100%; margin-left:auto; margin-right:auto; }
            .hero-teeth{ display:none; }
        }

    </style>
</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg navbar-clinica fixed-top" id="navPrincipal">
    <div class="container">

        <a class="navbar-brand" href="#inicio">
            <span class="logo-chip">
                <img src="imagenes/logo.jpeg" alt="Clínica Dental Beites">
            </span>
            <span class="d-none d-sm-inline">BEITES<span>.dental</span></span>
        </a>

        <button class="navbar-toggler bg-white" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse justify-content-end" id="navMenu">
            <ul class="navbar-nav align-items-lg-center gap-lg-2">
                <li class="nav-item"><a class="nav-link" href="#nosotros">Nosotros</a></li>
                <li class="nav-item"><a class="nav-link" href="#servicios">Servicios</a></li>
                <li class="nav-item"><a class="nav-link" href="#noticias">Noticias</a></li>
                <li class="nav-item"><a class="nav-link" href="#contacto">Contacto</a></li>
                <li class="nav-item ms-lg-2 mt-2 mt-lg-0">
                    <button class="btn btn-acceso" data-bs-toggle="modal" data-bs-target="#modalLogin">
                        <i class="bi bi-box-arrow-in-right"></i> Acceder al Sistema
                    </button>
                </li>
            </ul>
        </div>

    </div>
</nav>

<!-- HERO -->

<header class="hero" id="inicio">

    <svg class="hero-teeth" width="360" viewBox="0 0 200 500" xmlns="http://www.w3.org/2000/svg">
        <g fill="white" opacity="0.06">
            <path d="M100 0C40 0 0 40 0 100c0 45 20 62 30 105 8 28 12 52 30 58 16 6 24-20 32-42 6-16 10-28 8-28s2 12 8 28c8 22 16 48 32 42 18-6 22-30 30-58 10-43 30-60 30-105C200 40 160 0 100 0z"/>
        </g>
    </svg>

    <div class="container position-relative">

        <div class="row align-items-center">
            <div class="col-lg-8">

                <p class="eyebrow mb-3"><span class="molar"></span>&nbsp; Clínica Dental Beites · Tarija, Bolivia</p>

                <h1 class="mb-4">Cuidamos tu sonrisa <em>como si fuera la nuestra</em></h1>

                <p class="lead mb-4">
                    Odontología integral para toda la familia: desde controles de rutina hasta tratamientos
                    especializados, con un equipo que combina experiencia clínica y trato cercano.
                </p>

                <div class="d-flex flex-wrap gap-3">
                    <a href="https://wa.me/59169327778" target="_blank" class="btn btn-hero-primary">
                        <i class="bi bi-whatsapp"></i> Agenda tu cita
                    </a>
                    <a href="#nosotros" class="btn btn-hero-secondary">
                        Conócenos
                    </a>
                </div>

                <div class="row hero-stats">
                    <div class="col-4">
                        <div class="num">15+</div>
                        <small>Años de experiencia</small>
                    </div>
                    <div class="col-4">
                        <div class="num">4.9</div>
                        <small>Valoración de pacientes</small>
                    </div>
                    <div class="col-4">
                        <div class="num">6</div>
                        <small>Especialidades</small>
                    </div>
                </div>

            </div>
        </div>

    </div>

</header>

<!-- NOSOTROS -->

<section id="nosotros">
    <div class="container">

        <p class="eyebrow mb-2"><span class="molar"></span>&nbsp; Nosotros</p>
        <h2 class="section-title mb-5">Un equipo dedicado a tu <em>salud bucal</em>, en cada etapa de tu vida</h2>

        <div class="row g-4">

            <div class="col-md-4">
                <div class="card-valor">
                    <div class="molar-icon"><i class="bi bi-heart-pulse"></i></div>
                    <h5 class="display-font">Trato cercano</h5>
                    <p class="text-muted mb-0">Cada paciente recibe una atención personalizada, explicando cada paso del tratamiento con claridad.</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card-valor">
                    <div class="molar-icon"><i class="bi bi-award"></i></div>
                    <h5 class="display-font">Equipo especializado</h5>
                    <p class="text-muted mb-0">Odontólogos con distintas especialidades trabajando bajo un mismo techo para tu comodidad.</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card-valor">
                    <div class="molar-icon"><i class="bi bi-shield-check"></i></div>
                    <h5 class="display-font">Bioseguridad</h5>
                    <p class="text-muted mb-0">Protocolos estrictos de esterilización e higiene en cada consulta y procedimiento.</p>
                </div>
            </div>

        </div>

    </div>
</section>

<!-- SERVICIOS -->

<section id="servicios" class="servicios">
    <div class="container">

        <p class="eyebrow mb-2"><span class="molar"></span>&nbsp; Servicios</p>
        <h2 class="section-title mb-5">Tratamientos pensados para <em>cada necesidad</em></h2>

        <div class="row g-4">

            <div class="col-sm-6 col-lg-4">
                <div class="card-servicio">
                    <i class="bi bi-emoji-smile"></i>
                    <h5>Odontología General</h5>
                    <p>Limpiezas, resinas y controles preventivos para mantener tu boca sana.</p>
                </div>
            </div>

            <div class="col-sm-6 col-lg-4">
                <div class="card-servicio">
                    <i class="bi bi-magnet"></i>
                    <h5>Ortodoncia</h5>
                    <p>Brackets y alineadores para corregir la posición de tus dientes.</p>
                </div>
            </div>

            <div class="col-sm-6 col-lg-4">
                <div class="card-servicio">
                    <i class="bi bi-droplet-half"></i>
                    <h5>Endodoncia</h5>
                    <p>Tratamientos de conducto realizados con tecnología de precisión.</p>
                </div>
            </div>

            <div class="col-sm-6 col-lg-4">
                <div class="card-servicio">
                    <i class="bi bi-stars"></i>
                    <h5>Estética Dental</h5>
                    <p>Blanqueamientos y carillas para la sonrisa que siempre quisiste.</p>
                </div>
            </div>

            <div class="col-sm-6 col-lg-4">
                <div class="card-servicio">
                    <i class="bi bi-emoji-laughing"></i>
                    <h5>Odontopediatría</h5>
                    <p>Atención especializada y amigable para los más pequeños del hogar.</p>
                </div>
            </div>

            <div class="col-sm-6 col-lg-4">
                <div class="card-servicio">
                    <i class="bi bi-lightning-charge"></i>
                    <h5>Urgencias Dentales</h5>
                    <p>Atención rápida ante dolor agudo, fracturas o traumatismos.</p>
                </div>
            </div>

        </div>

    </div>
</section>

<!-- NOTICIAS -->

<section id="noticias">
    <div class="container">

        <p class="eyebrow mb-2"><span class="molar"></span>&nbsp; Noticias</p>
        <h2 class="section-title mb-5">Lo último en <em>Clínica Dental Beites</em></h2>

        <div class="row g-4">

            <div class="col-md-4">
                <div class="card-noticia">
                    <div class="noticia-img">
                        <img src="imagenes/noticia1.jpg" alt="Campaña de revisión gratuita">
                        <span class="noticia-fecha">01 Jul 2026</span>
                    </div>
                    <div class="cuerpo">
                        <h5>Campaña de revisión gratuita durante julio</h5>
                        <p>Diagnóstico y evaluación bucal sin costo para nuevos pacientes que agenden este mes.</p>
                        <a href="#contacto" class="link-leer">Quiero mi cita <i class="bi bi-arrow-right"></i></a>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card-noticia">
                    <div class="noticia-img">
                        <img src="imagenes/noticia2.jpg" alt="Nuevo horario de atención">
                        <span class="noticia-fecha">22 Jun 2026</span>
                    </div>
                    <div class="cuerpo">
                        <h5>Ampliamos nuestro horario de atención</h5>
                        <p>Ahora atendemos también los sábados por la mañana para adaptarnos a tu tiempo.</p>
                        <a href="#contacto" class="link-leer">Ver horarios <i class="bi bi-arrow-right"></i></a>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card-noticia">
                    <div class="noticia-img">
                        <img src="imagenes/noticia3.jpg" alt="Recordatorios de citas por WhatsApp">
                        <span class="noticia-fecha">10 Jun 2026</span>
                    </div>
                    <div class="cuerpo">
                        <h5>Recordatorios de citas ahora por WhatsApp</h5>
                        <p>Implementamos notificaciones automáticas para que nunca olvides tu próximo control.</p>
                        <a href="#contacto" class="link-leer">Más información <i class="bi bi-arrow-right"></i></a>
                    </div>
                </div>
            </div>

        </div>

    </div>
</section>

<!-- CONTACTO -->

<section id="contacto" class="contacto">
    <div class="container">

        <div class="row g-5 align-items-start">

            <div class="col-lg-5">

                <p class="eyebrow mb-2"><span class="molar"></span>&nbsp; Contacto</p>
                <h2 class="section-title mb-4">Visítanos o escríbenos</h2>

                <ul class="list-unstyled info-contacto">
                    <li>
                        <i class="bi bi-geo-alt-fill"></i>
                        <span>B/ la loma Av.Cochabamba y Corazon de Jesus, Tarija - Bolivia</span>
                    </li>
                    <li>
                        <i class="bi bi-whatsapp"></i>
                        <span>+591 69327778</span>
                    </li>
                    <li>
                        <i class="bi bi-envelope-fill"></i>
                        <span>contacto@clinicabeites.com</span>
                    </li>
                    <li>
                        <i class="bi bi-clock-fill"></i>
                        <span>Lun. a Vie. 8:00 - 19:00 · Sáb. 8:30 - 12:30</span>
                    </li>
                </ul>

                <a href="https://wa.me/59100000000" target="_blank" class="btn btn-hero-primary">
                    <i class="bi bi-whatsapp"></i> Escríbenos por WhatsApp
                </a>

            </div>


            <div class="col-lg-7">
                <div class="mapa-frame">
                    <iframe
                            src="https://www.google.com/maps?q=-21.526336,-64.736209&z=17&output=embed"
                            width="100%" height="360" style="border:0;" allowfullscreen=""
                            loading="lazy" referrerpolicy="no-referrer-when-downgrade">
                    </iframe>
                </div>
            </div>

        </div>

    </div>
</section>

<!-- FOOTER -->

<footer>
    <div class="container d-flex flex-column flex-md-row justify-content-between align-items-center gap-2">
        <span>© 2026 Clínica Dental Beites · Tarija, Bolivia</span>
        <span>Sistema de gestión <a href="#" data-bs-toggle="modal" data-bs-target="#modalLogin">OdontoWeb</a></span>
    </div>
</footer>

<!-- MODAL LOGIN -->

<div class="modal fade modal-login" id="modalLogin" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">

            <div class="modal-header">
                <div>
                    <p class="eyebrow mb-1">Portal interno</p>
                    <h5 class="modal-title display-font mb-0">Acceso al sistema</h5>
                </div>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
            </div>

            <div class="modal-body">

                <%-- Mensaje de error proveniente del Servlet --%>
                <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger d-flex align-items-center py-2" role="alert">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i>
                    <%= request.getAttribute("error") %>
                </div>
                <% } %>

                <p class="text-muted small mb-4">
                    Exclusivo para personal de la clínica. Ingresa tus credenciales para entrar al sistema de gestión.
                </p>

                <form action="LoginController" method="post">

                    <div class="mb-3">
                        <label for="usuario" class="form-label fw-semibold text-secondary">Usuario</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light"><i class="bi bi-person-fill"></i></span>
                            <input type="text" id="usuario" class="form-control" name="txtUsuario" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label for="clave" class="form-label fw-semibold text-secondary">Contraseña</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light"><i class="bi bi-lock-fill"></i></span>
                            <input type="password" id="clave" class="form-control" name="txtClave" required>
                        </div>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-ingresar text-white">
                            <i class="bi bi-box-arrow-in-right"></i>
                            Ingresar
                        </button>
                    </div>

                </form>

            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

<script>

    // Navbar sólido al hacer scroll
    window.addEventListener('scroll', function () {
        document.getElementById('navPrincipal').classList.toggle('scrolled', window.scrollY > 40);
    });

    <% if (request.getAttribute("error") != null) { %>
    // Si el servlet devolvió un error de login, abrimos el modal automáticamente
    window.addEventListener('DOMContentLoaded', function () {
        new bootstrap.Modal(document.getElementById('modalLogin')).show();
    });
    <% } %>

</script>

</body>
</html>

