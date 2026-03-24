<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%

            Class.forName("com.mysql.jdbc.Driver");
            java.sql.Connection cn = java.sql.DriverManager.getConnection("jdbc:mysql://localhost/web1", "root", "");
            java.sql.Statement st = cn.createStatement();

            String producto, tipoProducto, precio, cantidad;
            producto = request.getParameter("txtProducto");
            tipoProducto = request.getParameter("txtTipoPro");
            precio = request.getParameter("txtPrecio");
            cantidad = request.getParameter("txtCantidad");

            String sql = "INSERT INTO productos (ID_PRO, PRODUCTO, T_PRODUCTO, PRECIO, CANTIDAD) "
                    + "VALUES(NULL, '" + producto + "','" + tipoProducto + "','" + precio + "','" + cantidad + "')";

            st.executeUpdate(sql);
            out.println("<script>alert('registro almacenado')</script>");
            response.sendRedirect("../index.jsp");
            out.println("<script>alert('REGISTRO ENVIADO A LA BASE DE DATOS');</script>");
        %>
    </body>
</html>
