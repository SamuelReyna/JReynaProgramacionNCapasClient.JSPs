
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
        <div class="container cormorant-garamond">
            <div class="row align-items-center m-1">
                <!-- FORMULARIO -->
                <form method="POST" action="${pageContext.request.contextPath}/usuario" class="row">
                    <div class="col-2">
                        <h3 class="fst-italic fw-bold">Usuarios</h3>
                    </div>
                    <div class="col-2">
                        <div class="input-group flex-nowrap m-1">
                            <input type="text" class="form-control" name="NombreUsuario" value="${usuario.nombreUsuario}" placeholder="Nombre">
                        </div>
                    </div>
                    <div class="col-2">
                        <div class="input-group flex-nowrap m-1">
                            <input type="text" class="form-control" name="ApellidoPaterno" value="${usuario.apellidoPaterno}" placeholder="Apellido Paterno">
                        </div>
                    </div>
                    <div class="col-2">
                        <div class="input-group flex-nowrap m-1">
                            <input type="text" class="form-control" name="ApellidoMaterno" value="${usuario.apellidoMaterno}" placeholder="Apellido Materno">
                        </div>
                    </div>
                    <div class="col-2">
                        <select class="form-select flex-nowrap m-1" name="Rol.IdRol">
                            <option value="0" selected>Rol</option>
                            <c:forEach var="role" items="${Roles}">
                                <option value="${role.idRol}">${role.nombreRol}</option>
                            </c:forEach>
                        </select>
                    </div>
                </form>

                <!-- BOTONES -->
                <div class="col-2">
                    <button class="btn text-bg-secondary" type="submit">
                        <i class="bi bi-search"></i>
                    </button>
                    <a class="btn text-bg-success m-1">
                        <i class="bi bi-arrow-clockwise"></i>
                    </a>
                    <a href="<c:url value='/usuario/Form'/>" class="btn text-bg-primary m-1">
                        <i class="bi bi-plus-circle-fill"></i>
                    </a>
                </div>
            </div>

            <!-- TABLA -->
            <div class="row mt-3">
                <div class="table-responsive">
                    <table class="table table-light table-hover table-bordered align-middle text-center rounded shadow mb-2">
                        <thead class="table-dark">
                            <tr>
                                <th>Acciones</th>
                                <th>Estatus</th>
                                <th>Nombre</th>
                                <th>Username</th>
                                <th>Datos de contacto</th>
                                <th>Datos personales</th>
                                <th>Rol</th>
                                <th>Direcciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:if test="${not empty usuarios}">
                                <c:forEach var="usuario" items="${usuarios}">
                                    <tr>
                                        <td>
                                            <div class="d-flex justify-content-center gap-2">
                                                <a href="<c:url value='/usuario/Detalles/${usuario.idUser}'/>"
                                                   class="btn btn-warning btn-sm" title="Editar">
                                                    <i class="bi bi-pencil-fill"></i>
                                                </a>
                                                <button data-id="${usuario.idUser}"
                                                        class="btn text-bg-danger btnDeleteUsuario">
                                                    <i class="bi bi-trash-fill"></i>
                                                </button>
                                            </div>
                                        </td>
                                        <td>
                                            <div class="form-check form-switch">
                                                <input class="form-check-input togglestatus"
                                                       data-id="${usuario.idUser}"
                                                       <c:if test="${usuario.estatus == 1}">checked</c:if>
                                                           type="checkbox"/>                                                    
                                                </div>
                                            </td>
                                            <td class="text-center">
                                                <div class="d-flex flex-column align-items-center">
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

                                                <span>${usuario.nombreUsuario} ${usuario.apellidoPaterno} ${usuario.apellidoMaterno}</span>
                                            </div>
                                        </td>
                                        <td>${usuario.username}</td>
                                        <td>
                                            <p><strong>Email:</strong> ${usuario.email}</p>
                                            <p><strong>Tel.:</strong> ${usuario.telefono}</p>
                                            <p><strong>Cel.:</strong> ${usuario.celular}</p>
                                        </td>
                                        <td>
                                            <p><strong>CURP:</strong> ${usuario.curp}</p>
                                            <p><strong>Fecha Nac.:</strong> ${usuario.fechaNacimiento}</p>
                                            <p><strong>Sexo:</strong>
                                                <c:out value="${usuario.sexo == 'M' ? 'Masculino' : 'Femenino'}"/></p>
                                        </td>
                                        <td>${usuario.rol.nombre}</td>
                                        <td>
                                            <c:if test="${not empty usuario.direcciones}">
                                                <c:forEach var="direccion" items="${usuario.direcciones}">
                                                    <div class="mb-2 border-bottom pb-2">
                                                        <p><strong>Calle:</strong> ${direccion.calle}</p>
                                                        <p><strong>Num. Int:</strong> ${direccion.numeroInterior}</p>
                                                        <p><strong>Num. Ext:</strong> ${direccion.numeroExterior}</p>
                                                        <p><strong>Colonia:</strong> ${direccion.colonia.nombre}</p>
                                                        <p>
                                                            <strong>Ubicación:</strong>
                                                            ${direccion.colonia.municipio.nombre},
                                                            ${direccion.colonia.municipio.estado.nombre},
                                                            ${direccion.colonia.municipio.estado.pais.nombre}
                                                        </p>
                                                    </div>
                                                </c:forEach>
                                            </c:if>
                                            <c:if test="${empty usuario.direcciones}">
                                                <span class="text-muted">Sin direcciones registradas</span>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        <!-- Modal de confirmación -->
        <div class="modal fade" id="confirmModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Confirmar acción</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                    </div>
                    <div class="modal-body">
                        ¿Seguro que quieres actualizar el estatus de este usuario?
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" id="confirmCancel" data-bs-dismiss="modal">Cancelar</button>
                        <button type="button" class="btn btn-primary" id="confirmYes">Sí, actualizar</button>
                    </div>
                </div>
            </div>
        </div>
        <script>
            $(document).on('click', '.btnDeleteUsuario', function () {
                let id = $(this).data("id");
                console.log("boton presionado " + id);
                fetch("http://localhost:8080/api/usuario/" + id, {
                    method: "DELETE",
                    headers: {
                        "Content-Type": "application/json"
                    }
                }).then(res => {
                    if (res.status === 200) {
                        console.log("Eliminado con éxito");
                        $(this).closest("tr").remove();
                    } else {
                        console.error("Error al eliminar");
                    }
                }).catch(err => console.error("Error en fetch:", err));
            });

            let userIdToUpdate = null;
            let checkboxChanged = null;
            let prevState = false;

            // Cuando cambia el checkbox
            $(document).on('change', '.togglestatus', function () {
                userIdToUpdate = $(this).data("id");
                checkboxChanged = this;              // guardamos referencia al checkbox
                prevState = !this.checked;           // guardamos el estado anterior (inverso porque ya cambió)
                $('#confirmModal').modal('show');    // abrir modal
            });

            // Si confirma
            $('#confirmYes').on('click', function () {
                if (!userIdToUpdate)
                    return;

                $.ajax({
                    url: "http://localhost:8080/api/usuario/estatus/" + userIdToUpdate,
                    method: 'PATCH',
                    success: function (data, textStatus, xhr) {
                        if (xhr.status === 204) {
                            $('#alert-container').html(`
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        ✅ Estatus actualizado correctamente.
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                `);
                        }

                    },
                    error: function (xhr, status, error) {
                        $('#alert-container').html(`
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    ❌ Error en la solicitud: ${error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            `);
                        // Si falla, revertimos también
                        if (checkboxChanged)
                            checkboxChanged.checked = prevState;
                    }
                });

                $('#confirmModal').modal('hide');
                userIdToUpdate = null;
                checkboxChanged = null;
            });

            // Si cancela
            $('#confirmModal').on('hidden.bs.modal', function () {
                if (!confirmed && checkboxChanged) {
                    checkboxChanged.checked = prevState; // revertimos estado
                }
                // limpiar variables
                userIdToUpdate = null;
                checkboxChanged = null;
                prevState = false;
            });


        </script>


    </body>
</html>
