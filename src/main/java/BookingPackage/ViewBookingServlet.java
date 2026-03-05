package BookingPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ViewBookingServlet")
public class ViewBookingServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
      
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String booking_id = request.getParameter("booking_id");
        System.out.println("========== VIEW BOOKING DEBUG ==========");
        System.out.println("Booking ID received: '" + booking_id + "'");
        System.out.println("Booking ID length: " + (booking_id != null ? booking_id.length() : 0));
        System.out.println("Booking ID is empty? " + (booking_id == null || booking_id.trim().isEmpty()));

        if(booking_id != null && !booking_id.trim().isEmpty()) {

            // Get full booking details (JOIN with user and room)
            System.out.println("Calling BookingController.getFullBookingDetails with ID: " + booking_id.trim());
            List<BookingModel> bookingDetails = BookingController.getFullBookingDetails(booking_id.trim());
            
            System.out.println("Booking details size: " + 
                (bookingDetails != null ? bookingDetails.size() : "null"));
            
            if (bookingDetails != null) {
                System.out.println("Booking details list is NOT null");
                if (bookingDetails.isEmpty()) {
                    System.out.println("BUT booking details list is EMPTY");
                } else {
                    System.out.println("Found " + bookingDetails.size() + " booking(s)");
                    // Print first booking details
                    BookingModel firstBooking = bookingDetails.get(0);
                    System.out.println("First booking - ID: " + firstBooking.getBooking_id());
                    System.out.println("First booking - Guest Name: " + firstBooking.getGuest_name());
                }
            } else {
                System.out.println("Booking details list is NULL");
            }

            // Set as request attribute
            request.setAttribute("bookingDetails", bookingDetails);

            // Forward to JSP
            RequestDispatcher dispatcher = 
                request.getRequestDispatcher("viewBookingDetails.jsp");
            dispatcher.forward(request, response);

        } else {
            System.out.println("ERROR: Booking ID is missing or empty!");
            response.getWriter().println("Booking ID is missing or empty!");
        }
        System.out.println("========================================");
    }
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}