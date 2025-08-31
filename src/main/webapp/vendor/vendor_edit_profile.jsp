<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="map.beans.*"%>
<%@page import="map.dao.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>
<%@include file="/common/common_css.html"%>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        color: #333;
    }

    .main-div {
        background: #ffffffcc;
        padding: 30px;
        margin: 40px auto;
        max-width: 500px;
        border-radius: 10px;
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
    }

    .main-div h4 {
        margin-bottom: 20px;
        color: #444;
    }

    .main-div input[type="text"] {
        width: 100%;
        padding: 8px 12px;
        border: 1px solid #ccc;
        border-radius: 6px;
        margin-top: 8px;
        margin-bottom: 15px;
    }

    .btn-danger {
        padding: 10px 25px;
        font-size: 16px;
        border-radius: 6px;
        background-color: #dc3545;
        border: none;
        box-shadow: 0 4px 10px rgba(220, 53, 69, 0.3);
        transition: background-color 0.3s ease;
    }

    .btn-danger:hover {
        background-color: #c82333;
    }

    img {
        border-radius: 50%;
        box-shadow: 0 6px 12px rgba(0, 0, 0, 0.3);
        display: block;
        margin: 20px auto;
    }

    h2 {
        color: #fff;
        text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.6);
    }
</style>
</head>
<body style="background-image: url('/MapMyService/images/homeuser.jpg'); background-size: cover; background-repeat: no-repeat;">

<%@include file="/vendor/vendor_header.html"%>

<%
String vendorEmail = (String) session.getAttribute("sessionKey");
String vendorRole = (String) session.getAttribute("role");

if ("vendor".equals(vendorRole) && vendorEmail != null) {
    VendorDao dao = new VendorDao();
    VendorDetails vendor = dao.vendorProfile(vendorEmail);
    String imageUrl = request.getContextPath() + "/" + vendor.getProfile_pic();
%>

<div style="margin-top: 100px;">
    <h2 style="text-align: center; color: black;">Hello <%=vendor.getName()%> 😎</h2>
</div>
<div class="container-fluid" style="margin-top: 80px;">
    <h2 style="text-align: center; color: black;">Email is: <%=vendorEmail%></h2>
</div>

<!-- feedback message -->
<%
String msg = request.getParameter("msg");
if ("success".equals(msg)) {
%>
<div class="alert alert-success text-center">✅ Profile updated successfully!</div>
<% } else if ("fail".equals(msg)) { %>
<div class="alert alert-danger text-center">❌ Update failed. Please try again.</div>
<% } %>

<div class="main-div">
    <h4 style="text-align: center;">Email: <%=vendor.getEmail()%></h4>
    <div style="width: 350px; margin: auto;">
        <img alt="profile pic" src="<%=imageUrl%>" width="60%" height="130px">
    </div>

    <form action="/MapMyService/VendorEditProfile" method="post">
        <div style="width: 350px; margin: auto;">
            <label>Phone:</label>
            <input type="text" name="phone" required class="form-control" value="<%=vendor.getPhone()%>">

            <label>City:</label>
            <input type="text" name="city" required class="form-control" value="<%=vendor.getCity()%>">

            <div class="text-center mt-3">
                <button class="btn btn-danger">Update Profile</button>
            </div>
        </div>
    </form>
</div>

<%@include file="/common/footer.jsp"%>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
<%
} else {
    request.setAttribute("message", "😎UnAuthorised Access");
    RequestDispatcher rd = request.getRequestDispatcher("/vendor/vendor_login.jsp");
    rd.forward(request, response);
}
%>
</body>
</html>
