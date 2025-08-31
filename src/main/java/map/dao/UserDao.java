package map.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import map.beans.Businessdetails;
import map.beans.FeedBack;
import map.beans.UserDetails;
import map.dbutils.DBConnection;

public class UserDao {
		
		
		
	//Method 1 for user Feedback
		public int addFeedback(FeedBack c) {
			// TODO Auto-generated method stub
			
			int status=0;
			
			//create connection with database
			Connection con=DBConnection.openConnection();
			String insertQuery="insert into feedback(email, name, rating, review, date) values(?,?,?,?,?)";
			
			PreparedStatement ps=null;  //responsible to communicate with database tables
			
			try {
				
				ps=con.prepareStatement(insertQuery);
				//it passes the query to mysql and compiler compile the query
				//and ps hold the address of compiled query
				
				//code for inserting data into the table
				ps.setString(1,c.getEmail() );
				ps.setString(2,c.getName() );
				ps.setString(3,c.getRating() );
				ps.setString(4,c.getReview() );
				ps.setDate(5,c.getDate() );
				System.out.println(ps); //for sql testing
				//method calling for executing insert query
				
				status=ps.executeUpdate();
				
				
				
			}
			catch(SQLException se)
			{
				se.printStackTrace();
			}
			
			
			
			return status;
		}

		//Method 2 for user Registration
		public int registerUser(UserDetails user) {
		    int status = 0;
		    Connection con = DBConnection.openConnection();
		    String insertQuery = "INSERT INTO user_details(email, password, name, phone, city, `profile_pic`) VALUES (?, ?, ?, ?, ?, ?)";

		    try (PreparedStatement ps = con.prepareStatement(insertQuery)) {
		        ps.setString(1, user.getEmail());
		        ps.setString(2, user.getPassword());
		        ps.setString(3, user.getName());
		        ps.setString(4, user.getPhone());
		        ps.setString(5, user.getCity());
		        ps.setString(6, user.getProfile_pic());

		        // ✅ Execute the query to insert the user
		        status = ps.executeUpdate();

		        System.out.println("User inserted into DB: " + user.getEmail());
		    } catch (SQLException se) {
		        se.printStackTrace();
		    }
		    return status;
		}
        
		
		//Method 3 for UserLogin
		public boolean userLogin(String userEmail, String userPassword) {
			
			Connection con=DBConnection.openConnection();
			String selectQuery="select * from user_details where email=? and password=?";
			PreparedStatement ps=null; 
			ResultSet rs=null; //it will hold the data reutrn by select query
			
			try {
				ps=con.prepareStatement(selectQuery);
				ps.setString(1, userEmail);
				ps.setString(2, userPassword);
				System.out.println(ps);
				//code to send this SQL to database
				rs=ps.executeQuery(); //rs will hold the reference of the rows return by dbms
				if(rs.next()==true) //if there will data
				{
					return true;
				}
				
			}
			
			catch(SQLException se)
			{
				se.printStackTrace();
			}
			
			finally {
				
				try {
					
					if(rs!=null) 
						rs.close();
					
					if(ps!=null)
						ps.close();
					
					if(con!=null)
						con.close();
					
				}
				
				catch(SQLException se)
				{
					se.printStackTrace();
				}
				
			}
			
			return false;
		}
		
		//method 4 for userProfile
		
		public UserDetails userProfile(String userEmail)
		{
			//email, password, name, phone, city, profile_pic
			Connection con=DBConnection.openConnection();
			String selectQuery="select * from user_details where email=?";
			PreparedStatement ps=null;
			ResultSet rs=null;
			
			UserDetails user=null; //creating reference of bean class
			try {
				ps=con.prepareStatement(selectQuery);
				ps.setString(1, userEmail);
				System.out.println(ps);
				
				rs=ps.executeQuery();
				rs.next(); //to put the cursor in that row
				
				String userName=rs.getString("name");  //read the column value
				String userPhone=rs.getString("phone");
				String userCity=rs.getString("city");
				String userPic=rs.getString("profile_pic");
				
				user=new UserDetails(); //creating bean class object
				
				user.setCity(userCity);
				user.setEmail(userEmail);
				user.setName(userName);
				user.setPhone(userPhone);
				user.setProfile_pic(userPic);
				
			}
			catch(SQLException se)
			{
				se.printStackTrace();
			}
			
			//finally code here
			
			return user;
			
			
		}
      
		 //method 5 EditProfile
		public int editProfile(UserDetails user) {
				int status = 0;
				Connection con = null;
				PreparedStatement ps = null;

				try {
					con = DBConnection.openConnection();
					String query = "UPDATE user_details SET phone = ?, city = ? WHERE email = ?";
					ps = con.prepareStatement(query);
					ps.setString(1, user.getPhone());
					ps.setString(2, user.getCity());
					ps.setString(3, user.getEmail());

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

		

		
		//method 6 view map
		
		public ArrayList<Businessdetails> viewAllBusiness() {
		    ArrayList<Businessdetails> businessList = new ArrayList<>();
		    Connection con = DBConnection.openConnection();
		    PreparedStatement ps = null;
		    ResultSet rs = null;

		    String selectQuery = "SELECT * FROM business_details";

		    try {
		        ps = con.prepareStatement(selectQuery);
		        rs = ps.executeQuery();

		        while (rs.next()) {
		            String email = rs.getString("email");
		            String business_category = rs.getString("business_category");
		            String business_name = rs.getString("business_name");
		            String description = rs.getString("description");
		            String location_lat = rs.getString("location_lat");
		            String location_long = rs.getString("location_long");
		            String phone = rs.getString("phone");
		            String address = rs.getString("address");
		            String gst_no = rs.getString("gst_no");
		            String city = rs.getString("city");
		            String business_icon = rs.getString("business_icon");

		            Businessdetails b = new Businessdetails(email, business_category, business_name, description,
		                    location_lat, location_long, phone, address, gst_no, city, business_icon);

		            businessList.add(b);
		        }
		    } catch (SQLException se) {
		        se.printStackTrace();
		    } finally {
		        try {
		            if (ps != null) ps.close();
		            if (con != null) con.close();
		        } catch (SQLException se) {
		            se.printStackTrace();
		        }
		    }

		    return businessList;
		}
		
		
		//method for Ajax Email Checking code
		public boolean checkEmail(String emailId) {
			
			Connection con=DBConnection.openConnection();
			PreparedStatement ps = null;
		    ResultSet rs = null;
		    String selectQuery="select email from user_details where email=?";
		    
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
		  
		  
	
		 
}
