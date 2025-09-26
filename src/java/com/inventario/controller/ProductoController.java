
package com.inventario.controller;

import com.inventario.dao.ProductoDAO;
import com.inventario.model.Producto;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/productos")
public class ProductoController extends HttpServlet {
    private ProductoDAO productoDAO;

    @Override
    public void init() {
        productoDAO = new ProductoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "listar";

        switch (action) {
            case "nuevo":
                request.getRequestDispatcher("/form-producto.jsp").forward(request, response);
                break;
            case "editar":
                mostrarEdicion(request, response);
                break;
            case "eliminar":
                eliminar(request, response);
                break;
            default: // listar
                listar(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("insertar".equals(action)) {
            insertar(request, response);
        } else if ("actualizar".equals(action)) {
            actualizar(request, response);
        } else {
            response.sendRedirect("productos");
        }
    }

    // 🔹 Métodos privados

    private void listar(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Producto> lista = productoDAO.obtenerTodos();
        request.setAttribute("productos", lista);
        request.getRequestDispatcher("/lista-productos.jsp").forward(request, response);
    }

    private void mostrarEdicion(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Producto p = productoDAO.obtenerPorId(id);
        request.setAttribute("producto", p);
        request.getRequestDispatcher("/form-producto.jsp").forward(request, response);
    }

    private void insertar(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Producto p = new Producto();
        p.setNombre(request.getParameter("nombre"));
        p.setCategoria(request.getParameter("categoria"));
        p.setDescripcion(request.getParameter("descripcion"));

        try { p.setPrecioCompra(Double.parseDouble(request.getParameter("precio_compra"))); }
        catch (NumberFormatException ex) { p.setPrecioCompra(0); }

        try { p.setPrecioVenta(Double.parseDouble(request.getParameter("precio_venta"))); }
        catch (NumberFormatException ex) { p.setPrecioVenta(0); }

        try { p.setCantidad(Integer.parseInt(request.getParameter("cantidad"))); }
        catch (NumberFormatException ex) { p.setCantidad(0); }

        p.setProveedor(request.getParameter("proveedor"));

        String fechaStr = request.getParameter("fecha_ingreso");
        if (fechaStr != null && !fechaStr.isEmpty()) {
            p.setFechaIngreso(Date.valueOf(fechaStr));
        }

        productoDAO.insertarProducto(p);
        response.sendRedirect("productos");
    }

    private void actualizar(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Producto p = new Producto();
        p.setId(Integer.parseInt(request.getParameter("id")));
        p.setNombre(request.getParameter("nombre"));
        p.setCategoria(request.getParameter("categoria"));
        p.setDescripcion(request.getParameter("descripcion"));

        try { p.setPrecioCompra(Double.parseDouble(request.getParameter("precio_compra"))); }
        catch (NumberFormatException ex) { p.setPrecioCompra(0); }

        try { p.setPrecioVenta(Double.parseDouble(request.getParameter("precio_venta"))); }
        catch (NumberFormatException ex) { p.setPrecioVenta(0); }

        try { p.setCantidad(Integer.parseInt(request.getParameter("cantidad"))); }
        catch (NumberFormatException ex) { p.setCantidad(0); }

        p.setProveedor(request.getParameter("proveedor"));

        String fechaStr = request.getParameter("fecha_ingreso");
        if (fechaStr != null && !fechaStr.isEmpty()) {
            p.setFechaIngreso(Date.valueOf(fechaStr));
        }

        productoDAO.actualizarProducto(p);
        response.sendRedirect("productos");
    }

    private void eliminar(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        productoDAO.eliminarProducto(id);
        response.sendRedirect("productos");
    }
}
