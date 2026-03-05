package OceanViewPackage;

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

@WebServlet("/RoomsGetAll")
public class GetAllServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false); 
        // false → do not create new session if not exists

        if (session == null || session.getAttribute("user") == null) {

            // UPDATED: Redirect to login if not logged in
            response.sendRedirect("login.jsp");
            return; // Stop execution
        }

        // Optional: Get logged user (for future role-based logic)
        UserModel loggedUser = (UserModel) session.getAttribute("user");

        String roomType = request.getParameter("room_type");

        List<RoomModel> allRooms;

        // UPDATED: If user typed something → search
        if (roomType != null && !roomType.trim().isEmpty()) {

            // Call search method (uses LIKE '%text%')
            allRooms = RoomController.searchByType(roomType);

        } else {

            // If search empty → show all rooms
            allRooms = RoomController.getAllRoom();
        }
        
        request.setAttribute("allRooms", allRooms);

        RequestDispatcher dispatcher = 
                request.getRequestDispatcher("roomdetails.jsp");

        dispatcher.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}

