<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="map.beans.*"%>
<%@page import="java.util.*"%>
<%@page import="map.dao.*"%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Contact</title>
<style type="text/css">
</style>
<%@include file="/common/common_css.html"%>

</head>
<body>
	<%
	String adminEmail = (String) session.getAttribute("sessionKey");
	String adminRole = (String) session.getAttribute("role");

	if (adminEmail != null) {

		AdminDao dao = new AdminDao();
		ArrayList<ContactBean> contactList = dao.allContacts();

		int size = contactList.size();//it will return size of array list
	%>
	<%@include file="/admin/admin_header.html"%>
	<div class="main-div">

		<div class="container-fluid" style="margin-top: 80px;">
			<h2 style="text-align: center;">Contact Details</h2>
		</div>

		<div style="margin: auto;">
			<form action="/MapMyService/DeleteContact" method="post">
				<%
				if (size > 0) {
				%>
				<table class="table">
					<thead>
						<tr>
							<th scope="col">Select</th>

							<th scope="col">SerialNumber</th>
							<th scope="col">Name</th>
							<th scope="col">Email</th>
							<th scope="col">Contact Date</th>
							<th scope="col">Phone</th>
							<th scope="col">Question</th>
						</tr>
					</thead>
					<tbody>
						<%
						for (ContactBean c : contactList) {
							int id = c.getId();
						%>
						<tr>
							<td><input type="checkbox" name="chk"
								class="form-check-input" value="<%=id%>"></td>
							<td scope="row"><%=c.getId()%></td>

							<td scope="row"><%=c.getName()%></td>
							<td scope="row"><%=c.getEmail()%></td>
							<td scope="row"><%=c.getPhone()%></td>
							<td scope="row"><%=c.getDate()%></td>
							<td scope="row"><%=c.getQuestion()%></td>

						</tr>
						<%
						}
						%>

					</tbody>
				</table>
				<div class="text-center">
					<button class="btn btn-danger">DeleteContact</button>
				</div>
			</form> <br><br>


			<%
			} else {
			%>

			<h2 style="text-align: center;">-----No Contact !!!! ----</h2>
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
	RequestDispatcher rd = request.getRequestDispatcher("/admin/admin_login.jsp");
	rd.forward(request, response);
	}
	%>
</body>
</html>