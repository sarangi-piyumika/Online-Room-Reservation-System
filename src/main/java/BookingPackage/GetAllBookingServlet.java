package BookingPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import UserPackage.UserModel;

@WebServlet("/GetAllBookingServlet")
public class GetAllBookingServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		// Get session and logged user
		HttpSession session = request.getSession();
		UserModel loggedUser = (UserModel) session.getAttribute("user");
		
		// Check if user is logged in
		if (loggedUser == null) {
			response.sendRedirect("login.jsp");
			return;
		}
		
		// Get user role
		String userRole = loggedUser.getRole();
		
		// Fetch bookings based on role
		if ("admin".equalsIgnoreCase(userRole)) {
			// Admin sees all bookings
			List<BookingModel> allBookings = BookingController.getAllBooking();
			request.setAttribute("allBookings", allBookings);
		} else {
			// Customer sees only their own bookings
			// Convert user_id to String since BookingModel uses String for user_id
			String userId = String.valueOf(loggedUser.getId());
			List<BookingModel> userBookings = BookingController.getBookingsByUserId(userId);
			request.setAttribute("userBookings", userBookings);
		}
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("BookingDetails.jsp");
		dispatcher.forward(request, response);
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}
}