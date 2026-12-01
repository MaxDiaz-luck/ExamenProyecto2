package com.bembos.controlador;

import java.io.IOException;

import com.bembos.dao.SucursalDAO;
import com.bembos.modelo.Sucursal;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegistrarSucursalServlet")
public class RegistrarSucursalServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nombre = request.getParameter("nombre");
        String region = request.getParameter("region");
        String provincia = request.getParameter("provincia");
        String distrito = request.getParameter("distrito");
        String direccion = request.getParameter("direccion");
        String gerente = request.getParameter("gerente");
        String dniGerente = request.getParameter("dniGerente");
        boolean estado = Boolean.parseBoolean(request.getParameter("estado"));

        Sucursal s = new Sucursal();

        s.setNombre(nombre);
        s.setRegion(region);
        s.setProvincia(provincia);
        s.setDistrito(distrito);
        s.setDireccion(direccion);
        s.setGerente(gerente);
        s.setDniGerente(dniGerente);
        s.setEstado(estado);

        SucursalDAO dao = new SucursalDAO();

        String resultado = dao.registrarSucursal(s);

        if (resultado.equals("registrado")) {
            response.sendRedirect("ListarSucursalesServlet?mensaje=registrado");
        } else {
            response.sendRedirect("registrar.jsp?error=" + resultado);
        }
    }
}
