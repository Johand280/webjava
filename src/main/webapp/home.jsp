<%-- 
    Document   : home
    Created on : 13/05/2026, 11:48:52 a. m.
    Author     : ASUS I5
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <% 
            HttpSession ses= request.getSession(false);
            if(ses==null || ses.getAttribute("usuarioEmail")== null){
                response.sendRedirect("index.jsp");
                return;
            }
            String email= (String) ses.getAttribute("usuarioEmail");
        %>
        Bienvenido <%=email%>
        <a href="logout.jsp">cerrar sesion</a>
        <a href="lista.jsp">Ver usuarios</a>
    </body>
</html>
