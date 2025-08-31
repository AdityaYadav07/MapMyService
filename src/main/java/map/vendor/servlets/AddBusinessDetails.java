package map.vendor.servlets;

import java.io.IOException;
import java.util.TreeMap;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import map.beans.Businessdetails;
import map.dao.VendorDao;

@WebServlet("/AddBusinessDetails")
public class AddBusinessDetails extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public AddBusinessDetails() {
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// email, business_category, business_name, description, location_lat,
		// location_long, phone, address, gst_no, business_icon
		String email = request.getParameter("email");
		String business_category = request.getParameter("business_category");
		String business_name = request.getParameter("business_name");
		String description = request.getParameter("description");
	//	String location_la = request.getParameter("location_la");
	//	String location_long = request.getParameter("location_long");
		String phone = request.getParameter("phone");
		String address = request.getParameter("address");
		String gst_no = request.getParameter("gst_no");
		String city = request.getParameter("city");
	 //String business_icon = request.getParameter("business_icon");

		TreeMap<String, String> iconMap = new TreeMap<>();

		iconMap.put("shop", "fa-solid fa-shop");
		iconMap.put("school", "fa-solid fa-school");
		iconMap.put("hospital", "fa-solid fa-hospital");
		iconMap.put("hotel", "fa-solid fa-hotel");
		iconMap.put("resturant", "fa-solid fa-utensils");
		iconMap.put("private_office", "fa-solid fa-building");
		iconMap.put("other", "fa-solid fa-location-dot");

		HttpSession hs = request.getSession(false);
		String vendorEmail = (String) hs.getAttribute("sessionKey");

		Businessdetails bs = new Businessdetails(vendorEmail, business_category, business_name, description, phone,
				address, gst_no, iconMap.get(business_category), city);

		System.out.println(email + " " + business_category + " " + business_name + " " + description + " " + phone + " " + address + " " + gst_no + " "+ city);

		VendorDao dao = new VendorDao();

		int status = dao.addBusiness(bs);
		if (status > 0) {
			response.sendRedirect("/MapMyService/vendor/add_location.jsp");
		}

	}

}