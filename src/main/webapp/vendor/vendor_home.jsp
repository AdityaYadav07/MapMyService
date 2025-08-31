<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8"%>

<%@page import="map.beans.*" %>
<%@page import="map.dao.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MapMyService</title>
<!-- ---includeall css here--- -->
 <%@include file="/common/common_css.html" %> 
</head>
<body>
<%
   String vendorEmail=(String)session.getAttribute("sessionKey");
   String vendorRole=(String)session.getAttribute("role");
   if(vendorEmail!=null && vendorRole.equals("vendor"))
   {
	   
	   VendorDao dao = new VendorDao();
	   
	   VendorDetails vendor = dao.vendorProfile(vendorEmail);
	   
	   String uploadpath=request.getContextPath();
	   String imageUrl=uploadpath+"/"+vendor.getProfile_pic();
	   
%>

<%@include file="/vendor/vendor_header.html" %>

<div class="main-div">
<div class="container-fluid" style="margin-top: 50px">
<h2 style="text-align: center; margin-top: 100px">Hello <%=vendor.getName()%>🙌</h2>
</div>
            <div style="max-width: 600px; margin: 30px auto; padding: 20px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); border-radius: 15px; font-family: 'Segoe UI', sans-serif; background-color: #f9f9f9;">
    
    <!-- Profile Picture -->
    <div style="text-align: center; margin-bottom: 20px;">
        <img src="<%=imageUrl%>" alt="Profile Picture" style="width: 120px; height: 120px; border-radius: 50%; border: 3px solid #007bff; object-fit: cover;">
    </div>

    <!-- Profile Details -->
    <div style="padding: 10px 20px;">
        <h3 style="margin-bottom: 15px; text-align: center; color: #333;">Vendor Profile</h3>
        
        <p style="margin: 10px 0;"><strong>Email:</strong> <%=vendor.getEmail()%></p>
        <p style="margin: 10px 0;"><strong>Name:</strong> <%=vendor.getName()%></p>
        <p style="margin: 10px 0;"><strong>Phone:</strong> <%=vendor.getPhone()%></p>
        <p style="margin: 10px 0;"><strong>City:</strong> <%=vendor.getCity()%></p>
    </div>
</div>

</div>

<%
String errorMessage=(String)request.getAttribute("message");
if(errorMessage != null)
{
%>
<span style="color: red; font-size: 20px; margin-left: 40px; text-align: center;">
<%=errorMessage %>
</span>
<%} %>

<%@include file="/common/footer.jsp"%>
<%}
   else{
	   request.setAttribute("message", "Unauthorised Access.");
		RequestDispatcher rd=request.getRequestDispatcher("/vendor/vendor_login.jsp");
		rd.forward(request, response);
   }
   %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>

</body>
</html>