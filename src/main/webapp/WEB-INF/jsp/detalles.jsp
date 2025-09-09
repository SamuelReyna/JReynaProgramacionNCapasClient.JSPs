
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
    <head>
        <title>Inicio</title>
        <script
            src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
            crossorigin="anonymous"
        ></script>
        <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
            rel="stylesheet"
            integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
            crossorigin="anonymous"
            />
        <link
            rel="stylesheet"
            href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css"
            />
        <link rel="stylesheet" 
              href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.9.0/css/bootstrap-datepicker.min.css"/>
        <script
            src="https://code.jquery.com/jquery-3.7.1.js"
            integrity="sha256-eKhayi8LEQwp4NKxN+CfCh+3qOVUtJn3QNZ0TciWLP4="
            crossorigin="anonymous"
        ></script>
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
        <link
            href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;1,300&family=Nunito+Sans:ital,opsz,wght@0,6..12,200..1000;1,6..12,200..1000&display=swap"
            rel="stylesheet"
            />
        <link rel="stylesheet" href="style.css" type="text/css" />

        <style>
            .cormorant-garamond {
                font-family: "Cormorant Garamond", serif;
                font-optical-sizing: auto;
                font-weight: 300;
                font-style: normal;
            }
            .nunito-sans {
                font-family: "Nunito Sans", sans-serif;
                font-optical-sizing: auto;
                font-weight: 300;
                font-style: normal;
                font-variation-settings: "wdth" 100, "YTLC" 500;
            }
            /* Links */
            .navbar-nav .nav-link {
                font-weight: 500;
                transition: color 0.2s ease-in-out;
            }

            /* Hover con un gris elegante */
            .navbar-nav .nav-link:hover {
                color: #007bff !important; /* azul suave */
            }

            /* Dropdown minimalista */
            .dropdown-menu {
                border-radius: 0.4rem;
                font-size: 0.9rem;
            }

        </style>
    </head>
    <body>
        <header>
            <nav class="navbar navbar-expand-lg navbar-light border-bottom shadow-sm" style="background-color: #ffffff;">



                <div class="collapse navbar-collapse" id="navbarMinimal">
                    <ul class="navbar-nav ml-auto">
                        <li class="nav-item">
                            <a class="nav-link text-dark" href="/usuario">
                                <i class="bi bi-house"></i> </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-dark" href="/usuario/cargamasiva">Carga Masiva</a>
                        </li>

                    </ul>
                </div>
            </nav>
        </header>
        <div class="container  ">
            <div class="row">
                <div class="col-1 mt-3">
                    <a class="btn btn-success " href="/usuario">
                        <i class="bi bi-arrow-return-left"></i>
                    </a>
                </div>
                <div class="col-3 mt-3">
                    <h1 class="fst-italic"> Detalles </h1>
                </div>
                <div class="col-2"></div>

                <div class="col-4 mt-3">
                    <div class="input-group flex-nowrap m-1">
                        <span class="input-group-text" id="addon-wrapping">
                            <i class="bi bi-search"></i>
                        </span>
                        <input type="text" class="form-control" placeholder="Buscar" aria-label="buscar" aria-describedby="addon-wrapping">
                    </div>
                </div>
                <div class="col-2 mt-3">
                    <button class="btn text-bg-success m-1" type="button" >
                        <i class="bi bi-arrow-clockwise"></i>
                    </button>
                    <a 
                        href="<c:url value='/usuario/Form?IdUsuario=${usuario.idUser}'/>"
                        class="btn text-bg-primary m-1"
                        >
                        <i class="bi bi-plus-circle-fill"></i>
                    </a>
                </div>


            </div>


            <div class="row ">
                <div class="col-xl-4 col-12 mt-2">
                    <div class="card shadow mb-2">
                        <!-- Editar usuario boton -->
                        <a 
                            href="<c:url value='/usuario/Form?IdUsuario=${usuario.idUser}&IdDireccion=-1'/>"
                            class="btn  m-1"
                            >
                            <i class="bi bi-pencil-square"></i>    
                        </a>
                        <div class="card-body text-center">

                            <c:choose>
                                <c:when test="${not empty usuario.img}">
                                    <img src="data:image/jpeg;base64,${usuario.img}"
                                         class="rounded-circle img-fluid mb-2"
                                         style="width: 120px; height: 120px; object-fit: cover;"
                                         alt="Foto de perfil">
                                </c:when>
                                <c:otherwise>
                                    <img src="https://www.pngmart.com/files/23/Profile-PNG-Photo.png"
                                         class="rounded-circle img-fluid mb-2"
                                         style="width: 120px; height: 120px; object-fit: cover;"
                                         alt="Foto de perfil">
                                </c:otherwise>
                            </c:choose>

                            <h5 class="card-title fw-bold mb-1">
                                ${usuario.nombreUsuario} ${usuario.apellidoPaterno} ${usuario.apellidoMaterno}
                            </h5>
                            <p class="text-muted mb-2">
                                <strong>Username:</strong> <span>${usuario.username}</span>
                            </p>
                            <p class="text-muted mb-3">
                                <strong>Rol:</strong> <span>${usuario.rol.nombre}</span>
                            </p>

                            <h6 class="text-primary fw-bold mt-4">Información de Contacto</h6>
                            <ul class="list-group list-group-flush text-start mb-3">
                                <li class="list-group-item">
                                    <strong>Email:</strong> <span>${usuario.email}</span>
                                </li>
                                <li class="list-group-item">
                                    <strong>Tel.:</strong> <span>${usuario.telefono}</span>
                                </li>
                                <li class="list-group-item">
                                    <strong>Cel.:</strong> <span>${usuario.celular}</span>
                                </li>
                            </ul>

                            <h6 class="text-primary fw-bold">Información Personal</h6>
                            <ul class="list-group list-group-flush text-start">
                                <li class="list-group-item">
                                    <strong>CURP:</strong> <span class="text-uppercase   nunito-sans">${usuario.curp}</span>
                                </li>
                                <li class="list-group-item">
                                    <strong>Fecha de Nacimiento:</strong> <span>${usuario.fechaNacimiento}</span>
                                </li>
                                <li class="list-group-item">
                                    <strong>Sexo:</strong>
                                    <span>
                                        <c:out value="${usuario.sexo == 'M' ? 'Masculino' : 'Femenino'}"/>
                                    </span>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>

                <div class=" col-xl-8  col-12 col-sm-12 col-md-12 mt-2">
                    <div class="table-responsive text-center   ">
                        <table class="table table-light table-hover rounded shadow mb-2">
                            <thead class="table-dark">
                            <th scope="col">Acciones</th>
                            <th scope="col">Calle</th>
                            <th scope="col">Número Interior</th>
                            <th scope="col">Número Exterior</th>
                            <th scope="col">Colonia</th>
                            <th scope="col">Codigo Postal</th>
                            <th scope="col">Municipio</th>
                            <th scope="col">Estado</th>
                            <th scope="col">Pais</th>
                            </thead>

                            <tbody>


                                <c:if test="${not empty usuario.direcciones}">
                                    <c:forEach var="direccion" items="${usuario.direcciones}">
                                        <tr>
                                            <td>
                                                <div class="row">
                                                    <div class="d-flex justify-content-center gap-2">
                                                        <!-- Editar direccion boton -->

                                                        <button   data-id="${direccion.idDireccion}"
                                                                  class="btn text-bg-danger btnDeleteDireccion">
                                                            <i class="bi bi-trash-fill"></i>
                                                        </button>
                                                        <a   href="<c:url value='/usuario/Form?IdUsuario=${usuario.idUser}&IdDireccion=${direccion.idDireccion}'/>"
                                                             class="btn text-bg-warning">
                                                            <i class="bi bi-pencil-fill"></i>
                                                        </a>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>${direccion.calle} </td>
                                            <td>${direccion.numeroExterior}</td>
                                            <td>${direccion.numeroInterior} </td>
                                            <td>${direccion.colonia.nombre} </td>
                                            <td>${direccion.colonia.codigoPostal}</td>
                                            <td>${direccion.colonia.municipio.nombre}</td>
                                            <td>${direccion.colonia.municipio.estado.nombre}</td>
                                            <td>${direccion.colonia.municipio.estado.pais.nombre} </td> 
                                        </tr>

                                    </c:forEach>
                                </c:if>

                                <c:if test="${empty usuario.direcciones}">
                                    <tr>
                                        <td colspan="9" class="">Sin Direcciones registradas...</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>


        <script type="text/javascript">
            $(document).on('click', '.btnDeleteDireccion', function () {
                let id = $(this).data("id");
                console.log("boton presionado " + id);
                fetch("http://localhost:8080/api/direccion/" + id, {
                    headers: {
                        "Content-Type": "application/json"
                    },
                    method: "DELETE"
                }).then(res => {
                    if (res.status === 200) {
                        console.log("Eliminado con éxito");
                        $(this).closest("tr").remove();
                    } else {
                        console.error("Error al eliminar");
                    }
                }).catch(err => console.error("Error en fetch:", err));
            });
        </script>
    </body>

</html>
