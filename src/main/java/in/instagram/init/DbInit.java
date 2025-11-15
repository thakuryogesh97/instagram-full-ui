package in.instagram.init;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import java.sql.*;

/* Listener to create H2 tables on startup */
@WebListener
public class DbInit implements ServletContextListener {
    public void contextInitialized(ServletContextEvent sce) {
        try{
            Class.forName("org.h2.Driver");
            Connection c = DriverManager.getConnection("jdbc:h2:~/instagramdb","sa","");
            Statement s = c.createStatement();
            s.execute("CREATE TABLE IF NOT EXISTS users(id IDENTITY, username VARCHAR(100) UNIQUE, password VARCHAR(100))");
            s.execute("CREATE TABLE IF NOT EXISTS posts(id IDENTITY, username VARCHAR(100), caption VARCHAR(255), filename VARCHAR(255))");
            // insert demo posts only if table empty
            s.execute("INSERT INTO posts(username,caption,filename) SELECT 'demo','Sunset demo','sample1.jpg' WHERE NOT EXISTS (SELECT 1 FROM posts)");
            s.close(); c.close();
        } catch(Exception e){ e.printStackTrace(); }
    }
    public void contextDestroyed(ServletContextEvent sce) {}
}
