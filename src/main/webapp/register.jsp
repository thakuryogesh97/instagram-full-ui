<!doctype html><html><head><meta charset="utf-8"><title>Sign up - InstaClone</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="style.css"></head><body>
<nav class="navbar navbar-dark grad"><div class="container"><a class="navbar-brand" href="index.jsp">InstaClone</a></div></nav>
<div class="container"><div class="row justify-content-center"><div class="col-md-5">
  <div class="card mt-5 p-4">
    <h4 class="mb-3">Create account</h4>
    <form action="auth" method="post">
      <input type="hidden" name="action" value="register"/>
      <div class="mb-2"><input class="form-control" name="username" placeholder="Choose username"></div>
      <div class="mb-2"><input class="form-control" type="password" name="password" placeholder="Password"></div>
      <button class="btn btn-success w-100">Sign up</button>
    </form>
    <div class="mt-3 text-center"><a href="login.jsp">Already have an account? Login</a></div>
  </div>
</div></div></div>
</body></html>
