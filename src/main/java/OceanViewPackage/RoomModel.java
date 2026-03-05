package OceanViewPackage;

public class RoomModel {
	private int room_no;
	private String room_type;
	private String room_price;
	private String room_image;
	
	public RoomModel(int room_no, String room_type, String room_price, String room_image) {
		super();
		this.room_no = room_no;
		this.room_type = room_type;
		this.room_price = room_price;
		this.room_image = room_image;
	}

	public int getRoom_no() {
		return room_no;
	}

	public void setRoom_no(int room_no) {
		this.room_no = room_no;
	}

	public String getRoom_type() {
		return room_type;
	}

	public void setRoom_type(String room_type) {
		this.room_type = room_type;
	}

	public String getRoom_price() {
		return room_price;
	}

	public void setRoom_price(String room_price) {
		this.room_price = room_price;
	}
	public String getRoom_image() {
		return room_image;
	}

	public void setRoom_image(String room_image) {
		this.room_image = room_image;
	}

}
