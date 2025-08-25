<%-- 
    Document   : conexion
    Created on : 18/08/2025, 11:14:18 AM
    Author     : akint
--%>

<%@ page import="java.sql.*" %>
<%
Connection con = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/agenda?useUnicode=true&characterEncoding=UTF-8&serverTimezone=America/Mexico_City&useSSL=false",
        "root",   // usuario XAMPP por defecto
        ""        // contraseña (suele estar vacía)
    );
    session.setAttribute("conexion", con);
} catch (Exception e) {
    out.println("<div style='color:#b00'>Error de conexión: " + e.getMessage() + "</div>");
}
%>


