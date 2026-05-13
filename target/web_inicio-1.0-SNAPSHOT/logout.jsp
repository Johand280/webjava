<%-- 
    Document   : logout
    Created on : 13/05/2026, 11:49:03 a. m.
    Author     : ASUS I5
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% 
     HttpSession ses= request.getSession(false);
     if(ses!= null){
         ses.invalidate();
     }
     response.sendRedirect("index.jsp");
%>