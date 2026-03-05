package BookingPackage;

import java.io.IOException; 
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateBookingServlet")
public class UpdateBookingServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String booking_id= request.getParameter("booking_id");
		String user_id= request.getParameter("user_id");
		String room_no= request.getParameter("room_no");
		String checkin_date= request.getParameter("checkin_date");
		String checkout_date= request.getParameter("checkout_date");
		String adults= request.getParameter("adults");
		String children= request.getParameter("children");
		String total_days= request.getParameter("total_days");
		String total_amount= request.getParameter("total_amount");
		String booking_date= request.getParameter("booking_date");
		
		// Debugging - print received values
		System.out.println("Updating booking with ID: " + booking_id);
		System.out.println("Check-in: " + checkin_date + ", Check-out: " + checkout_date);
		
		boolean isTrue;
		isTrue = BookingController.updatedata(booking_id, user_id, room_no, checkin_date, checkout_date, adults, children, total_days, total_amount, booking_date);
	
		if(isTrue) {
		    String alertMessage = "Booking Updated Successfully!";
		    response.getWriter().println("<script> alert('"+alertMessage+"');window.location.href='GetAllBookingServlet'</script>");
		}
		else {
		    String alertMessage = "Room is already booked for selected dates!";
		    response.getWriter().println("<script> alert('"+alertMessage+"');window.history.back();</script>");
		}
		
		
	}

}
