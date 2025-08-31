package map.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import map.beans.ContactBean;
import map.beans.FeedBack;
import map.beans.UserDetails;
import map.beans.VendorDetails;
import map.common.servlets.Contact;
import map.dbutils.DBConnection;

public class AdminDao {
	
	//method 1 AdminLoginUser
	public boolean adminLogin(String adminEmail, String adminPassword) {
		// TODO Auto-generated method stub
		return false;
	}
	
	// Method 2 for View Contact
	// create an ArrayList<Contact>
	/*
	 * fetch 1 row create object add ArrayList return ArrayList
	 */

	public ArrayList<ContactBean> allContacts() {
		ArrayList<ContactBean> contactList = new ArrayList<ContactBean>();

		Connection con = DBConnection.openConnection();
		PreparedStatement ps = null;
		ResultSet rs = null;

		ContactBean contact = null;

		String selectQuery = "select * from contact order by date desc";

		try {
			ps = con.prepareStatement(selectQuery);
			rs = ps.executeQuery();
			// id, name, email, phone, question, date

			while (rs.next()) {
				String name = rs.getString("name");
				String email = rs.getString("email");
				String phone = rs.getString("phone");
				String question = rs.getString("question");
				Date date = rs.getDate("date");
				int id = rs.getInt("id");

				// creating object of Contact bean
				contact = new ContactBean(name, email, phone, question, date);
				contact.setId(id);

				// adding object into ArrayList
				contactList.add(contact);

			}

		} catch (SQLException se) {

			se.printStackTrace();

		}

		finally {
			try {

				if (ps != null) {
					ps.close();
				}
				if (con != null) {
					con.close();
				}

			} catch (SQLException se) {
				se.printStackTrace();
			}
		}
		// returning ArrayList to the caller
		return contactList;

	}

	

	// Method 3 for view user

	public ArrayList<UserDetails> viewUser() {
		ArrayList<UserDetails> userList = new ArrayList<UserDetails>();

		Connection con = DBConnection.openConnection();
		PreparedStatement ps = null;
		ResultSet rs = null;

		UserDetails user = null;

		String selectQuery = "select * from user_details";

		try {
			ps = con.prepareStatement(selectQuery);
			rs = ps.executeQuery();

			while (rs.next()) {
				String email = rs.getString("email");
				String pass = rs.getString("password");
				String name = rs.getString("name");
				String phone = rs.getString("phone");
				String city = rs.getString("city");
				String profilePic = rs.getString("profile_pic");

				// Creating object of UserDetails bean
				user = new UserDetails(email, pass, name, phone, city, profilePic);

				// Adding object into ArrayList
				userList.add(user);
			}

		} catch (SQLException se) {
			se.printStackTrace();
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (con != null)
					con.close();
			} catch (SQLException se) {
				se.printStackTrace();
			}
		}

		// Returning user list
		return userList;
	}

	// Method 3 for view FeedBack
	public ArrayList<FeedBack> viewFeedBack() {
		ArrayList<FeedBack> feedbackList = new ArrayList<FeedBack>();

		Connection con = DBConnection.openConnection();
		PreparedStatement ps = null;
		ResultSet rs = null;

		FeedBack feedback = null;

		String selectQuery = "select * from feedback";

		try {
			ps = con.prepareStatement(selectQuery);
			rs = ps.executeQuery();
			// id, name, email, rating, review, date
			while (rs.next()) {
				String name = rs.getString("name");
				String email = rs.getString("email");
				String rating = rs.getString("rating");
				String review = rs.getString("review");
				Date date = rs.getDate("date");
				int id = rs.getInt("id");

				// Creating object of UserDetails bean
				feedback = new FeedBack(name, email, review, rating, date);
				feedback.setId(id);

				// Adding object into ArrayList
				feedbackList.add(feedback);
			}

		} catch (SQLException se) {
			se.printStackTrace();
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (con != null)
					con.close();
			} catch (SQLException se) {
				se.printStackTrace();
			}
		}

		// Returning user list
		return feedbackList;
	}

	// Method 4 for view Vendor
	public ArrayList<VendorDetails> viewVendor() {
		ArrayList<VendorDetails> vendorList = new ArrayList<VendorDetails>();

		Connection con = DBConnection.openConnection();
		PreparedStatement ps = null;
		ResultSet rs = null;

		VendorDetails vendor = null;

		String selectQuery = "select * from vendor_details";

		try {
			ps = con.prepareStatement(selectQuery);
			rs = ps.executeQuery();
			// email, password, name, phone, city, profile_pic
			while (rs.next()) {
				String email = rs.getString("email");
				String pass = rs.getString("password");
				String name = rs.getString("name");
				String phone = rs.getString("phone");
				String city = rs.getString("city");
				String profilePic = rs.getString("profile_pic");

				// Creating object of UserDetails bean
				vendor = new VendorDetails(email, pass, name, phone, city, profilePic);

				// Adding object into ArrayList
				vendorList.add(vendor);
			}

		} catch (SQLException se) {
			se.printStackTrace();
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (con != null)
					con.close();
			} catch (SQLException se) {
				se.printStackTrace();
			}
		}

		// Returning user list
		return vendorList;
	}

	// method for delete contact
	public int deleteContact(String[] array) {
		Connection con = DBConnection.openConnection();

		PreparedStatement ps = null;

		String deleteQuery = "delete from contact where id=?";

		int status = 0;

		try {
			ps = con.prepareStatement(deleteQuery);
			con.setAutoCommit(false); //
			for (int i = 0; i < array.length; i++) {
				int id = Integer.parseInt(array[i]);
				ps.setInt(1, id);

				// batch processing >- :When we have a huge amount of data
				ps.addBatch();
				// it will add all the in the buffer

			}

			int[] rowsStatus = ps.executeBatch();
			int flag = 0;
			for (int i = 0; i < rowsStatus.length; i++) {
				if (rowsStatus[i] < 0) {
					flag = 1;
					break;
				}
			}
			if (flag == 0) {
				status = 1;
				con.setAutoCommit(true);
			}

		} catch (SQLException se) {
			se.printStackTrace();
		}

		return status;
	}
	
	//method for delete feedback
	public int deleteFeedback(String[] array) {
		int status = 0;
		Connection con = DBConnection.openConnection();
		PreparedStatement ps = null;
		String deleteQuery = "DELETE FROM feedback WHERE id=?";

		try {
			ps = con.prepareStatement(deleteQuery);
			con.setAutoCommit(false); // Start transaction

			for (String idStr : array) {
				int id = Integer.parseInt(idStr);
				ps.setInt(1, id);
				ps.addBatch(); // Add to batch
			}

			int[] rowsStatus = ps.executeBatch();

			// Check if any failed
			boolean hasFailure = false;
			for (int i : rowsStatus) {
				if (i < 0) {
					hasFailure = true;
					break;
				}
			}

			if (!hasFailure) {
				con.commit(); // Explicit commit
				status = 1;
			} else {
				con.rollback(); // Rollback on failure
			}

		} catch (SQLException se) {
			se.printStackTrace();
			try {
				if (con != null) con.rollback(); // Rollback on error
			} catch (SQLException e) {
				e.printStackTrace();
			}
		} finally {
			try {
				if (ps != null) ps.close();
				if (con != null) con.setAutoCommit(true); // Restore auto-commit
				if (con != null) con.close();
			} catch (SQLException se) {
				se.printStackTrace();
			}
		}

		return status;
	}


}
