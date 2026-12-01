package com.bembos.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    public static Connection getConnection() {

        Connection cn = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver").getConstructor().newInstance();

            String url = "jdbc:mysql://localhost:3307/bembos_db?useSSL=false&useTimezone=true&serverTimezone=UTC";
            String usr = "root";
            String pws = "";

            cn = DriverManager.getConnection(url, usr, pws);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        } catch (Exception e) {
        	e.printStackTrace();
        }

        return cn;
    }
}
