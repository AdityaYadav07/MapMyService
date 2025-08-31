<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@page import="map.beans.*"%>

<%@page import="java.util.*"%>

<%@page import="map.dao.*"%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>View User</title>

<%@include file="/common/common_css.html"%>

</head>

<body>



	<%
	String adminEmail = (String) session.getAttribute("sessionKey");

	String adminRole = (String) session.getAttribute("role");

	if (adminEmail != null) {

		AdminDao dao = new AdminDao();

		ArrayList<UserDetails> userList = dao.viewUser();

		int size = userList.size();//it will return size of array list
	%>

	<%@include file="/admin/admin_header.html"%>

	<div class="main-div">



		<div class="container-fluid" style="margin-top: 80px;">

			<h2 style="text-align: center;">User Details</h2>

		</div>



		<div style="margin: auto;">

			<%
			if (size > 0) {
			%>

			<table class="table">

				<thead>

					<tr>

						<th scope="col">Email</th>

						<th scope="col">Password</th>

						<th scope="col">Phone</th>

						<th scope="col">City</th>

						<th scope="col">Profile Pic</th>

					</tr>

				</thead>

				<tbody>

					<%
					for (UserDetails user : userList) {
					%>

					<tr>

						<td scope="row"><%=user.getEmail()%></td>

						<td scope="row"><%=user.getPassword()%></td>

						<td scope="row"><%=user.getPhone()%></td>

						<td scope="row"><%=user.getCity()%></td>

						<td scope="row"><%=user.getProfile_pic()%></td>



					</tr>

					<%
					}
					%>



				</tbody>

			</table> <br><br>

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

	request.setAttribute("message", "😎Unauthorised Access");

	RequestDispatcher rd = request.getRequestDispatcher("/admin/admin_login.jsp");

	rd.forward(request, response);

	}
	%>



</body>

</html>