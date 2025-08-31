package map.user.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import map.beans.FeedBack;

import map.dao.UserDao;


@WebServlet("/User_feedback")
public class User_feedback extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
       public User_feedback() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{   
		String userEmail=request.getParameter("email");
		String userName=request.getParameter("name"); 
		String userRating=request.getParameter("rating");
		String userReview=request.getParameter("review");
		
		java.util.Date d=new java.util.Date();
		System.out.println("date id" +d);
		
		long dt=d.getTime();
		java.sql.Date sd=new java.sql.Date(dt);
		System.out.println("sql date is" +sd);
		
		//create object of Bean class
		FeedBack c=new FeedBack(userEmail,userName,userRating,userReview,sd);
		//create object of Dao class
	UserDao dao=new UserDao();
		
		int status= dao.addFeedback(c);
		if(status>0)
		{
			request.setAttribute("message", "Thankyou for Giving Feedback.");
			RequestDispatcher rd=request.getRequestDispatcher("/user/user_feedback.jsp");
			rd.forward(request, response);
			
		}
	}

}
