

$(document).ready(function () {
    $.ajax({
        url: "http://localhost:8080/api/rol",
        type: "GET",
        success: function (response) {
            $.each(response.objects, function (indice, rol) {
                $('#rol').append(
                        '<option value=' + rol.idRol + '>' + rol.nombre + '</option>'
                        );
            });
        },
        error: function (error) {
            console.error('Error:', error);
        }
    });
});
$(document).ready(function () {
    $.ajax({
        url: "http://localhost:8080/api/pais",
        type: "GET",
        success: function (response) {
            $.each(response.objects, function (indice, pais) {
                $('#pais').append(
                        '<option value=' + pais.idPais + '>' + pais.nombre + '</option>'
                        );
            });
        },
        error: function (error) {
            console.error('Error:', error);
        }
    });
});
$(document).ready(function () {
    $.ajax({
        url: "http://localhost:8080/api/estado",
        type: "GET",
        success: function (response) {
            $.each(response.objects, function (indice, estado) {
                $('#estado').append(
                        '<option value=' + estado.idEstado + '>' + estado.nombre + '</option>'
                        );
            });
        },
        error: function (error) {
            console.error('Error:', error);
        }
    });
});
$(document).ready(function () {
    $.ajax({
        url: "http://localhost:8080/api/municipio",
        type: "GET",
        success: function (response) {
            $.each(response.objects, function (indice, municipio) {
                $('#municipio').append(
                        '<option value=' + municipio.idMunicipio + '>' + municipio.nombre + '</option>'
                        );
            });
        },
        error: function (error) {
            console.error('Error:', error);
        }
    });
});
$(document).ready(function () {
    $.ajax({
        url: "http://localhost:8080/api/colonia",
        type: "GET",
        success: function (response) {
            console.log(response);
            $.each(response.objects, function (indice, colonia) {
                $('#colonia').append(
                        '<option value=' + colonia.idColonia + '>' + colonia.nombre + '</option>'
                        );
                $("#colonia").change(function () {
                    $("#cp").val(colonia.codigoPostal);
                });
            });
        },
        error: function (error) {
            console.error('Error:', error);
        }
    });
});

$(document).ready(function () {
    $("#pais").change(function () {
        $.ajax({
            type: "GET",
            url: "http://localhost:8080/api/estado/byPais/" + $("#pais").val(),
            dataType: "JSON",
            success: function (data, textStatus, jqXHR) {
                if (data.correct) {
                    $("#estado")
                            .empty()
                            .append(
                                    '<option value="0" selected disabled >Estado</option>'
                                    );
                    $.each(data.objects, function (indice, estado) {
                        $("#estado").append(
                                '<option value=' + estado.idEstado + '>' + estado.nombre + '</option>'
                                );
                    });
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                alert("something went wrong");
            }
        });
    });
    $("#estado").change(function () {
        $.ajax({
            type: "GET",
            url: "http://localhost:8080/api/municipio/byEstado/" + $("#estado").val(),
            dataType: "JSON",
            success: function (data, textStatus, jqXHR) {
                if (data.correct) {
                    $("#municipio")
                            .empty()
                            .append(
                                    '<option value="0" selected disabled >Municipio</option>'
                                    );
                    $.each(data.objects, function (indice, municipio) {
                        $("#municipio").append(
                                '<option value=' + municipio.idMunicipio + '>' + municipio.nombre + '</option>'
                                );
                    });
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                alert("something went wrong");
            }
        });
    });
    $("#municipio").change(function () {
        $.ajax({
            type: "GET",
            url: "http://localhost:8080/api/colonia/byMunicipio/" +$("#municipio").val(),
            dataType: "JSON",
            success: function (data, textStatus, jqXHR) {
                if (data.correct) {
                    $("#cp").val("");
                    $("#colonia")
                            .empty()
                            .append(
                                    '<option value="0" selected disabled >Colonia</option>'
                                    );
                    $.each(data.objects, function (indice, colonia) {
                        $("#colonia").append(
                                '<option value=' + colonia.idColonia + '>' + colonia.nombre + '</option>'
                                );
                        $("#colonia").change(function () {
                            $("#cp").val(colonia.codigoPostal);
                        });
                    });
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                alert("something went wrong");
            }
        });
    });
});



