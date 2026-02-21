/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package pckmyapp;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class cconexion {

    Connection conn;

    public cconexion() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost/tienda",
                    "root",
                    "Admin$1234"
            );
        } catch (ClassNotFoundException | SQLException ex) {
            System.getLogger(cconexion.class.getName())
                    .log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public ResultSet ExecuteQuery(String sql) {
        try {
            Statement cmd = conn.createStatement();
            return cmd.executeQuery(sql);
        } catch (SQLException ex) {
            System.getLogger(cconexion.class.getName())
                    .log(System.Logger.Level.ERROR, (String) null, ex);
            return null;
        }
    }

    public void ExecuteUpdate(String sql) {
        try {
            Statement cmd = conn.createStatement();
            cmd.executeUpdate(sql);
        } catch (SQLException ex) {
            System.getLogger(cconexion.class.getName())
                    .log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public void Close() {
        try {
            conn.close();
        } catch (SQLException ex) {
            System.getLogger(cconexion.class.getName())
                    .log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }
}
