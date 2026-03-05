package OceanViewPackage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class RoomController {

    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    // ================= INSERT =================
    public static boolean insertdata(String room_type, String room_price, String room_image) {

        boolean isSuccess = false;

        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            String sql = "INSERT INTO room VALUES (0, '" + room_type + "', '" + room_price + "', '" + room_image + "')";

            int result = stmt.executeUpdate(sql);

            if (result > 0) {
                isSuccess = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }

    // ================= GET BY ID =================
    public static List<RoomModel> getById(String Id) {

        int convertedID = Integer.parseInt(Id);
        ArrayList<RoomModel> room = new ArrayList<>();

        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            String sql = "SELECT * FROM room WHERE room_no = '" + convertedID + "'";

            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                int room_no = rs.getInt(1);
                String room_type = rs.getString(2);
                String room_price = rs.getString(3);
                String room_image = rs.getString(4);

                RoomModel rm = new RoomModel(room_no, room_type, room_price, room_image);
                room.add(rm);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return room;
    }

    // ================= GET ALL =================
    public static List<RoomModel> getAllRoom() {

        ArrayList<RoomModel> rooms = new ArrayList<>();

        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            String sql = "SELECT * FROM room";

            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                int room_no = rs.getInt(1);
                String room_type = rs.getString(2);
                String room_price = rs.getString(3);
                String room_image = rs.getString(4);

                RoomModel rm = new RoomModel(room_no, room_type, room_price, room_image);
                rooms.add(rm);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rooms;
    }

    // ================= UPDATE =================
    public static boolean updatedata(String room_no, String room_type, 
            String room_price, String room_image) {

		boolean isSuccess = false;
		
		try {
		con = DBConnection.getConnection();
		stmt = con.createStatement();
		
		String sql = "UPDATE room SET room_type='" + room_type +
		"', room_price='" + room_price +
		"', room_image='" + room_image +
		"' WHERE room_no='" + room_no + "'";
		
		int rs = stmt.executeUpdate(sql);
		
		if (rs > 0) {
			isSuccess = true;
		} else {
			isSuccess = false;
		}
		
		} catch (Exception e) {
			e.printStackTrace();
		}
		
			return isSuccess;
		}

    

    // ================= DELETE =================
    public static boolean deletedata(String room_no) {

        boolean isSuccess = false;
        int convID = Integer.parseInt(room_no);

        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            String sql = "DELETE FROM room WHERE room_no='" + convID + "'";

            int result = stmt.executeUpdate(sql);

            if (result > 0) {
                isSuccess = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }
    
 // ================= SEARCH BY ROOM TYPE (TEXT SEARCH) =================
    public static List<RoomModel> searchByType(String roomType) {

        ArrayList<RoomModel> rooms = new ArrayList<>();

        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            String sql;

            if (roomType == null || roomType.trim().isEmpty()) {

                // If nothing typed → show all rooms
                sql = "SELECT * FROM room";

            } else {

                // NEW: Using LIKE for partial search
                sql = "SELECT * FROM room WHERE room_type LIKE '%" 
                        + roomType + "%'";
            }

            rs = stmt.executeQuery(sql);

            while (rs.next()) {

                int room_no = rs.getInt(1);
                String room_type = rs.getString(2);
                String room_price = rs.getString(3);
                String room_image = rs.getString(4);

                RoomModel rm = new RoomModel(room_no, room_type, room_price, room_image);
                rooms.add(rm);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rooms;
    }
    
}
