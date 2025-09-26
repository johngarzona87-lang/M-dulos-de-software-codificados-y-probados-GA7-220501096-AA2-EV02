
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    com.inventario.model.Producto producto = (com.inventario.model.Producto) request.getAttribute("producto");
    boolean editar = producto != null;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${editar ? "Editar Producto" : "Nuevo Producto"}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container py-4">
    <h2>${editar ? "Editar Producto" : "Nuevo Producto"}</h2>
    <form action="productos" method="post">
        <input type="hidden" name="action" value="${editar ? 'actualizar' : 'insertar'}" />
        <c:if test="${editar}">
            <input type="hidden" name="id" value="${producto.id}" />
        </c:if>

        <div class="mb-3">
            <label class="form-label">Nombre</label>
            <input class="form-control" name="nombre" value="${editar ? producto.nombre : ''}" required />
        </div>

        <div class="mb-3">
            <label class="form-label">Categoría</label>
            <input class="form-control" name="categoria" value="${editar ? producto.categoria : ''}" />
        </div>

        <div class="mb-3">
            <label class="form-label">Descripción</label>
            <textarea class="form-control" name="descripcion">${editar ? producto.descripcion : ''}</textarea>
        </div>

        <div class="row">
            <div class="col mb-3">
                <label class="form-label">Precio compra</label>
                <input class="form-control" name="precio_compra" type="number" step="0.01" value="${editar ? producto.precioCompra : ''}" />
            </div>
            <div class="col mb-3">
                <label class="form-label">Precio venta</label>
                <input class="form-control" name="precio_venta" type="number" step="0.01" value="${editar ? producto.precioVenta : ''}" />
            </div>
        </div>

        <div class="mb-3">
            <label class="form-label">Cantidad</label>
            <input class="form-control" name="cantidad" type="number" value="${editar ? producto.cantidad : '0'}" />
        </div>

        <div class="mb-3">
            <label class="form-label">Proveedor</label>
            <input class="form-control" name="proveedor" value="${editar ? producto.proveedor : ''}" />
        </div>

        <div class="mb-3">
            <label class="form-label">Fecha ingreso</label>
            <input class="form-control" name="fecha_ingreso" type="date" value="${editar && producto.fechaIngreso != null ? producto.fechaIngreso : ''}" />
        </div>

        <button class="btn btn-primary" type="submit">${editar ? "Actualizar" : "Guardar"}</button>
        <a class="btn btn-secondary" href="productos">Cancelar</a>
    </form>
</body>
</html>
