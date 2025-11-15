<%@ page import='java.sql.*,java.util.*' %>
<!doctype html><html><head><meta charset="utf-8"><title>Feed - InstaClone</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="style.css"></head><body>
<nav class="navbar navbar-dark grad"><div class="container"><a class="navbar-brand" href="index.jsp">InstaClone</a></div></nav>
<div class="container mt-4">
<div class="row">
  <div class="col-md-8">
    <% 
      Class.forName("org.h2.Driver");
      Connection c = DriverManager.getConnection("jdbc:h2:~/instagramdb","sa","");
      PreparedStatement ps = c.prepareStatement("SELECT username, caption, filename FROM posts ORDER BY id DESC");
      ResultSet rs = ps.executeQuery();
      while(rs.next()){
        String user = rs.getString(1);
        String caption = rs.getString(2);
        String fname = rs.getString(3);
    %>
      <div class="post card">
        <div class="meta"><strong><%= user %></strong></div>
        <img src="uploads/<%= fname %>" alt="post image"/>
        <div class="p-3"><p><%= caption %></p></div>
      </div>
    <% } rs.close(); ps.close(); c.close(); %>
  </div>
  <div class="col-md-4">
    <div class="card p-3">
      <h5>Suggestions</h5>
      <img src="https://via.placeholder.com/300x200.png?text=Sample+1" class="img-fluid mb-2"/>
      <img src="https://via.placeholder.com/300x200.png?text=Sample+2" class="img-fluid"/>
    </div>
  </div>
</div>
</div></body></html>
