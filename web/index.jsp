<%-- index.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Casos – Registro</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    :root { --azul:#0B2D5C; --rojo:#D0021B; }
    .brand{ color:var(--azul); font-weight:700; }
    .band { background:var(--azul); color:#fff; padding:.75rem 1rem; border-radius:.5rem; margin:1rem 0; text-align:center; font-weight:700; }
  </style>
</head>
<body class="container py-4">
  <h2 class="brand mb-3">AT2Soft – Gestión de Casos</h2>

  <div class="band">Registrar caso</div>
  <div class="card shadow-sm">
    <div class="card-body">
      <form action="guardar.jsp" method="post" class="row g-3">

        <div class="col-md-6">
          <label class="form-label">Cliente *</label>
          <input type="text" name="cliente" class="form-control" required>
        </div>

        <div class="col-md-3">
          <label class="form-label">Fecha *</label>
          <input type="date" name="fecha" class="form-control" required>
        </div>

        <div class="col-md-3">
          <label class="form-label">Hora *</label>
          <input type="time" name="hora" class="form-control" required>
        </div>

        <div class="col-md-8">
          <label class="form-label">Motivo *</label>
          <input type="text" name="motivo" class="form-control" required>
        </div>

        <div class="col-md-4">
          <label class="form-label">Estatus *</label>
          <select name="estatus" class="form-select" required>
            <option value="Pendiente">Pendiente</option>
            <option value="Atendido">Atendido</option>
            <option value="Cancelado">Cancelado</option>
          </select>
        </div>

        <div class="col-12">
          <button type="submit" class="btn btn-success">Guardar</button>
          <a href="consulta.jsp" class="btn btn-primary">Ver casos</a>
        </div>
      </form>
    </div>
  </div>
</body>
</html>
