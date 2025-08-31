package map.vendor.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import map.dao.VendorDao;

@WebServlet("/AddLocation")
public class AddLocation extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public AddLocation() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String location_lat = request.getParameter("lat");
		String location_long = request.getParameter("long");
		
		
		HttpSession hs = request.getSession(false);
		String vendorEmail = (String) hs.getAttribute("sessionKey");
		
		VendorDao dao=new VendorDao();
		int status= dao.updateLocation(location_lat,location_long, vendorEmail);
		if (status>0) {
			response.sendRedirect("/MapMyService/vendor/vendor_home.jsp");
		

	}

	}
}
