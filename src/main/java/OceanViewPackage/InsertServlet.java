package OceanViewPackage;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/InsertServlet")
@MultipartConfig
public class InsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String room_type = request.getParameter("room_type");
        String room_price = request.getParameter("room_price");

        // ✅ Get uploaded file
        Part filePart = request.getPart("room_image");
        String fileName = filePart.getSubmittedFileName();

        // ✅ Save image inside project folder
        String uploadPath = getServletContext().getRealPath("") + File.separator + "images" + File.separator + "rooms";

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        filePart.write(uploadPath + File.separator + fileName);

        boolean isTrue = RoomController.insertdata(room_type, room_price, fileName);

        if (isTrue) {
            response.getWriter().println("<script>alert('Data Insert Successful'); window.location.href='RoomsGetAll'</script>");
        } else {
            response.getWriter().println("<script>alert('Insert Failed'); window.location.href='insert.jsp'</script>");
        }
    }
}
