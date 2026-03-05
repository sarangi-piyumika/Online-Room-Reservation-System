package UserPackage;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            List<UserModel> userlogin = UserController.loginValidate(email, password);

            if (userlogin != null && !userlogin.isEmpty()) {

                // ===== FIXED / UPDATED =====
                HttpSession session = request.getSession();
                session.setAttribute("user", userlogin.get(0));

                response.sendRedirect("Home.jsp"); // Redirect to Home

            } else {

                String alertMessage = "Invalid Credentials, Please Try Again";
                response.getWriter().println(
                        "<script>alert('" + alertMessage +
                        "');window.location.href='login.jsp'</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
