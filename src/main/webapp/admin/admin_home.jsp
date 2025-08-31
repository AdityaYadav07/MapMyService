<%@ page language="java" contentType="text/html; charset=UTF-8" 
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MapMyService</title>
<!-- ---includeall css here--- -->
 <%@include file="/common/common_css.html" %> 
<style>
  body {
    background-color: #f4f6f9;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  }

  .main-div {
    display: flex;
    justify-content: center;
    align-items: center;
    margin-top: 80px;
    padding: 20px;
  }

  .main-div .container-fluid {
    background-color: #e0ffd4; /* softer lime */
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
    width: 60%;
    max-width: 700px;
    text-align: center;
  }

  .main-div h2 {
    color: #1e3a8a;
    font-weight: 600;
    margin-bottom: 20px;
  }
</style>

</head>
<body>
 <%
   String adminEmail=(String)session.getAttribute("sessionKey");
   String adminRole=(String)session.getAttribute("role");
   if(adminEmail!=null && adminRole.equals("admin"))
   {
	   
%> 

<%@include file="/admin/admin_header.html" %>

<div class="main-div">
<div class="container-fluid" style="background-color: lime; margin-top: 50px">
<h2>Hello</h2>
 <h2 style="text-align: center;">Admin Email is: <%=adminEmail %></h2>  
</div>
</div> <br><br>

<%-- <%
String errorMessage=(String)request.getAttribute("message");
if(errorMessage != null)
{
%>
<span style="color: red; font-size: 20px; margin-left: 40px; text-align: center;">
<%=errorMessage %>
</span>
<%} %> --%>

<%@include file="/common/footer.jsp"%>
 <%}
   else{
	   request.setAttribute("message", "Unauthorised Access.");
		RequestDispatcher rd=request.getRequestDispatcher("/admin/admin_login.jsp");
		rd.forward(request, response);
   }
   %> 
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>

</body>
</html>
