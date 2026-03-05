package BookingPackage;

public class BookingModel {

	private int booking_id;
	private String user_id;
	private String room_no;
	private String checkin_date;
	private String checkout_date;
	private String adults;
	private String children;
	private String total_days;
	private String total_amount;
	private String booking_date;
	private String guest_name;
	private String guest_address;
	private String guest_contact;
	private String room_type;
	
	// 1. For normal list (10 parameters, used in getAllBooking)
	public BookingModel(int booking_id, String user_id, String room_no,
	        String checkin_date, String checkout_date,
	        String adults, String children,
	        String total_days, String total_amount,
	        String booking_date) {

	    this.booking_id = booking_id;
	    this.user_id = user_id;
	    this.room_no = room_no;
	    this.checkin_date = checkin_date;
	    this.checkout_date = checkout_date;
	    this.adults = adults;
	    this.children = children;
	    this.total_days = total_days;
	    this.total_amount = total_amount;
	    this.booking_date = booking_date;
	}

	// 2. For full booking details (14 parameters, used in getFullBookingDetails)
	public BookingModel(int booking_id, String user_id,
	        String guest_name, String guest_address, String guest_contact,
	        String room_no, String room_type,
	        String checkin_date, String checkout_date,
	        String adults, String children, String total_days,
	        String booking_date, String total_amount) {

	    this.booking_id = booking_id;
	    this.user_id = user_id;

	    this.guest_name = guest_name;
	    this.guest_address = guest_address;
	    this.guest_contact = guest_contact;

	    this.room_no = room_no;
	    this.room_type = room_type;

	    this.checkin_date = checkin_date;
	    this.checkout_date = checkout_date;
	    this.adults = adults;
	    this.children = children;
	    this.total_days = total_days;

	    this.booking_date = booking_date;
	    this.total_amount = total_amount;
	}

	public int getBooking_id() {
		return booking_id;
	}

	public void setBooking_id(int booking_id) {
		this.booking_id = booking_id;
	}

	public String getUser_id() {
		return user_id;
	}

	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}

	public String getRoom_no() {
		return room_no;
	}

	public void setRoom_no(String room_no) {
		this.room_no = room_no;
	}

	public String getCheckin_date() {
		return checkin_date;
	}

	public void setCheckin_date(String checkin_date) {
		this.checkin_date = checkin_date;
	}

	public String getCheckout_date() {
		return checkout_date;
	}

	public void setCheckout_date(String checkout_date) {
		this.checkout_date = checkout_date;
	}

	public String getAdults() {
		return adults;
	}

	public void setAdults(String adults) {
		this.adults = adults;
	}

	public String getChildren() {
		return children;
	}

	public void setChildren(String children) {
		this.children = children;
	}

	public String getTotal_days() {
		return total_days;
	}

	public void setTotal_days(String total_days) {
		this.total_days = total_days;
	}

	public String getTotal_amount() {
		return total_amount;
	}

	public void setTotal_amount(String total_amount) {
		this.total_amount = total_amount;
	}

	public String getBooking_date() {
		return booking_date;
	}

	public void setBooking_date(String booking_date) {
		this.booking_date = booking_date;
	}
	public String getGuest_name() {
	    return guest_name;
	}

	public void setGuest_name(String guest_name) {
	    this.guest_name = guest_name;
	}

	public String getGuest_address() {
	    return guest_address;
	}

	public void setGuest_address(String guest_address) {
	    this.guest_address = guest_address;
	}

	public String getGuest_contact() {
	    return guest_contact;
	}

	public void setGuest_contact(String guest_contact) {
	    this.guest_contact = guest_contact;
	}

	public String getRoom_type() {
	    return room_type;
	}

	public void setRoom_type(String room_type) {
	    this.room_type = room_type;
	}
	
	
	
}
