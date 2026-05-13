<%-- 
    Document   : index
    Created on : 13/05/2026, 11:23:44 a. m.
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
          <<h2>Ingreso</h2>
        <form name="login" action="login" method="POST">
            <input type="email" name="email" placeholder="Ingresa tu correo"/>
            <input type="password" name="password" placeholder="Ingresa tu contraseña" />
            <input type="submit" value="Ingresar" name="login" />
        </form>
        <hr>
        <h2>Registro</h2>
         <form name="registro" action="registro" method="POST">
            <input type="email" name="email" placeholder="Ingresa tu correo"/>
            <input type="password" name="password" placeholder="Ingresa tu contraseña" />
            <input type="submit" value="Ingresar" name="registro" />
        </form>
        
    </body>
</html>
