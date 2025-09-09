
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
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
        
        <div class="container m-4 cormorant-garamond">
            <div class="row">
                <form:form method="POST" modelAttribute="usuario" 
                           action="${pageContext.request.contextPath}/usuario/add"
                           enctype="multipart/form-data"
                           class="needs-validation g-3">

                    <!-- Hidden -->
                    <form:hidden path="idUser" id="idUser"/>
                    <form:hidden path="direcciones[0].idDireccion" id="idDireccion"/>


                    <!-- Títulos -->
                    <c:if test="${usuario.idUser == 0 && usuario.direcciones[0].idDireccion == 0}">
                        <h5 class="mt-3 mb-3">Registrar Usuario</h5>
                    </c:if>
                    <c:if test="${usuario.idUser != 0 && usuario.direcciones[0].idDireccion == -1}">
                        <h5 class="mt-3 mb-3">Editar Usuario</h5>
                    </c:if>

                    <!-- Imagen -->
                    <div class="col-6">
                        <div class="custom-file" id="group-file-input">
                            <input type="file" name="imagenFile" class="custom-file-input" id="fileInput"/>
                            <label class="custom-file-label" for="imagenFile">Choose file</label>
                        </div>
                    </div>
                    <c:if test="${usuario.idUser == 0  ||(usuario.idUser > 0 && usuario.direcciones[0].idDireccion == -1)}">

                        <!-- Usuario -->
                        <div class="col-6">
                            <label class="form-label" for="username">Usuario</label>
                            <div class="input-group">
                                <span class="input-group-text">@</span>
                                <form:input path="username" cssClass="form-control" id="username" placeholder="Username"/>
                            </div>
                        </div>

                        <!-- Nombre -->
                        <div class="col-md-6">
                            <label class="form-label" for="nombre">Nombre(s)</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-file-person"></i></span>
                                    <form:input path="nombreUsuario" cssClass="form-control" id="nombre" placeholder="Nombre(s)"/>
                            </div>
                            <form:errors path="nombreUsuario" cssClass="err-msg text-danger small"/>
                        </div>

                        <!-- Apellidos -->
                        <div class="col-md-3">
                            <label class="form-label" for="apellidoPaterno">Apellido Paterno</label>
                            <form:input path="apellidoPaterno" cssClass="form-control" id="apellidoPaterno" placeholder="Apellido Paterno"/>
                            <form:errors path="apellidoPaterno" cssClass="err-msg text-danger small"/>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label" for="apellidoMaterno">Apellido Materno</label>
                            <form:input path="apellidoMaterno" cssClass="form-control" id="apellidoMaterno" placeholder="Apellido Materno"/>
                            <form:errors path="apellidoMaterno" cssClass="err-msg text-danger small"/>
                        </div>

                        <!-- Contraseñas -->
                        <div class="col-md-6">
                            <label class="form-label" for="password">Contraseña</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-key-fill"></i></span>
                                    <form:password path="password" cssClass="form-control" id="password" placeholder="Contraseña"/>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="confirmPassword">Confirmar contraseña</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-key-fill"></i></span>
                                <input type="password" class="form-control" id="confirmPassword" placeholder="Confirmar contraseña"/>
                            </div>
                        </div>

                        <!-- Teléfonos -->
                        <div class="col-md-6">
                            <label class="form-label" for="telefono">Teléfono</label>
                            <form:input path="telefono" cssClass="form-control" id="telefono" placeholder="Teléfono"/>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="celular">Celular</label>
                            <form:input path="celular" cssClass="form-control" id="celular" placeholder="Celular"/>
                        </div>

                        <!-- Email -->
                        <div class="col-12">
                            <label class="form-label" for="email">Email</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-envelope-at-fill"></i></span>
                                    <form:input path="email" type="email" cssClass="form-control" id="email" placeholder="Email"/>
                            </div>
                            <form:errors path="email" cssClass="err-msg text-danger small"/>
                        </div>

                        <!-- Fecha y Sexo -->
                        <div class="col-md-6">
                            <label class="form-label" for="fechaNacimiento">Fecha de Nacimiento</label>
                            <form:input path="fechaNacimiento" type="date" cssClass="form-control" id="fechaNacimiento"/>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Sexo</label>
                            <div class="btn-group w-100" role="group">
                                <form:radiobutton path="sexo" value="M" id="masculino"/>
                                <label class="btn btn-outline-secondary" for="masculino">Masculino</label>
                                <form:radiobutton path="sexo" value="F" id="femenino"/>
                                <label class="btn btn-outline-secondary" for="femenino">Femenino</label>
                            </div>
                        </div>

                        <!-- CURP -->
                        <div class="col-md-6">
                            <label class="form-label" for="curp">CURP</label>
                            <form:input path="curp" cssClass="form-control" id="curp" placeholder="CURP"/>
                        </div>

                        <!-- Rol -->
                        <div class="col-md-6">
                            <label class="form-label" for="rol">Rol</label>
                            <form:select path="rol.idRol" cssClass="form-select" id="rol">
                                <form:option value="0" label="Rol"/>
                                <form:options items="${roles}" itemValue="idRol" itemLabel="nombre"/>
                            </form:select>
                        </div>
                    </c:if>

                    <!-- ================= DIRECCIÓN ================= -->
                    <c:if test="${(usuario.idUser == 0 && usuario.direcciones[0].idDireccion ==0) || (usuario.idUser != 0 && usuario.direcciones[0].idDireccion >=0) }">  
                        <h5 class="mt-3 mb-3">
                            <c:choose>
                                <c:when test="${usuario.direcciones[0].idDireccion == 0}">Registrar dirección</c:when>
                                <c:otherwise>Editar dirección</c:otherwise>
                            </c:choose>
                        </h5>

                        <div class="col-12">
                            <label class="form-label">Calle</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-house-door-fill"></i></span>
                                    <form:input path="direcciones[0].calle" cssClass="form-control" placeholder="Calle"/>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Num. Ext.</label>
                            <form:input path="direcciones[0].numeroExterior" cssClass="form-control" placeholder="Num. Ext."/>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Num. Int. (Opcional)</label>
                            <form:input path="direcciones[0].numeroInterior" cssClass="form-control" placeholder="Num. Int."/>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">País</label>
                            <form:select path="direcciones[0].colonia.municipio.estado.pais.idPais" cssClass="form-select" id="pais">
                                <form:option value="0" label="País"/>
                                <form:options items="${paises}" itemValue="idPais" itemLabel="nombre"/>
                            </form:select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Estado</label>
                            <form:select path="direcciones[0].colonia.municipio.estado.idEstado" cssClass="form-select" id="estado">
                                <form:option value="0" label="Estado"/>
                                <form:options items="${estados}" itemValue="idEstado" itemLabel="nombre"/>
                            </form:select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Municipio</label>
                            <form:select path="direcciones[0].colonia.municipio.idMunicipio" cssClass="form-select" id="municipio">
                                <form:option value="0" label="Municipio"/>
                                <form:options items="${municipios}" itemValue="idMunicipio" itemLabel="nombre"/>
                            </form:select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Colonia</label>
                            <form:select path="direcciones[0].colonia.idColonia" cssClass="form-select" id="colonia">
                                <form:option value="0" label="Colonia"/>
                                <form:options items="${colonias}" itemValue="idColonia" itemLabel="nombre"/>
                            </form:select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Código Postal</label>
                            <form:input path="direcciones[0].colonia.codigoPostal" cssClass="form-control" id="cp" disabled="true"/>
                        </div>
                    </c:if>

                    <!-- ================= BOTÓN GUARDAR ================= -->
                    <div class="col-12 mt-3">
                        <c:if test="${usuario.idUser == 0 || (usuario.idUser > 0 && usuario.direcciones[0].idDireccion ==0)}">
                            <button type="submit" class="btn btn-primary w-100">Agregar</button>
                        </c:if>
                        <c:if test="${usuario.idUser != 0 && usuario.direcciones[0].idDireccion != 0}">
                            <button type="submit" class="btn btn-primary w-100">Guardar</button>
                        </c:if>
                    </div>
                </form:form>
            </div>
        </div>




    </body>
    <script type="text/javascript"><%@include file="js/script.js" %></script>


</html>

