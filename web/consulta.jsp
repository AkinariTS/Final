<%-- consulta.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<jsp:include page="conexion.jsp" />
<%
    Connection con = (Connection) session.getAttribute("conexion");
    if (con == null) {
        out.println("<div class='alert alert-danger'>Error: conexión no disponible.</div>");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Consulta de Casos</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>.brand{color:#0B2D5C;font-weight:700;}</style>
</head>
<body class="container mt-4">
  <h2 class="brand mb-3">Agenda de Casos</h2>

  <table class="table table-bordered table-striped">
    <thead class="table-light">
      <tr>
        <th>ID</th>
        <th>Cliente</th>
        <th>Fecha</th>
        <th>Hora</th>
        <th>Motivo</th>
        <th>Estatus</th>
      </tr>
    </thead>
    <tbody>
      <%
        String sql = "SELECT id, cliente, fecha, hora, motivo, estatus FROM casos ORDER BY fecha DESC, hora ASC";
        Statement st = null;
        ResultSet rs = null;
        boolean hayDatos = false;
        try {
            st = con.createStatement();
            rs = st.executeQuery(sql);
            while (rs.next()) {
                hayDatos = true;
      %>
              <tr>
                <td><%= rs.getLong("id") %></td>
                <td><%= rs.getString("cliente") %></td>
                <td><%= rs.getDate("fecha") %></td>
                <td><%= rs.getTime("hora") %></td>
                <td><%= rs.getString("motivo") %></td>
                <td><%= rs.getString("estatus") %></td>
              </tr>
      <%
            }
            if (!hayDatos) {
      %>
              <tr><td colspan="6" class="text-center text-muted">Sin registros</td></tr>
      <%
            }
        } catch (Exception e) {
            out.println("<tr><td colspan='6' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignore) {}
            try { if (st != null) st.close(); } catch (Exception ignore) {}
            try { con.close(); } catch (Exception ignore) {}
            session.removeAttribute("conexion");
        }
      %>
    </tbody>
  </table>

  <a href="index.jsp" class="btn btn-secondary">Volver</a>
</body>
</html>
