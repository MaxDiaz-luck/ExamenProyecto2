package com.bembos.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bembos.config.Conexion;
import com.bembos.modelo.Sucursal;

public class SucursalDAO {

	public String registrarSucursal(Sucursal s) {

	    String sql = "INSERT INTO sucursales "
	            + "(nombre, region, provincia, distrito, direccion, gerente, dni_gerente, estado) "
	            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

	    try (Connection cn = Conexion.getConnection()) {

	        if (cn == null) {
	            return "error";
	        }

	        try (PreparedStatement ps = cn.prepareStatement(sql)) {

	            ps.setString(1, s.getNombre());
	            ps.setString(2, s.getRegion());
	            ps.setString(3, s.getProvincia());
	            ps.setString(4, s.getDistrito());
	            ps.setString(5, s.getDireccion());
	            ps.setString(6, s.getGerente());
	            ps.setString(7, s.getDniGerente());
	            ps.setBoolean(8, s.isEstado());

	            if (ps.executeUpdate() > 0) {
	                return "registrado";
	            }
	        }

	    } catch (SQLException e) {

	        if (e.getErrorCode() == 1062) {

	            String mensaje = e.getMessage();

	            if (mensaje.contains("uk_nombre_sucursal")) {
	                return "nombre";
	            }

	            if (mensaje.contains("uk_dni_gerente")) {
	                return "dni";
	            }

	            return "duplicado";
	        }

	        e.printStackTrace();
	    }

	    return "error";
	}
        

    public List<Sucursal> listarSucursales() {

        List<Sucursal> lista = new ArrayList<>();

        String sql = "SELECT * FROM sucursales";

        try (Connection cn = Conexion.getConnection()) {

            if (cn == null) {
                return lista;
            }

            try (PreparedStatement ps = cn.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Sucursal s = new Sucursal(
                        rs.getInt("id_sucursal"),
                        rs.getString("nombre"),
                        rs.getString("region"),
                        rs.getString("provincia"),
                        rs.getString("distrito"),
                        rs.getString("direccion"),
                        rs.getTimestamp("fecha_registro"),
                        rs.getString("gerente"),
                        rs.getString("dni_gerente"),
                        rs.getBoolean("estado")
                    );

                    lista.add(s);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }
}
