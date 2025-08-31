<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MapMyService</title>
<!-- include all css here -->
<%@include file="/common/common_css.html" %>

<script>

function checkAlpha(event)
{
//console.log(event)//it is an object->property-value and functions
let data=event.target.value//fetch the value from name text field

const regEx=/^[a-zA-Z ]*$/	

//^means start of string and$means End * means 0 or more times
if(!regEx.test(data))
{
event.target.value=data.replace(/[^a-zA-Z ]/g, '');//^means apart from these charachers

Swal.fire({
	  title: "Format Error",
	  text: "Only Alphabets are allowed",
	  icon: "error"
	});

}

}//function close checkAlpha

function checkDigit(event) {
    let data = event.target.value;
//1
  
    if (event.key === "Backspace" || event.key === "Delete" || event.key === "ArrowLeft" || event.key === "ArrowRight") {
        return;
    }

    
    if (data.length > 10 && event.key !== "Backspace" && event.key !== "Delete") {
        alert("Only 10 digits are allowed");
        event.preventDefault();  //if will prevent the task to execute
        return;
    }

   
    const regEx = /^[0-9]*$/;
    if (!regEx.test(data + event.key)) {
       // alert("Only digits are allowed");
       Swal.fire({
	  title: "Number Format Error",
	  text: "Only Number are allowed",
	  icon: "error"
	});
        event.preventDefault();  
    }
    
}
  
  </script>
  
  
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
  body {
    background-color: #f4f6f9;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  }

  .main-div {
    padding-bottom: 20px;
  }

  .container h1 {
    border-radius: 5px;
    padding: 10px;
    margin-bottom: 20px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
  }

  form {
    background-color: #fff;
    padding: 25px;
    border-radius: 8px;
    box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
    margin-top: 30px;
  }

  .input-group,
  .textarea {
    margin-bottom: 15px;
  }

  .form-control {
    border-radius: 4px;
    box-shadow: inset 0 1px 2px rgba(0, 0, 0, 0.1);
  }

  .btn-danger {
    padding: 10px 30px;
    font-weight: 500;
    border-radius: 4px;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease-in-out;
  }

  .btn-danger:hover {
    transform: translateY(-2px);
    background-color: #c82333;
  }

  .text-danger {
    font-size: 18px;
    color: red;
  }
</style>

</head>
<body>
<div class="main-div">
<div class="container-fluid d-flex" style="background-color: orange">
<h1 class="text-dark" style="width: 100%; height: 30px; font-size: 24px; padding: 4px;"><marquee>MapMyService</marquee></h1>
</div>

<!-- header included here -->
<%@ include file="/common/header.html" %>
</div>

<!-- contactUs -->
<div class="container w-50 mx-auto mb-5">
<form action="/MapMyService/Contact" method="post" enctype="multipart/form-data" novalidate class="needs-validation">
<h1 class="text-center bg-danger text-white">Feel Free to ReachUs</h1>
<div class="input-group">
  <span class="input-group-text"><i class="fa-solid fa-person"></i></span>
  <input type="text" name="name" aria-label="name" class="form-control" placeholder="Enter Name" oninput="checkAlpha(event)" required>
  <div class="invalid-feedback">
        Please Provide Name.
      </div>
</div>
<div class="input-group mb-1 mt-2">
  <span class="input-group-text"><i class="fa-solid fa-user"></i></span>
  <input type="email" name="email" class="form-control" placeholder="Enter Email" required>
  <div class="invalid-feedback">
        Please Provide Email.
      </div>
</div>
<div class="input-group mb-1 mt-2">
  <span class="input-group-text"><i class="fa-solid fa-phone"></i></span>
  <input type="number" name="phone" class="form-control" placeholder="Enter Phone Number" maxlength="10" onkeydown="checkDigit(event)" required>
  <div class="invalid-feedback">
        Please Provide Phone Number.
      </div>
</div>
<div class="textarea mb-2">
<textarea placeholder="Review" class="form-control" name="review" style="width: 100%; border-radius: 5px;" required></textarea>
<div class="invalid-feedback">
        Please Provide Review.
      </div>
</div>
<div class="text-center mb-2">
<button class="btn btn-danger"><i class="fa-solid fa-lock"></i> Submit</button>
</div>
</form>

<%
String errorMessage=(String)request.getAttribute("message");
if(errorMessage != null)
{
%>
<span style="color: red; font-size: 20px; margin-left: 60px">
<%=errorMessage %>
</span>
<%} %>

</div>

<!-- footer include here -->
<%@ include file="/common/footer.jsp" %>
<script src="/MapMyService/javascript/validation.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
</body>
</html>