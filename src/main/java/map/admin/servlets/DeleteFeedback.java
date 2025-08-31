package map.admin.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import map.dao.AdminDao;

@WebServlet("/DeleteFeedback")
public class DeleteFeedback extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public DeleteFeedback() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String[] ids = request.getParameterValues("chk");

		if (ids != null) {
			AdminDao dao = new AdminDao();
			int status = dao.deleteFeedback(ids); // <-- make sure this method exists and is correct
			if (status > 0) {
				response.sendRedirect("/MapMyService/admin/view_feedback.jsp");
			} else {
				response.sendRedirect("/MapMyService/admin/view_feedback.jsp?msg=deleteFailed");
			}
		} else {
			// No feedback selected
			response.sendRedirect("/MapMyService/admin/view_feedback.jsp?msg=noSelection");
		}
	}
}
