package map.common.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
/*import javax.servlet.RequestDispatcher;*/
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import map.beans.ContactBean;
import map.dao.CommonDao;

/**
 * Servlet implementation class Contact
 */
@WebServlet("/Contact")
public class Contact extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Contact() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String userName=request.getParameter("name"); 
		String userEmail=request.getParameter("email");
		String userPhone=request.getParameter("phone");
		String userReview=request.getParameter("review");
		
		java.util.Date d=new java.util.Date();
		System.out.println("date id" +d);
		
		long dt=d.getTime();
		java.sql.Date sd=new java.sql.Date(dt);
		System.out.println("sql date is" +sd);
		
		//create object of Bean class
		ContactBean c=new ContactBean(userName,userEmail,userPhone,userReview,sd);
		//create object of Dao class
		CommonDao dao=new CommonDao();
		
		int status= dao.addContact(c);
		if(status>0)
		{
			request.setAttribute("message", "Thankyou for Contacting Us.");
			RequestDispatcher rd=request.getRequestDispatcher("/jsp/contact.jsp");
			rd.forward(request, response);
			
		}
	}

}
