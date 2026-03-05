package UserPackage;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UserInsertServlet")
public class UserInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    String name = request.getParameter("name");
	    String email = request.getParameter("email");
	    String password = request.getParameter("password");
	    String phone = request.getParameter("phone");
	    String address = request.getParameter("address");
	    String nic = request.getParameter("nic");
	    String role = request.getParameter("role");

	    boolean isTrue = UserController.insertdata(name, email, password, phone, address, nic, role);

	    if (isTrue) {
	        response.getWriter().println(
	            "<script>alert('Register Successful'); window.location.href='login.jsp'</script>");
	    } else {
	        response.getWriter().println(
	            "<script>alert('Registration Failed! Check Email, Phone or NIC'); window.location.href='Register.jsp'</script>");
	    }
	}
}
