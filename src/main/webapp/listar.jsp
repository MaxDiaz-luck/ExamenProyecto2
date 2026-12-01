<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.bembos.modelo.Sucursal" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Sucursales | Bembos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">
</head>

<body class="bg-light">

    <div class="container mt-5 mb-5">

        <div class="card shadow">

            <div class="card-header bg-danger text-white text-center">
                <h3>Listado de sucursales Bembos</h3>
            </div>

            <div class="card-body">

                <%
                    String mensaje = request.getParameter("mensaje");

                    if ("registrado".equals(mensaje)) {
                %>
                    <div class="alert alert-success">
                        ¡Sucursal registrada correctamente!
                    </div>
                <%
                    }

                    List<Sucursal> lista =
                        (List<Sucursal>) request.getAttribute("listaSucursales");
                %>

                <div class="mb-3">
                    <a href="registrar.jsp" class="btn btn-danger">
                        Registrar nueva sucursal
                    </a>
                </div>

                <div class="table-responsive">

                    <table class="table table-striped table-bordered table-hover align-middle">

                        <thead class="table-dark">
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Región</th>
                                <th>Provincia</th>
                                <th>Distrito</th>
                                <th>Dirección</th>
                                <th>Fecha de registro</th>
                                <th>Gerente</th>
                                <th>DNI</th>
                                <th>Estado</th>
                            </tr>
                        </thead>

                        <tbody>

                            <%
                                if (lista != null && !lista.isEmpty()) {

                                    for (Sucursal s : lista) {
                            %>

                                <tr>
                                    <td><%= s.getIdSucursal() %></td>
                                    <td><%= s.getNombre() %></td>
                                    <td><%= s.getRegion() %></td>
                                    <td><%= s.getProvincia() %></td>
                                    <td><%= s.getDistrito() %></td>
                                    <td><%= s.getDireccion() %></td>
                                    <td><%= s.getFechaRegistro() %></td>
                                    <td><%= s.getGerente() %></td>
                                    <td><%= s.getDniGerente() %></td>

                                    <td>
                                        <%
                                            if (s.isEstado()) {
                                        %>
                                            <span class="badge bg-success">Abierta</span>
                                        <%
                                            } else {
                                        %>
                                            <span class="badge bg-secondary">Cerrada</span>
                                        <%
                                            }
                                        %>
                                    </td>
                                </tr>

                            <%
                                    }

                                } else {
                            %>

                                <tr>
                                    <td colspan="10" class="text-center">
                                        No hay sucursales registradas.
                                    </td>
                                </tr>

                            <%
                                }
                            %>

                        </tbody>

                    </table>

                </div>

                <a href="index.jsp" class="btn btn-secondary">
                    Volver al inicio
                </a>

            </div>
        </div>
    </div>

</body>
</html>
