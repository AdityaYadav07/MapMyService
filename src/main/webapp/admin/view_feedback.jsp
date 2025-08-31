<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="map.beans.*"%>
<%@page import="java.util.*"%>
<%@page import="map.dao.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View FeedBack</title>
<%@include file="/common/common_css.html"%>
</head>
<body>



	<%
	String adminEmail = (String) session.getAttribute("sessionKey");
	String adminRole = (String) session.getAttribute("role");

	if (adminEmail != null) {

		AdminDao dao = new AdminDao();
		ArrayList<FeedBack> feedbackList = dao.viewFeedBack();

		int size = feedbackList.size();//it will return size of array list
	%>
	<%@include file="/admin/admin_header.html"%>
	<div class="main-div">

		<div class="container-fluid" style="margin-top: 80px;">
			<h2 style="text-align: center;">FeedBack Details</h2>
		</div>

		<div style="margin: auto;">
		<form action="/MapMyService/DeleteFeedback" method="post">
			<%
			if (size > 0) {
			%>
			<table class="table">
				<thead>
					<tr>
						<th scope="col">Serial Number</th>
						<th scope="col">Name</th>
						<th scope="col">Email</th>
						<th scope="col">Rating</th>
						<th scope="col">Review</th>
						<th scope="col">Date</th>
					</tr>
				</thead>
				<tbody>
					<%
					for (FeedBack feedback : feedbackList) {
						int id = feedback.getId();
					%>
					<tr>
					<td><input type="checkbox" name="chk"
								class="form-check-input" value="<%=id%>"></td>
							<td scope="row"><%=feedback.getId()%></td>
							
							
						<td scope="row"><%=feedback.getId()%></td>
						<td scope="row"><%=feedback.getName()%></td>
						<td scope="row"><%=feedback.getEmail()%></td>
						<td scope="row"><%=feedback.getRating()%></td>
						<td scope="row"><%=feedback.getReview()%></td>
						<td scope="row"><%=feedback.getDate()%></td>

					</tr>
					<%
					}
					%>

				</tbody>
			</table>
			<div class="text-center">
					<button class="btn btn-danger">DeleteFeedback</button>
				</div>
				</form>  <br><br>
			<%
			} else {
			%>

			<h2 style="text-align: center;">-----No Feedback !!!! ----</h2>
			<%
			}
			%>
		</div>

	</div>
	<%@include file="/common/footer.jsp"%>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
		crossorigin="anonymous"></script>
	<%
	} else {
	request.setAttribute("message", "😎UnAuthorised Access");
	RequestDispatcher rd = request.getRequestDispatcher("/admin/admin_home.jsp");
	rd.forward(request, response);
	}
	%>


</body>
</html>