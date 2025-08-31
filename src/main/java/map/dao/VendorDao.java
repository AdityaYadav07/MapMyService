
package map.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import map.beans.Businessdetails;
import map.beans.UserDetails;
import map.beans.VendorDetails;
import map.dbutils.DBConnection;
import map.beans.Businessdetails;


public class VendorDao {

	  // method 1 Add vendor details
	public int registerVendor(VendorDetails vd) {
		int status = 0;

		Connection con = DBConnection.openConnection();

		String insertQuery = "insert into vendor_details(email, password, name, phone, city, profile_pic) value(?,?,?,?,?,?)";

		PreparedStatement ps = null;
		try {
			ps = con.prepareStatement(insertQuery);

			ps.setString(1, vd.getEmail());
			ps.setString(2, vd.getPassword());
			ps.setString(3, vd.getName());
			ps.setString(4, vd.getPhone());
			ps.setString(5, vd.getCity());
			ps.setString(6, vd.getProfile_pic());

			status = ps.executeUpdate();

		} catch (SQLException se) {
			se.printStackTrace();
		}
		return status;
	}

	   //method 2 vendor login 
	public boolean vendorLogin(String userEmail, String userPass) {
		Connection con = DBConnection.openConnection();

		String selectQuery = "select * from vendor_details where email=? and password=?";

		PreparedStatement ps = null;

		ResultSet rs = null; // It will hold the data returned by select query

		try {

			ps = con.prepareStatement(selectQuery);
			ps.setString(1, userEmail); // jo search krna h vo likhna hai
			ps.setString(2, userPass);

			System.out.println(ps);
			// code send this sql to db

			rs = ps.executeQuery(); // rs will hold the reference of the rows return by dbms

			if (rs.next() == true) {// if there will data then return true
				return true;
			}

		} catch (SQLException se) {
			se.printStackTrace();
		}

		finally {
			try {

				if (rs != null) {
					rs.close();
				}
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

		return true;
	}

	    //method 3 Add vendor profile
	public VendorDetails vendorProfile(String vendorEmail) {
		Connection con = DBConnection.openConnection();
		String selectQuery = "select * from vendor_details where email=?";

		PreparedStatement ps = null;

		ResultSet rs = null;

		VendorDetails vendor = null;// creating reference of bean class

		try {
			ps = con.prepareStatement(selectQuery);

			ps.setString(1, vendorEmail);

			System.out.println(ps);

			rs = ps.executeQuery();
			rs.next();// put the cursor on the row

			// email, password, name, phone, city, profile_pic
			String vendorName = rs.getString("name");// read column value

			String vendorPhone = rs.getString("phone");
			String vendorCity = rs.getString("city");
			String vendorPic = rs.getString("profile_pic");

			vendor = new VendorDetails();// creating bean class object
			vendor.setEmail(vendorEmail);
			vendor.setName(vendorName);
			vendor.setCity(vendorCity);
			vendor.setPhone(vendorPhone);
			vendor.setProfile_pic(vendorPic);

		} catch (SQLException se) {
			se.printStackTrace();
		}

		// finally
		finally {
			try {

				if (rs != null) {
					rs.close();
				}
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
		return vendor;
	}
	
	 //method 4 EditProfile
	public int editProfile(VendorDetails vendor) {
			int status = 0;
			Connection con = null;
			PreparedStatement ps = null;

			try {
				con = DBConnection.openConnection();
				String query = "UPDATE vendor_details SET phone = ?, city = ? WHERE email = ?";
				ps = con.prepareStatement(query);
				ps.setString(1, vendor.getPhone());
				ps.setString(2, vendor.getCity());
				ps.setString(3,vendor.getEmail());

				status = ps.executeUpdate();  // returns 1 if update succeeds

			} catch (SQLException e) {
				e.printStackTrace();
			} finally {
				try {
					if (ps != null) ps.close();
					if (con != null) con.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}

			return status;
		}
	

	// method 5 Add Business details
	public int addBusiness(Businessdetails bs) {
		int status = 0;

		Connection con = DBConnection.openConnection();

		String insertQuery = "insert into business_details(email, business_category, business_name, description, phone, address, gst_no, city,business_icon) value(?,?,?,?,?,?,?,?,?)";

		PreparedStatement ps = null;

		try {
			ps = con.prepareStatement(insertQuery);

			ps.setString(1, bs.getEmail()); 
			ps.setString(2, bs.getBusiness_category());
			ps.setString(3, bs.getBusiness_name());
			ps.setString(4, bs.getDescription());
			ps.setString(5, bs.getPhone());
			ps.setString(6, bs.getAddress());
			ps.setString(7, bs.getGst_no());
			ps.setString(8, bs.getCity());
			ps.setString(9, bs.getBusiness_icon());

			status = ps.executeUpdate();

		} catch (SQLException se) {
			se.printStackTrace();
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (con != null)
					con.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}

		return status;
	}
        
	//method 6 Add Location 
	public int addBusiness1(Businessdetails bs) {
		int status = 0;

		Connection con = DBConnection.openConnection();

		String insertQuery = "INSERT INTO business_details(email, business_category, business_name, description, phone, address, gst_no, city,business_icon) VALUES (?, ?, ?, ?, ?, ?, ?,?,?)";


		PreparedStatement ps = null;

		try {
			ps = con.prepareStatement(insertQuery);

			ps.setString(1, bs.getEmail());
			ps.setString(2, bs.getBusiness_category());
			ps.setString(3, bs.getBusiness_name());
			ps.setString(4, bs.getDescription());
			//ps.setString(5, bs.getLocation_lat());
			//ps.setString(6, bs.getLocation_long());

			ps.setString(5, bs.getPhone());
			ps.setString(6, bs.getAddress());
			ps.setString(7, bs.getGst_no());
			// ps.setString(10, bs.getBusiness_icon());
			// iconMap.get(business_category)
			ps.setString(8, bs.getCity());
		    ps.setString(9, bs.getBusiness_icon());


			status = ps.executeUpdate();

		} catch (SQLException se) {
			se.printStackTrace();
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (con != null)
					con.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}

		return status;
	}

	//method 7 update location
	public int updateLocation(String location_lat, String location_long, String vendorEmail) {
		Connection con = DBConnection.openConnection();

		PreparedStatement ps = null;

		String updateQuery = "update business_details set location_lat=?,location_long=? where email=?";

		int status = 0;
		try {
			ps = con.prepareStatement(updateQuery);

			ps.setString(1, location_lat);
			ps.setString(2, location_long);
			ps.setString(3, vendorEmail);

			System.out.println(ps);
			status = ps.executeUpdate();
		} catch (SQLException se) {
			se.printStackTrace();
		}

		return status;
	}
	
	//method 8 for Ajax Email Checking code
			public boolean checkEmail(String emailId) {
				
				Connection con=DBConnection.openConnection();
				PreparedStatement ps = null;
			    ResultSet rs = null;
			    String selectQuery="select email from vendor_details where email=?";
			    
			    try {
			    	ps=con.prepareStatement(selectQuery);
			    	ps.setString(1, emailId);
			    	System.out.println(ps);
			    	rs=ps.executeQuery();	
			    	if(rs.next())
			    	  {
			    		return true;
			    	  }
			    	}
			    
			    catch(SQLException se)
			    {
			    	se.printStackTrace();
			    }

				
				return false;
			}
			
			
			 // method 9 viewBusiness detail
		    public Businessdetails viewBusiness(String email) {
		        Connection con = DBConnection.openConnection();
		        String selectQuery = "SELECT * FROM business_details WHERE email=?";

		        PreparedStatement ps = null;
		        ResultSet rs = null;
		        Businessdetails business = null;

		        try {
		            ps = con.prepareStatement(selectQuery);
		            ps.setString(1, email);
		            rs = ps.executeQuery();

		            if (rs.next()) {
		                business = new Businessdetails();
		                business.setEmail(rs.getString("email"));
		                business.setBusiness_category(rs.getString("business_category"));
		                business.setBusiness_name(rs.getString("business_name"));
		                business.setDescription(rs.getString("description"));
		                business.setPhone(rs.getString("phone"));
		                business.setAddress(rs.getString("address"));
		                business.setGst_no(rs.getString("gst_no"));
		                business.setCity(rs.getString("city"));
		                business.setBusiness_icon(rs.getString("business_icon"));
		                business.setLocation_lat(rs.getString("location_lat"));
		                business.setLocation_long(rs.getString("location_long"));
		            }
		        } catch (SQLException se) {
		            se.printStackTrace();
		        } finally {
		            try {
		                if (rs != null) rs.close();
		                if (ps != null) ps.close();
		                if (con != null) con.close();
		            } catch (SQLException se) {
		                se.printStackTrace();
		            }
		        }

		        return business;
		    }
				
}
			
			
			
			
			
			


