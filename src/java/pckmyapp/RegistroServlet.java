
package pckmyapp;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class RegistroServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String precio = request.getParameter("precio");
        String stock = request.getParameter("stock");

        try {

            cconexion db = new cconexion();

            String sql = "INSERT INTO productos(nombre,precio,stock) VALUES('"
                    + nombre + "'," + precio + "," + stock + ")";

            db.ExecuteUpdate(sql);
            db.Close();

            response.sendRedirect("lista.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}


