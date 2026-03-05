package UserPackage;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

// ===== NEW SERVLET =====
@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ===== UPDATED PART =====
        HttpSession session = request.getSession(false); 
        // false = do not create new session if not exists

        if (session != null) {
            session.invalidate(); // Destroy session
        }

        response.sendRedirect("Home.jsp"); // Redirect to Home
    }
}
