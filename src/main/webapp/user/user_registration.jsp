<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MapMyService</title>
<!-- include all css here -->
<%@include file="/common/common_css.html" %>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js" integrity="sha512-v2CJ7UaYy4JwqLDIrZUI/4hqeoQieOmAZNXBeQyjo21dadnwR+8ZaIJVT8EE2iyI61OV8e6M8PP2/4hpQINQ/g==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
<!-- for AJAX -->
    <script>
    $(document).ready(function(){
    	
    	$("#email").change(function(){
			
    		 let userEmail=$(this).val()
    		    //alert(userEmail)
       
   $.ajax({

	url:"/MapMyService/User_registration",
	type:"GET",
	data:{"uEmail":userEmail},
	
	success:function(responseData){
	 // alert(responseData)
	if(responseData=="true")
		{
		$("#ajaxMsg").text("User Email Already Exists Please take Another One")
	//alert(userEmail+ " Already exists")
	
	  setTimeout(function(){

		$("#email").val("")
		$("#ajaxMsg").text("")
		},2000) 
		}//if close
		
		
		
	}//success  object function close

 })//ajax function close
 
    		    
 
    	})//on change close
  
    
    })//documentReady close

    
    </script>

<style>
  body {
    background-color: #f0f2f5;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  }

  .registration-box {
  background-color: #fff;
  margin: 40px auto;
  padding: 40px 30px;
  border-radius: 12px;

  /* ⬇️ Lower vertical offset and lighter shadow at bottom */
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.12);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.registration-box:hover {
  transform: translateY(-3px);
  box-shadow: 0 6px 18px rgba(0, 0, 0, 0.15);
}


  .input-group-text {
    background-color: #dc3545;
    color: #fff;
    border: none;
    border-radius: 8px 0 0 8px;
  }

  .form-control {
    border-radius: 8px;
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
    font-size: 1.8rem;
    margin-bottom: 30px;
    padding: 10px 0;
    border-radius: 8px;
  }

  .invalid-feedback {
    font-size: 0.875em;
  }
</style>


</head>
<body>
<div class="main-div">
<div class="container-fluid d-flex" style="background-color: orange">
<h1 class="text-dark" style="width: 100%; height: 10px; font-size: 24px; padding: 4px;"><marquee>MapMyService</marquee></h1>
</div>

<!-- header included here -->
<%@ include file="/common/header.html" %>
</div>


<!-- User Registration -->
<div class="container w-50 mx-auto registration-box">
<form action="/MapMyService/User_registration" method="post" enctype="multipart/form-data" novalidate class="needs-validation">

<h1 class="text-center bg-danger text-white">User Registration Form</h1>
<div class="input-group mb-1 mt-2">
  <span class="input-group-text"><i class="fa-solid fa-envelope"></i></span>
  <input type="email" name="email" class="form-control" placeholder="Enter Email" id="email" required>
 
  <span id="ajaxMsg" style="color: red; font-size: 10px"></span>
  
  <div class="invalid-feedback">
        Please Provide Email.
      </div>
</div>
<div class="input-group mb-1 mt-2">
  <span class="input-group-text"><i class="fa-solid fa-key"></i></i></span>
  <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
  <div class="invalid-feedback">
        Please Provide Password.
      </div>
</div>
<div class="input-group">
  <span class="input-group-text"><i class="fa-solid fa-user"></i></span>
  <input type="text" name="name" aria-label="name" class="form-control" placeholder="Enter Name" required>
  <div class="invalid-feedback">
        Please Provide Name.
      </div>
</div>
<div class="input-group mb-1 mt-2">
  <span class="input-group-text"><i class="fa-solid fa-phone"></i></span>
  <input type="number" name="phone" class="form-control" placeholder="Enter Phone Number" required>
  <div class="invalid-feedback">
        Please Provide Phone Number.
      </div>
</div>
<div class="input-group mb-1 mt-2">
  <span class="input-group-text"><i class="fa-solid fa-city"></i></span>
  <input type="city" name="city" class="form-control" placeholder="Enter Your City" required>
  <div class="invalid-feedback">
        Please Provide City.
      </div>
</div>
<div class="input-group mt-1">
  <span class="input-group-text"><i class="fa-regular fa-image"></i></i></span>
  <input type="file" name="profile_pic" class="form-control" placeholder="Profile-pic" required>
   <div class="invalid-feedback">
        Please Provide Userpic.
      </div>
</div><br>
<div class="text-center mb-5">
<button class="btn btn-danger"><i class="fa-solid fa-lock"></i> Submit</button>
</div>
</form>
</div>

<!-- footer include here -->
<%@ include file="/common/footer.jsp" %>
<script src="/MapMyService/javascript/validation.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
</body>
</html>