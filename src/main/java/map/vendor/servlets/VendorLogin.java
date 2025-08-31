package map.vendor.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import map.dao.VendorDao;


@WebServlet("/VendorLogin")
public class VendorLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public VendorLogin() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String vendorEmail=request.getParameter("email").trim();
		String vendorPassword=request.getParameter("password");
		
		 System.out.println("email:- " +vendorEmail+ " pass:- " +vendorPassword); 
		 
		 //UserDetails user=new UserDetails();
			//no need of bean class object as there is less date
			
			VendorDao vd=new VendorDao();
			boolean loginStatus=vd.vendorLogin(vendorEmail,vendorPassword);
			
			if(loginStatus==true)
			{   

				HttpSession hs=request.getSession(); //it will create session
				  hs.setAttribute("sessionKey", vendorEmail);
				  hs.setAttribute("role", "vendor");

				  
				response.sendRedirect("/MapMyService/vendor/vendor_home.jsp");
			}
			else {
				request.setAttribute("message", "Invalid Credentials.");
				RequestDispatcher rd=request.getRequestDispatcher("/vendor/vendor_login.jsp");
				rd.forward(request, response);
			}
	}

}