<%@ page session="true" %>
<!doctype html><html><head><meta charset="utf-8"><title>Login - InstaClone</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="style.css"></head><body>
<nav class="navbar navbar-dark grad"><div class="container"><a class="navbar-brand" href="index.jsp">InstaClone</a></div></nav>
<div class="container"><div class="row justify-content-center"><div class="col-md-5">
  <div class="card mt-5 p-4">
    <h4 class="mb-3">Login</h4>
    <form action="auth" method="post">
      <input type="hidden" name="action" value="login"/>
      <div class="mb-2"><input class="form-control" name="username" placeholder="Username"></div>
      <div class="mb-2"><input class="form-control" type="password" name="password" placeholder="Password"></div>
      <button class="btn btn-primary w-100">Login</button>
    </form>
    <div class="mt-3 text-center"><a href="register.jsp">Create an account</a></div>
  </div>
</div></div></div>
</body></html>
