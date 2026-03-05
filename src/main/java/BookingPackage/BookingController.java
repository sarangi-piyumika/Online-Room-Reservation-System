package BookingPackage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class BookingController {

	//Connect DB
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	//Insert Data Function
	public static boolean insertdata(String user_id, String room_no, String checkin_date, String checkout_date,
			String adults, String children, String total_days, String total_amount, String booking_date) {
		boolean isSuccess = false;
		try {
			//DB Connection Call
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			// 🔥 STEP 1: Check if room is already booked for overlapping dates
	        String checkSql = "SELECT * FROM bookings WHERE room_no = ? "
	                + "AND (checkin_date < ? AND checkout_date > ?)";

	        PreparedStatement checkStmt = con.prepareStatement(checkSql);
	        checkStmt.setString(1, room_no);
	        checkStmt.setString(2, checkout_date);
	        checkStmt.setString(3, checkin_date);

	        ResultSet checkRs = checkStmt.executeQuery();

	        if (checkRs.next()) {
	            // ❌ Room already booked
	            return false;
	        }

	        // 🔥 STEP 2: Insert booking if no overlap
	        String insertSql = "INSERT INTO bookings (user_id, room_no, checkin_date, checkout_date, adults, children, total_days, total_amount, booking_date) "
	                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

	        PreparedStatement pstmt = con.prepareStatement(insertSql);
	        pstmt.setString(1, user_id);
	        pstmt.setString(2, room_no);
	        pstmt.setString(3, checkin_date);
	        pstmt.setString(4, checkout_date);
	        pstmt.setString(5, adults);
	        pstmt.setString(6, children);
	        pstmt.setString(7, total_days);
	        pstmt.setString(8, total_amount);
	        pstmt.setString(9, booking_date);

	        int rs = pstmt.executeUpdate();

	        if (rs > 0) {
	            isSuccess = true;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return isSuccess;
	}
	
	//Get By ID
	public static List<BookingModel> getById (String Booking_id){
		int convertedID = Integer.parseInt(Booking_id);
		
		ArrayList <BookingModel> booking = new ArrayList<>();
		
		try {
			//DBConnection
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql = "select * from bookings where booking_id = '"+convertedID+"'";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int booking_id = rs.getInt(1);
				String user_id = rs.getString(2);
				String room_no = rs.getString(3);
				String checkin_date = rs.getString(4);
				String checkout_date = rs.getString(5);
				String adults = rs.getString(6);
				String children = rs.getString(7);
				String total_days = rs.getString(8);
				String total_amount = rs.getString(9);
				String booking_date = rs.getString(10);
				
				BookingModel bk = new BookingModel(booking_id,user_id,room_no,checkin_date,checkout_date,adults,children,total_days,total_amount,booking_date);
				booking.add(bk);
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return booking;
	}
	
	//Get All Data
	public static List<BookingModel> getAllBooking (){
		
		ArrayList <BookingModel> bookings = new ArrayList<>();
		
		try {
			//DBConnection
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql = "select * from bookings";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int booking_id = rs.getInt(1);
				String user_id = rs.getString(2);
				String room_no = rs.getString(3);
				String checkin_date = rs.getString(4);
				String checkout_date = rs.getString(5);
				String adults = rs.getString(6);
				String children = rs.getString(7);
				String total_days = rs.getString(8);
				String total_amount = rs.getString(9);
				String booking_date = rs.getString(10);
				
				BookingModel bk = new BookingModel(booking_id,user_id,room_no,checkin_date,checkout_date,adults,children,total_days,total_amount,booking_date);
				bookings.add(bk);
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return bookings;
	}
	
	// NEW METHOD: Get Bookings By User ID
		public static List<BookingModel> getBookingsByUserId(String userId) {
			
			ArrayList <BookingModel> bookings = new ArrayList<>();
			
			try {
				//DBConnection
				con=DBConnection.getConnection();
				stmt=con.createStatement();
				
				//Query - Filter by user_id
				String sql = "select * from bookings where user_id = '"+userId+"' order by booking_date desc";
				
				System.out.println("getBookingsByUserId SQL: " + sql); // For debugging
				
				rs = stmt.executeQuery(sql);
				
				while(rs.next()) {
					int booking_id = rs.getInt(1);
					String user_id = rs.getString(2);
					String room_no = rs.getString(3);
					String checkin_date = rs.getString(4);
					String checkout_date = rs.getString(5);
					String adults = rs.getString(6);
					String children = rs.getString(7);
					String total_days = rs.getString(8);
					String total_amount = rs.getString(9);
					String booking_date = rs.getString(10);
					
					BookingModel bk = new BookingModel(booking_id,user_id,room_no,checkin_date,checkout_date,adults,children,total_days,total_amount,booking_date);
					bookings.add(bk);
				}
				
				System.out.println("Found " + bookings.size() + " bookings for user ID: " + userId);
				
			}
			catch(Exception e) {
				e.printStackTrace();
			}
			return bookings;
		}
	
	//Update Data
	//Update Data - FIXED VERSION
		public static boolean updatedata(String booking_id, String user_id, String room_no, String checkin_date, String checkout_date,
				String adults, String children, String total_days, String total_amount, String booking_date) {
			boolean isSuccess = false; // Local variable instead of static
			try {
				//DBConnection
				con=DBConnection.getConnection();
				stmt=con.createStatement();
				
				// 🔥 STEP 1: Check overlapping bookings (EXCLUDING current booking)
		        String checkSql = "SELECT * FROM bookings WHERE room_no = ? "
		                + "AND booking_id != ? "
		                + "AND (checkin_date < ? AND checkout_date > ?)";

		        PreparedStatement checkStmt = con.prepareStatement(checkSql);
		        checkStmt.setString(1, room_no);
		        checkStmt.setString(2, booking_id);
		        checkStmt.setString(3, checkout_date);
		        checkStmt.setString(4, checkin_date);

		        ResultSet checkRs = checkStmt.executeQuery();

		        if (checkRs.next()) {
		            // ❌ Overlapping booking exists
		            return false;
		        }

		        // 🔥 STEP 2: Perform update
		        String updateSql = "UPDATE bookings SET "
		                + "user_id=?, room_no=?, checkin_date=?, checkout_date=?, "
		                + "adults=?, children=?, total_days=?, total_amount=?, booking_date=? "
		                + "WHERE booking_id=?";

		        PreparedStatement pstmt = con.prepareStatement(updateSql);
		        pstmt.setString(1, user_id);
		        pstmt.setString(2, room_no);
		        pstmt.setString(3, checkin_date);
		        pstmt.setString(4, checkout_date);
		        pstmt.setString(5, adults);
		        pstmt.setString(6, children);
		        pstmt.setString(7, total_days);
		        pstmt.setString(8, total_amount);
		        pstmt.setString(9, booking_date);
		        pstmt.setString(10, booking_id);

		        int rs = pstmt.executeUpdate();

		        if (rs > 0) {
		            isSuccess = true;
		        }

		    } catch (Exception e) {
		        e.printStackTrace();
		    }

		    return isSuccess;
		}
	
	//Delete Data
	public static boolean deletedata(String booking_id) {
		int convID = Integer.parseInt(booking_id);
		try {
			//DBConnection
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			String sql = "delete from bookings where booking_id='"+convID+"'";
			int rs = stmt.executeUpdate(sql);
			if(rs > 0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	//View Full Booking Details (JOIN with user & room) - FIXED with correct column names
		public static List<BookingModel> getFullBookingDetails(String booking_id){

		    ArrayList<BookingModel> bookingList = new ArrayList<>();
		    PreparedStatement pstmt = null;

		    try{
		        System.out.println("=== INSIDE getFullBookingDetails ===");
		        System.out.println("Parameter booking_id: '" + booking_id + "'");
		        
		        con = DBConnection.getConnection();
		        
		        // FIXED: Changed column names to match your database
		        // Assuming your user table has: id (or uid), name, address, phone/contact/mobile
		        // You need to check your actual column names in the user table
		        String sql = "SELECT b.booking_id, b.user_id, "
		                + "u.name AS guest_name, u.address AS guest_address, u.phone AS guest_contact, "  // Changed 'contact' to 'phone'
		                + "b.room_no, r.room_type, "
		                + "b.checkin_date, b.checkout_date, "
		                + "b.adults, b.children, b.total_days, "
		                + "b.booking_date, b.total_amount "
		                + "FROM bookings b "
		                + "JOIN user u ON b.user_id = u.id "  // Changed from u.user_id to u.id (or whatever your primary key is)
		                + "JOIN room r ON b.room_no = r.room_no "
		                + "WHERE b.booking_id = ?";
		        
		        System.out.println("SQL Query: " + sql);
		        
		        pstmt = con.prepareStatement(sql);
		        pstmt.setString(1, booking_id);
		        rs = pstmt.executeQuery();

		        while(rs.next()){
		            int id = rs.getInt("booking_id");
		            String user_id = rs.getString("user_id");
		            String guest_name = rs.getString("guest_name");
		            String guest_address = rs.getString("guest_address");
		            String guest_contact = rs.getString("guest_contact");
		            String room_no = rs.getString("room_no");
		            String room_type = rs.getString("room_type");
		            String checkin_date = rs.getString("checkin_date");
		            String checkout_date = rs.getString("checkout_date");
		            String adults = rs.getString("adults");
		            String children = rs.getString("children");
		            String total_days = rs.getString("total_days");
		            String booking_date = rs.getString("booking_date");
		            String total_amount = rs.getString("total_amount");

		            BookingModel booking = new BookingModel(
		                    id,
		                    user_id,
		                    guest_name,
		                    guest_address,
		                    guest_contact,
		                    room_no,
		                    room_type,
		                    checkin_date,
		                    checkout_date,
		                    adults,
		                    children,
		                    total_days,
		                    booking_date,
		                    total_amount
		            );

		            bookingList.add(booking);
		        }
		        
		        System.out.println("Number of bookings found: " + bookingList.size());

		    } catch(Exception e){
		        System.out.println("EXCEPTION in getFullBookingDetails:");
		        e.printStackTrace();
		    } finally {
		        // Close resources
		        try {
		            if (rs != null) rs.close();
		            if (pstmt != null) pstmt.close();
		            if (con != null) con.close();
		        } catch (Exception e) {
		            e.printStackTrace();
		        }
		    }

		    return bookingList;
		}

	
}
