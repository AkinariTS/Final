<%-- guardar.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<jsp:include page="conexion.jsp" />

<%
    Connection con = (Connection) session.getAttribute("conexion");
    if (con == null) { out.println("<div class='alert alert-danger'>Error: conexión no disponible.</div>"); return; }
    request.setCharacterEncoding("UTF-8");

    String cliente = request.getParameter("cliente");
    String fecha   = request.getParameter("fecha"); // yyyy-MM-dd
    String hora    = request.getParameter("hora");  // HH:mm
    String motivo  = request.getParameter("motivo");
    String estatus = request.getParameter("estatus");

    if (cliente==null || fecha==null || hora==null || motivo==null || estatus==null ||
        cliente.isEmpty() || fecha.isEmpty() || hora.isEmpty() || motivo.isEmpty() || estatus.isEmpty()) {
        out.println("<div class='alert alert-danger'>Faltan datos obligatorios.</div>");
        return;
    }

    PreparedStatement ps = null;
    try {
        String sql = "INSERT INTO casos (cliente, fecha, hora, motivo, estatus) VALUES (?,?,?,?,?)";
        ps = con.prepareStatement(sql);
        ps.setString(1, cliente);
        ps.setDate(2, java.sql.Date.valueOf(fecha));          // PostgreSQL DATE
        ps.setTime(3, java.sql.Time.valueOf(hora + ":00"));   // PostgreSQL TIME
        ps.setString(4, motivo);
        ps.setString(5, estatus);
        ps.executeUpdate();
%>
        <div class="container mt-5">
          <div class="alert alert-success">Caso guardado con éxito.</div>
          <a href="index.jsp" class="btn btn-secondary mt-3">Volver</a>
          <a href="consulta.jsp" class="btn btn-primary mt-3">Ver casos</a>
        </div>
<%
    } catch (Exception e) {
        out.println("<div class='alert alert-danger'>Error al guardar: " + e.getMessage() + "</div>");
    } finally {
        try { if (ps != null) ps.close(); } catch(Exception ig){}
        try { con.close(); } catch(Exception ig){}
        session.removeAttribute("conexion");
    }
%>

