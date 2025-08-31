<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MapMyService</title>
<!-- include all css here -->
<%@include file="/common/common_css.html" %>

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

.login-box {
  background: #fff;
  padding: 40px 30px;
  border-radius: 12px;
  width: 100%;
  max-width: 420px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.login-box:hover {
  transform: translateY(-5px);
  box-shadow: 0 15px 40px rgba(0, 0, 0, 0.25);
}

.form-control {
  border-radius: 8px;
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
	String msg = (String) request.getAttribute("message");
	if (msg != null) {
	%>
	<div class="alert alert-primary alert-dismissible fade show"
		role="alert"
		style="width: 60%; margin: auto; margin-top: 20px; box-shadow: 0px 0px 60px rgba(255, 0, 0, 0.8);">
		<strong>Please Put Correct ID or PassWord</strong>
		<%=msg%>
		<button type="button" class="btn-close" data-bs-dismiss="alert"
			aria-label="Close"></button>
	</div>
	<%
	}
	%>
	
<div class="main-div">
<div class="container-fluid d-flex" style="background-color: orange">
<h1 class="text-dark" style="width: 100%; height: 10px; font-size: 24px; padding: 4px;"><marquee>MapMyService</marquee></h1>
</div>

<!-- header included here -->
<%@ include file="/common/header.html" %>
</div>

<!-- Adminlogin Page -->

<div class="login-wrapper">
    <div class="login-box">
<h1 style="text-align: center;"> Admin Login</h1>
<div class="mb-4">
<form action="/MapMyService/AdminLogin" method="post" novalidate="novalidate" class="needs-validation">
<div class="input-group mb-2 mt-2">
  <span class="input-group-text"><i class="fa-solid fa-user"></i></span>
  <input type="email" name="email" class="form-control" placeholder="Enter Email" required="required">
  <div class="invalid-feedback">
        Please Provide Email.
      </div>
</div>
<div class="input-group mb-2 mt-2">
  <span class="input-group-text"><i class="fa-solid fa-key"></i></span>
  <input type="password" name="password" class="form-control" placeholder="Enter Password" required="required">
  <div class="invalid-feedback">
        Please Provide Password.
      </div>
</div>
<div class="text-center">
<button class="btn btn-danger mb-5"><i class="fa-solid fa-lock"></i> Submit</button>
</div>
</form>
</div>
</div>
</div>

<!-- footer include here -->
<%@ include file="/common/footer.jsp" %>
<script src="/MapMyService/javascript/validation.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
</body>
</html>