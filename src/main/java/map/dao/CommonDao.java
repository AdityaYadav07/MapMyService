package map.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import map.beans.ContactBean;
import map.beans.FeedBack;
import map.beans.UserDetails;
import map.dbutils.DBConnection;

public class CommonDao {
	
	//View All Feedback Methods
	
	public ArrayList<FeedBack> allFeedBacks()
	{
		Connection con=DBConnection.openConnection();
		PreparedStatement ps=null;
		ResultSet rs=null;
		
		ArrayList<FeedBack>feedbackList=new ArrayList();
		
		
	String selectQuery="select f.name,f.rating,f.review,f.date,u.profile_pic from feedback f,user_details u where f.email=u.email order by f.date desc limit 6";
	try {
		ps=con.prepareStatement(selectQuery);
		rs=ps.executeQuery();
		while(rs.next())
		{
			String name=rs.getString("name");
			String rating=rs.getString("rating");
			String review=rs.getString("review");
			String pic_name=rs.getString("profile_pic");
			
			//UserDetails onj to set pic
			UserDetails user=new UserDetails();
			user.setProfile_pic(pic_name);
			
			//Feedback bean obj to set Feedback details along with pic
			
			FeedBack feedback=new FeedBack();
			feedback.setName(name);
			feedback.setRating(rating);
			feedback.setReview(review);
			feedback.setUser(user);  //HAS-A-Relation
			
			//Adding feedback object into ArrayList
			feedbackList.add(feedback);
			  
		}
	}catch(SQLException se)
	{
		se.printStackTrace();
	}
	//finaly code here
	return feedbackList;
}

	//method of Add Contact 
	public int addContact(ContactBean c) {
		// TODO Auto-generated method stub
		
		int status=0;
		
		//create connection with database
		Connection con=DBConnection.openConnection();
		String insertQuery="insert into contact(name, email, phone, question, date) values(?,?,?,?,?)";
		
		PreparedStatement ps=null;  //responsible to communicate with database tables
		
		try {
			
			ps=con.prepareStatement(insertQuery);
			//it passes the query to mysql and compiler compile the query
			//and ps hold the address of compiled query
			
			//code for inserting data into the table
			ps.setString(1,c.getName() );
			ps.setString(2,c.getEmail() );
			ps.setString(3,c.getPhone() );
			ps.setString(4,c.getQuestion() );
			ps.setDate(5,c.getDate() );
			System.out.println(ps); //for sql testing
			//method calling for executing insert query
			
			status=ps.executeUpdate();
			
			
			
		}
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		finally {
			
			try {

				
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
		
		
		
		return status;
	}

	
	
}
