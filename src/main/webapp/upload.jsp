<!doctype html><html><head><meta charset="utf-8"><title>Upload - InstaClone</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="style.css"></head><body>
<nav class="navbar navbar-dark grad"><div class="container"><a class="navbar-brand" href="index.jsp">InstaClone</a></div></nav>
<div class="container"><div class="row justify-content-center"><div class="col-md-7">
  <div class="card mt-4 p-3">
    <h4>Upload Photo</h4>
    <form action="upload" method="post" enctype="multipart/form-data">
      <div class="mb-2"><input class="form-control" name="caption" placeholder="Write a caption..."></div>
      <div class="mb-2"><input class="form-control" type="file" name="file"></div>
      <button class="btn btn-primary">Upload</button>
    </form>
  </div>
</div></div></div></body></html>
