package in.instagram.servlet;
import java.io.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.sql.*;
@MultipartConfig
public class UploadServlet extends HttpServlet {
    public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String caption = req.getParameter("caption");
        Part filePart = req.getPart("file");
        String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
        File uploads = new File(getServletContext().getRealPath("/uploads"));
        if(!uploads.exists()) uploads.mkdirs();
        File file = new File(uploads, fileName);
        try(InputStream in = filePart.getInputStream(); FileOutputStream out = new FileOutputStream(file)) {
            byte[] buf = new byte[1024]; int n; while((n=in.read(buf))>0) out.write(buf,0,n);
        }
        try{
            Class.forName("org.h2.Driver"); Connection c = DriverManager.getConnection("jdbc:h2:~/instagramdb","sa","");
            PreparedStatement ps = c.prepareStatement("INSERT INTO posts(username,caption,filename) VALUES(?,?,?)");
            String user = (String)req.getSession().getAttribute("user"); if(user==null) user="anon";
            ps.setString(1,user); ps.setString(2,caption); ps.setString(3,fileName); ps.executeUpdate(); ps.close(); c.close();
        } catch(Exception e){ e.printStackTrace(); }
        res.sendRedirect("feed");
    }
}
