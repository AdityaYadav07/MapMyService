package map.user.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import map.beans.UserDetails;
import map.dao.UserDao;

@WebServlet("/UserEditProfile")
public class UserEditProfile extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public UserEditProfile() {
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String cityName = request.getParameter("city");
		String phoneNumber = request.getParameter("phone");

		HttpSession hs = request.getSession(false);

		String userEmail = (String) hs.getAttribute("sessionKey");

		UserDetails user = new UserDetails();
		user.setCity(cityName);
		user.setPhone(phoneNumber);
		user.setEmail(userEmail);

		UserDao dao = new UserDao();
		int status = dao.editProfile(user);
		if (status > 0) {
			response.sendRedirect("/MapMyService/user/user_edit_profile.jsp");
		}
	}
}
