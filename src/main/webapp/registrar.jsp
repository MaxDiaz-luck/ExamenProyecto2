<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Registrar sucursal | Bembos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">
</head>

<body class="bg-light">

    <div class="container mt-5 mb-5">

        <div class="card shadow">

            <div class="card-header bg-danger text-white text-center">
                <h3>Registro de sucursales Bembos</h3>
            </div>

            <div class="card-body">

				<%
				String error = request.getParameter("error");

				if ("nombre".equals(error)) {
				%>
				<div class="alert alert-warning">Ya existe una sucursal con
					ese nombre.</div>
				<%
				} else if ("dni".equals(error)) {
				%>
				<div class="alert alert-warning">El DNI del gerente ya está
					registrado en otra sucursal.</div>
				<%
				} else if ("duplicado".equals(error)) {
				%>
				<div class="alert alert-warning">Ya existe un registro con
					datos duplicados.</div>
				<%
				} else if ("error".equals(error)) {
				%>
				<div class="alert alert-danger">Ocurrió un error al registrar
					la sucursal. Inténtalo nuevamente.</div>
				<%
				}
				%>

				<form action="RegistrarSucursalServlet" method="post">

                    <div class="mb-3">
                        <label class="form-label">Nombre de la sucursal</label>
                        <input type="text" name="nombre" class="form-control"
                            maxlength="100" required>
                    </div>

                    <div class="row">

                        <div class="col-md-4 mb-3">
                            <label class="form-label">Región</label>
                            <input type="text" name="region" class="form-control"
                                maxlength="100" required>
                        </div>

                        <div class="col-md-4 mb-3">
                            <label class="form-label">Provincia</label>
                            <input type="text" name="provincia" class="form-control"
                                maxlength="100" required>
                        </div>

                        <div class="col-md-4 mb-3">
                            <label class="form-label">Distrito</label>
                            <input type="text" name="distrito" class="form-control"
                                maxlength="100" required>
                        </div>

                    </div>

                    <div class="mb-3">
                        <label class="form-label">Dirección</label>
                        <input type="text" name="direccion" class="form-control"
                            maxlength="200" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Gerente asignado</label>
                        <input type="text" name="gerente" class="form-control"
                            maxlength="150" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">DNI del gerente</label>
                        <input type="text" name="dniGerente" class="form-control"
                            pattern="[0-9]{8}" maxlength="8"
                            minlength="8" inputmode="numeric"
                            title="El DNI debe contener exactamente 8 dígitos"
                            required>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Estado de la sucursal</label>

                        <select name="estado" class="form-select" required>
                            <option value="true" selected>Abierta</option>
                            <option value="false">Cerrada</option>
                        </select>
                    </div>

                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-danger">
                            Registrar sucursal
                        </button>

                        <a href="index.jsp" class="btn btn-secondary">
                            Volver al inicio
                        </a>
                    </div>

                </form>

            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
