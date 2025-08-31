package map.user.servlets;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import map.beans.UserDetails;
import map.dao.UserDao;

@MultipartConfig
@WebServlet("/User_registration")
public class User_registration extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public User_registration() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{   
		
		
		response.setContentType("text/html");
		PrintWriter pw=response.getWriter(); // with the help of pw we can print data in browser
		
		String emailId=request.getParameter("uEmail");
		System.out.println("EmailId of user is: "+emailId);
		
		UserDao dao=new UserDao();
		boolean status=dao.checkEmail(emailId);
		if(status==true)
			/*pw.print("Email Id Already Exists Please take another one.");*/
			 pw.print(status);
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String userEmail=request.getParameter("email");
		String userPassword=request.getParameter("password");
		String userName=request.getParameter("name"); 
		String userPhone=request.getParameter("phone");
		String userCity=request.getParameter("city");
	
		
		/*
		 * System.out.println("Email is: " +userEmail);
		 * System.out.println("Password is: "+userPassword);
		 * System.out.println("Name is: "+userName);
		 * System.out.println("Phone is: "+userPhone);
		 * System.out.println("City is: "+userCity);
		 */
		
		
		Part p=request.getPart("profile_pic");
		String imageName=p.getSubmittedFileName();
		System.out.println("upload image name is:" +imageName);
		
		
		//to find the path of server where website is getting hosted
		ServletContext sc=getServletContext();   //creating object of ServletContext
		
		String serverPath=sc.getRealPath("");
		System.out.println("serverPath is:" +serverPath);
		
		String folderName="userPic";
		
		String fullPath=serverPath+folderName;
		File f=new File(fullPath);
		if(f.exists()==false)
		{
			f.mkdir(); //it will create folder of userPicName
			System.out.println("folder created");
		}
		
		String DBPath=folderName+File.separator+imageName;
		//uploading image into userPic folder
		String imagePathForServer=fullPath+File.separator+imageName;
		p.write(imagePathForServer);
		System.out.println("Image Upload on server");
		//img upload code end here
		
		//user Registration code for database
		UserDetails user=new UserDetails(userEmail, userPassword, userName, userPhone, userCity, DBPath);
		UserDao dao=new UserDao();
		
		int status=dao.registerUser(user);
		if(status>0)
		{
			response.sendRedirect("/MapMyService/user/user_login.jsp");
		}
		
	}

}
