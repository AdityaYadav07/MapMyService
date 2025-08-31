package map.vendor.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import map.beans.VendorDetails;
import map.dao.VendorDao;

@WebServlet("/VendorEditProfile")
public class VendorEditProfile extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String cityName = request.getParameter("city");
		String phoneNumber = request.getParameter("phone");

		HttpSession hs = request.getSession(false);
		if (hs == null || hs.getAttribute("sessionKey") == null) {
			response.sendRedirect("/MapMyService/vendor/vendor_login.jsp");
			return;
		}

		String vendorEmail = (String) hs.getAttribute("sessionKey");

		VendorDetails vendor = new VendorDetails();
		vendor.setCity(cityName);
		vendor.setPhone(phoneNumber);
		vendor.setEmail(vendorEmail);

		VendorDao dao = new VendorDao();
		int status = dao.editProfile(vendor);

		if (status > 0) {
			response.sendRedirect("/MapMyService/vendor/vendor_edit_profile.jsp?msg=success");
		} else {
			response.sendRedirect("/MapMyService/vendor/vendor_edit_profile.jsp?msg=fail");
		}
	}
}
