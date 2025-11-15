package in.instagram.servlet;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.sql.*;
public class AuthServlet extends HttpServlet {
    public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        try{
            Class.forName("org.h2.Driver");
            Connection c = DriverManager.getConnection("jdbc:h2:~/instagramdb","sa","");
            if("register".equals(action)){
                PreparedStatement ps = c.prepareStatement("INSERT INTO users(username,password) VALUES(?,?)");
                ps.setString(1,username); ps.setString(2,password); ps.executeUpdate(); ps.close();
                c.close();
                res.sendRedirect("login.jsp");
                return;
            } else if("login".equals(action)){
                PreparedStatement ps = c.prepareStatement("SELECT password FROM users WHERE username=?");
                ps.setString(1,username);
                ResultSet rs = ps.executeQuery();
                if(rs.next() && rs.getString(1).equals(password)){
                    HttpSession s = req.getSession();
                    s.setAttribute("user", username);
                    rs.close(); ps.close(); c.close();
                    res.sendRedirect("feed");
                    return;
                } else {
                    rs.close(); ps.close(); c.close();
                    res.getWriter().println("Login failed. <a href=\"login.jsp\">Try again</a>");
                    return;
                }
            }
        } catch(Exception e){ e.printStackTrace(); res.getWriter().println("Error: " + e.getMessage()); }
    }
}
