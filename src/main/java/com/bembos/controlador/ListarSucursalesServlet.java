package com.bembos.controlador;

import java.io.IOException;
import java.util.List;

import com.bembos.dao.SucursalDAO;
import com.bembos.modelo.Sucursal;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ListarSucursalesServlet")
public class ListarSucursalesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        SucursalDAO dao = new SucursalDAO();

        List<Sucursal> lista = dao.listarSucursales();

        request.setAttribute("listaSucursales", lista);

        request.getRequestDispatcher("listar.jsp").forward(request, response);
    }
}