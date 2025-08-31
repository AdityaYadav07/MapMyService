
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="map.beans.*"%>
<%@page import="map.dao.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Business Details</title>
<%@include file="/common/common_css.html"%>
<style>
html, body {
	height: 100%;
}

.main-container {
	min-height: 100%;
	display: flex;
	flex-direction: column;
}

.content {
	flex: 1;
}
</style>
</head>
<body
	style="background-image: url('/MapMyService/images/homeuser.jpg'); background-size: cover; background-repeat: no-repeat;">
	<%
	String vendorEmail = (String) session.getAttribute("sessionKey");
	

	if (vendorEmail != null) {
		VendorDao dao=new VendorDao();
		VendorDetails vendor=dao.vendorProfile(vendorEmail);
		
	%>
	%>
	<%@include file="/vendor/vendor_header.html"%>
	<div class="main-container mt-5 mb-5">
		<div class="content">

			<div class="d-flex justify-content-center align-items-center"
				style="min-height: 100vh;">
				<div class="w-50 bg-light p-4 rounded shadow" style="opacity: 0.95;">
					<form action="/MapMyService/AddBusinessDetails" method="post"
						novalidate="novalidate" class="needs-validation">
						<div class="row mb-2">
							<label for="inputEmail3" class="col-sm-2 col-form-label">VendorEmail</label>
							<div class="col-sm-10">
								<input type="email" class="form-control" id="inputEmail3"
									placeholder="Enter your vendoremail" required="required"
									name="email" value="<%=vendor.getEmail() %>">
								<div class="invalid-feedback">Please provide Email.</div>
							</div>
						</div>


						<div class="row mb-2">
							<label for="inputBusinessName" class="col-sm-2 col-form-label">Business
								Name</label>
							<div class="col-sm-10">
								<input type="text" class="form-control" id="inputBusinessName"
									placeholder="Enter your business name" required="required"
									name="business_name">
								<div class="invalid-feedback">Please provide name.</div>
							</div>
						</div>


					<!-- 	 <div class="row mb-2">
							<label for="inputLongitude" class="col-sm-2 col-form-label">Longitude</label>
							<div class="col-sm-10">
								<input type="text" class="form-control" id="inputLongitude"
									placeholder="Enter longitude" required="required"
									name="location_long">
								<div class="invalid-feedback">Please provide Longitude.</div>
							</div>
						</div>

						<div class="row mb-2">
							<label for="inputLatitude" class="col-sm-2 col-form-label">Latitude</label>
							<div class="col-sm-10">
								<input type="text" class="form-control" id="inputLatitude"
									placeholder="Enter latitude" required="required"
									name="location_la">
								<div class="invalid-feedback">Please provide Latitude.</div>
							</div>
						</div> 
 -->



						<div class="row mb-2">
							<label for="inputCategory" class="col-sm-2 col-form-label">Category</label>
							<div class="col-sm-10">
								<select class="form-select" id="inputCategory"
									name="business_category" required="required">
									<option selected disabled value="">Select</option>
									<option value="school">School</option>
									<option value="hotel">Hotel</option>
									<option value="shop">Shop</option>
									<option value="private_office">Office</option>
									<option value="restaurent">Restaurant</option>
									<option value="other">Other</option>
								</select>
								<div class="invalid-feedback">Please select.</div>
							</div>
						</div>

						<div class="row mb-2">
							<label for="inputDescription" class="col-sm-2 col-form-label">Description</label>
							<div class="col-sm-10">
								<textarea class="form-control" id="inputDescription" rows="3"
									required="required" placeholder="Enter a brief description"
									name="description"></textarea>
								<div class="invalid-feedback">Please provide Description.</div>
							</div>
						</div>

						<div class="row mb-2">
							<label for="inputPhone" class="col-sm-2 col-form-label">Phone</label>
							<div class="col-sm-10">
								<input type="tel" class="form-control" id="inputPhone"
									placeholder="Enter your phone number" required="required"
									name="phone">
								<div class="invalid-feedback">Please provide Phone.</div>
							</div>
						</div>

						<div class="row mb-2">
							<label for="inputCity" class="col-sm-2 col-form-label">City</label>
							<div class="col-sm-10">
								<input type="text" class="form-control" id="inputCity"
									placeholder="Enter your city" required="required" name="city">
								<div class="invalid-feedback">Please provide City.</div>
							</div>
						</div>

						<div class="row mb-2">
							<label for="inputAddress" class="col-sm-2 col-form-label">Address</label>
							<div class="col-sm-10">
								<textarea class="form-control" id="inputAddress" rows="3"
									required="required" placeholder="Enter your address"
									name="address"></textarea>
								<div class="invalid-feedback">Please provide Address.</div>
							</div>
						</div>

						<div class="row mb-2">
							<label for="inputGST" class="col-sm-2 col-form-label">GST
								No</label>
							<div class="col-sm-10">
								<input type="text" class="form-control" id="inputGST"
									placeholder="Enter GST number" required="required"
									name="gst_no">
								<div class="invalid-feedback">Please provide a valid GST
									Number.</div>
							</div>
						</div>

						<div class="row mb-2">
							<div class="col-sm-10 offset-sm-2">
								<button type="submit" class="btn btn-primary">Submit</button>
							</div>
						</div>

					</form>
				</div>
			</div>
		</div>
	</div>
	<%@include file="/common/footer.jsp"%>
	<%
	} else {
	request.setAttribute("message", "😎UnAuthorised Access");
	RequestDispatcher rd = request.getRequestDispatcher("/MapMyService/vendor/vendor_login.jsp");
	rd.forward(request, response);
	} 
	%>
	<script type="text/javascript"
		src="/MapMyService/javascipt/validation.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
		crossorigin="anonymous"></script>
</body>
</html>