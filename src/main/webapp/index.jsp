<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Sistema de sucursales | Bembos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">
</head>

<body class="bg-light">

    <nav class="navbar navbar-dark bg-danger">
        <div class="container">
            <span class="navbar-brand mb-0 h1">
                Bembos - Gestión de sucursales
            </span>
        </div>
    </nav>

    <div class="container mt-5">

        <div class="text-center mb-5">
            <h1 class="fw-bold">Sistema de gestión de sucursales</h1>
            <p class="text-muted">
                Bienvenido al sistema de administración de sucursales Bembos.
            </p>
        </div>

        <div class="row justify-content-center g-4">

            <div class="col-md-5">

                <div class="card shadow h-100 text-center">
                    <div class="card-body p-4">

                        <h4 class="card-title">Registrar sucursal</h4>

                        <p class="card-text text-muted">
                            Registra nuevas sucursales y sus respectivos gerentes.
                        </p>

                        <a href="registrar.jsp" class="btn btn-danger">
                            Registrar
                        </a>

                    </div>
                </div>

            </div>

            <div class="col-md-5">

                <div class="card shadow h-100 text-center">
                    <div class="card-body p-4">

                        <h4 class="card-title">Listar sucursales</h4>

                        <p class="card-text text-muted">
                            Consulta todas las sucursales registradas en el sistema.
                        </p>

                        <a href="ListarSucursalesServlet" class="btn btn-dark">
                            Ver sucursales
                        </a>

                    </div>
                </div>

            </div>

        </div>

    </div>

    <footer class="text-center mt-5 py-3 text-muted">
        Sistema de gestión de sucursales Bembos
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>