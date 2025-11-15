<%@ page session="true" %>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>InstaClone</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
  </head>
  <body>
    <nav class="navbar navbar-expand-lg navbar-dark grad">
      <div class="container">
        <a class="navbar-brand" href="#">InstaClone</a>
        <div class="collapse navbar-collapse">
          <ul class="navbar-nav ms-auto">
            <% if (session.getAttribute("user") == null) { %>
              <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
              <li class="nav-item"><a class="nav-link" href="register.jsp">Sign up</a></li>
            <% } else { %>
              <li class="nav-item"><a class="nav-link" href="feed">Feed</a></li>
              <li class="nav-item"><a class="nav-link" href="upload.jsp">Upload</a></li>
              <li class="nav-item"><span class="nav-link">Hello, <%= session.getAttribute("user") %></span></li>
              <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
            <% } %>
          </ul>
        </div>
      </div>
    </nav>

    <header class="hero text-center">
      <div class="container">
        <h1 class="display-5">Share your moments</h1>
        <p class="lead">Beautiful feed, likes and comments — demo project</p>
        <a class="btn btn-primary btn-lg" href="feed" role="button">View Feed</a>
      </div>
    </header>

    <section class="container mt-4">
      <div class="row">
        <div class="col-md-8">
          <div class="card mb-3 p-4 text-center">
            <h4>Discover</h4>
            <p>Try uploading photos and see them in the feed.</p>
          </div>
        </div>
        <div class="col-md-4">
          <div class="card p-3">
            <h5>Profile</h5>
            <p>Sample user demo</p>
          </div>
        </div>
      </div>
    </section>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
