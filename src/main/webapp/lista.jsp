<%-- 
    Document   : lista
    Created on : 13/05/2026, 12:52:18 p. m.
    Author     : ASUS I5
--%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Usuarios</title>
</head>
<body>

<h2>Usuarios Registrados</h2>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Email</th>
    </tr>

<%
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        // Cambia estos datos a los tuyos
        String url = "jdbc:mysql://localhost:3306/web_login";
        String username = "root";
        String passworddb = "";

        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, username, passworddb);

        stmt = conn.createStatement();
        rs = stmt.executeQuery("SELECT id, correo FROM usuarios");

        while(rs.next()){
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("correo") %></td>
      
    </tr>
<%
        }
    } catch(Exception e){
        out.println("Error: " + e.getMessage());
    } finally {
        if(rs != null) rs.close();
        if(stmt != null) stmt.close();
        if(conn != null) conn.close();
    }
%>

</table>

</body>
</html>