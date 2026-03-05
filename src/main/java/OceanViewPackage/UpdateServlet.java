package OceanViewPackage;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/UpdateServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,   // 2MB
    maxFileSize = 1024 * 1024 * 10,        // 10MB
    maxRequestSize = 1024 * 1024 * 50      // 50MB
)
public class UpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String room_no = request.getParameter("room_no");
        String room_type = request.getParameter("room_type");
        String room_price = request.getParameter("room_price");

        // ================= FILE HANDLING (UPDATED PART) =================
        Part filePart = request.getPart("room_image");
        String fileName = filePart.getSubmittedFileName();

        String uploadPath = getServletContext().getRealPath("") 
                + File.separator + "uploads";

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        // Default = existing image
        String room_image = request.getParameter("existing_image");

        // If new file selected
        if (fileName != null && !fileName.trim().isEmpty()) {

            // UPDATED: Rename file to prevent overwrite & caching issues
            String newFileName = System.currentTimeMillis() + "_" + fileName;

            filePart.write(uploadPath + File.separator + newFileName);

            room_image = newFileName;
        }

        boolean isTrue = RoomController.updatedata(room_no, room_type, room_price, room_image);

        if (isTrue) {
            List<RoomModel> roomdetails = RoomController.getById(room_no);
            request.setAttribute("roomdetails", roomdetails);

            PrintWriter out = response.getWriter();
            out.println("<script>alert('Data Update Successful');");
            out.println("window.location.href='RoomsGetAll';</script>");
        } else {
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
        }
    }
}
