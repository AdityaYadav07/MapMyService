package map.dbutils;
import java.sql.*;
import java.util.ResourceBundle;//to read data from properties File
public class DBConnection {
	
	
	private static Connection con;
	
	private static ResourceBundle rb;
	public static Connection openConnection()
	
	{
		
		try {
			
			//creating object of ResourceBundle with file reference
			
			rb=ResourceBundle.getBundle("map/dbutils/db_info");
			
			String dbUser=rb.getString("app.dbUserId");//read data from properties file
			String dbUserPass=rb.getString("app.dbUserPass");
			String dbUrl=rb.getString("app.dbUrl");
			System.out.println("userId is "+dbUser);
			
			System.out.println(rb);
			
			Class.forName("com.mysql.cj.jdbc.Driver");
			//con=DriverManager.getConnection("jdbc:mysql://localhost:3306/vocal_db","root","gola");
			
			con=DriverManager.getConnection(dbUrl,dbUser,dbUserPass);
			
		}
		
		catch(ClassNotFoundException |SQLException cse)
		{
			cse.printStackTrace();
		}
		return con;
		
		
	}
}
	
/*
 * public static void main(String[] args) { Connection con=openConnection();
 * System.out.println(con); } }
 */