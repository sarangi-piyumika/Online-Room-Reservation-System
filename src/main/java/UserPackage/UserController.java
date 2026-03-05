package UserPackage;

import java.sql.Connection;

import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import OceanViewPackage.DBConnection;

public class UserController {

	//Connect DB
	private static boolean isSuccess;
	private static Connection con =null;
	private static Statement stmt =null;
	private static ResultSet rs =null;
	
	//Insert Data Function
	public static boolean insertdata(String name, String email, String password, String phone, String address, String nic, String role) {
			
		boolean isSuccess = false;
		
		try {
			
	        // 🔴 1. Check duplicate email
	        if (isEmailExists(email)) {
	            return false;
	        }

	        // 🔴 2. Phone must be at least 10 digits
	        if (!phone.matches("[0-9]{10,}")) {
	            return false;
	        }

	        // 🔴 3. NIC must be exactly 10 digits
	        if (!nic.matches("[0-9]{10}")) {
	            return false;
	        }
			
			//DB Connection call
			con=DBConnection.getConnection();
			stmt=con.createStatement();
				
			//SQL Query
			String sql = "insert into user values(0,'"+name+"','"+email+"','"+password+"','"+phone+"','"+address+"','"+nic+"','"+role+"')";
			int rs = stmt.executeUpdate(sql);
			if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	//Login Validation
	public static List<UserModel> loginValidate (String email, String password){
		
		ArrayList<UserModel> user = new ArrayList<>();
		
		try {
			//DB Connection Call
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql = "select * from user where " + "email= '"+email+"' and password= '"+password+"'";
			
			rs = stmt.executeQuery(sql);
			
			if(rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String email1 = rs.getString(3);
				String pass = rs.getString(4);
				String phone = rs.getString(5);
				String address = rs.getString(6);
				String nic = rs.getString(7);
				String role = rs.getString(8);
				
				UserModel u = new UserModel(id,name,email1,pass,phone,address,nic,role);
				
				user.add(u);
				
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return user;
	}
	
	//Display User
	public static List<UserModel> userProfile (String Id) {
		int convertID = Integer.parseInt(Id);
		
		ArrayList<UserModel> user = new ArrayList<>();
		
		try {
			//DB Connection Call
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql = "select * from user where id= '"+convertID+"'";
			rs = stmt.executeQuery(sql);
			
			if(rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String email = rs.getString(3);
				String password = rs.getString(4);
				String phone = rs.getString(5);
				String address = rs.getString(6);
				String nic = rs.getString(7);
				String role = rs.getString(8);
				
				UserModel u = new UserModel(id,name,email,password,phone,address,nic,role);
				
				user.add(u);
				
			}
		}catch(Exception e) {
		e.printStackTrace();
	}
	return user;
	}
	
	//User Profile Update
	public static boolean updateprofile(String id,String name,String email, String password, String phone, String address, String nic, String role) {
		try {
			//DB Connection call
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql = "update user set name='"+name+"',email='"+email+"',password='"+password+"',phone='"+phone+"',address='"+address+"',nic='"+nic+"',role='"+role+"'" 
					+ "where id='"+id+"'";
			
			int rs = stmt.executeUpdate(sql);
			
			if(rs>0) {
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
	
	//GetByID
	public static List<UserModel> getById (String Id){
		
		int convertedID = Integer.parseInt(Id);
		
		ArrayList <UserModel> user = new ArrayList<>();
		
		try {
			//DB Connection call
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql = "select * from user where id = '"+convertedID+"'";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String email = rs.getString(3);
				String password = rs.getString(4);
				String phone = rs.getString(5);
				String address = rs.getString(6);
				String nic = rs.getString(7);
				String role = rs.getString(8);
				
				UserModel u = new UserModel(id,name,email,password,phone,address,nic,role);
				
				user.add(u);		
				}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return user;
	}
	
	//User Profile Delete
	public static boolean deleteAccount(String id) {
		int convID = Integer.parseInt(id);
		try {
			//DB Connection call
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			String sql = "delete from user where id ='"+convID+"'";

			int rs = stmt.executeUpdate(sql);
			
			if(rs>0) {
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
	
	//Email CHeck
	public static boolean isEmailExists(String email) {

	    boolean exists = false;

	    try {
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();

	        String sql = "select * from user where email = '" + email + "'";
	        rs = stmt.executeQuery(sql);

	        if (rs.next()) {
	            exists = true;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return exists;
	}
	
}
