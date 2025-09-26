
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de productos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container py-4">

    <h2>Productos</h2>

    <!-- Botón para ir al formulario nuevo -->
    <a href="productos?action=nuevo" class="btn btn-success mb-3">Nuevo producto</a>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Categoría</th>
                <th>Precio compra</th>
                <th>Precio venta</th>
                <th>Cantidad</th>
                <th>Proveedor</th>
                <th>Fecha ingreso</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="p" items="${productos}">
                <tr>
                    <td>${p.id}</td>
                    <td>${p.nombre}</td>
                    <td>${p.categoria}</td>
                    <td>${p.precioCompra}</td>
                    <td>${p.precioVenta}</td>
                    <td>${p.cantidad}</td>
                    <td>${p.proveedor}</td>
                    <td>
                        <c:if test="${p.fechaIngreso != null}">
                            ${p.fechaIngreso}
                        </c:if>
                    </td>
                    <td>
                        <!-- Botón Editar -->
                        <a href="productos?action=editar&id=${p.id}" class="btn btn-warning btn-sm">Editar</a>

                        <!-- Botón Eliminar (con confirmación en JS) -->
                        <a href="productos?action=eliminar&id=${p.id}" 
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('¿Seguro que deseas eliminar este producto?');">
                           Eliminar
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

</body>
</html>
