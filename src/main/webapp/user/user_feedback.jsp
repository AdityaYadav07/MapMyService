<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MapMyService</title>
<!-- include all css here -->
<%@include file="/common/common_css.html"%>

<style>
   body {
  background: #f0f2f5;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.login-wrapper {
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 40px 15px;
  min-height: 90vh;
}

.feedback-box {
  background: #fff;
  padding: 40px 30px;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15); /* subtle shadow */
  margin: 50px auto;
  max-width: 600px;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.feedback-box:hover {
  transform: translateY(-4px);
  box-shadow: 0 12px 24px rgba(0, 0, 0, 0.18);
}

select.form-control,
textarea.form-control {
  border-radius: 8px !important;
}

h1 {
  font-size: 1.8rem;
  margin-bottom: 30px;
}


.input-group-text {
  background-color: #dc3545;
  color: white;
  border: none;
  border-radius: 8px 0 0 8px;
}

.btn-danger {
  border-radius: 30px;
  padding: 10px 30px;
  font-weight: bold;
  transition: background-color 0.3s ease;
}

.btn-danger:hover {
  background-color: #bb2d3b;
}

h1 {
  font-size: 2rem;
  margin-bottom: 30px;
  color: #333;
  text-align: center;
}

.invalid-feedback {
  font-size: 0.875em;
}

  </style>
</head>
<body>
	<%
	String userEmail = (String) session.getAttribute("sessionKey");
	String userRole = (String) session.getAttribute("role");
	if (userEmail != null && userRole.equals("user")) {
	%>
	<div class="main-div">
		<div class="container-fluid d-flex" style="background-color: orange">
			<h1 class="text-dark"
				style="width: 100%; height: 30px; font-size: 24px; padding: 4px;">
				<marquee>MapMyService</marquee>
			</h1>
		</div>

		<!-- header included here -->
		<%@ include file="/user/user_header.html"%>
	</div>

	<!-- feedback form -->

	<div class="feedback-box">
		<form action="/MapMyService/User_feedback" method="post" novalidate
			class="needs-validation">
			<h1 class="text-center bg-danger text-white">Feel Free to give
				Feedback</h1>
			<div class="input-group mb-1 mt-2">
				<span class="input-group-text"><i class="fa-solid fa-user"></i></span>
				<input type="email" name="email" class="form-control"
					placeholder="Enter Email" required>
				<div class="invalid-feedback">Please Provide Email.</div>
			</div>
			<br>
			<div class="input-group">
				<span class="input-group-text"><i class="fa-solid fa-person"></i></span>
				<input type="text" name="name" aria-label="name"
					class="form-control" placeholder="Enter Name" required>
				<div class="invalid-feedback">Please Provide Name.</div>
			</div>
			<br>
			<div>
				<select name="rating" class="form-control"
					style="width: 100%; border-radius: 5px mx-auto;" required>
					<option value="" disabled selected>Select Stars</option>
					<option value="onestar">★ </option>
					<option value="twostar">★★ </option>
					<option value="threestar">★★★ </option>
					<option value="fourstar">★★★★ </option>
					<option value="fivestar">★★★★★ </option>
				</select><br>
				<div class="invalid-feedback">Please Provide Rating.</div>
			</div>
			<div class="textarea mb-2">
				<textarea placeholder="Review" class="form-control" name="review"
					style="width: 100%; border-radius: 5px;" required></textarea>
				<div class="invalid-feedback">Please Provide Review.</div>
			</div>
			<div class="text-center mb-2">
				<button class="btn btn-danger">
					<i class="fa-solid fa-lock"></i> Submit
				</button>
			</div>
		</form>

		<%
		String errorMessage = (String) request.getAttribute("message");
		if (errorMessage != null) {
		%>
		<span
			style="color: red; font-size: 20px; margin-left: 60px; text-align: center;">
			<%=errorMessage%>
		</span>
		<%
		}
		%>

	</div>

	<!-- footer include here -->
	<%@ include file="/common/footer.jsp"%>
	<%
	} else {
	request.setAttribute("message", "Unauthorised Access.");
	RequestDispatcher rd = request.getRequestDispatcher("/user/user_login.jsp");
	rd.forward(request, response);
	}
	%>
	<script src="/MapMyService/javascript/validation.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
		crossorigin="anonymous"></script>
</body>
</html>