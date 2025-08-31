<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="map.dao.VendorDao" %>
<%@ page import="map.beans.Businessdetails" %>

<%
    String email = request.getParameter("email");
    VendorDao vendorDao = new VendorDao();
    Businessdetails business = vendorDao.viewBusiness(email);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Business Details</title>
</head>
<body>
<% if (business != null) { %>
    <h2>Business Details</h2>
    <p><strong>Email:</strong> <%= business.getEmail() %></p>
    <p><strong>Category:</strong> <%= business.getBusiness_category() %></p>
    <p><strong>Name:</strong> <%= business.getBusiness_name() %></p>
    <p><strong>Description:</strong> <%= business.getDescription() %></p>
    <p><strong>Phone:</strong> <%= business.getPhone() %></p>
    <p><strong>Address:</strong> <%= business.getAddress() %></p>
    <p><strong>GST No:</strong> <%= business.getGst_no() %></p>
    <p><strong>City:</strong> <%= business.getCity() %></p>
    <p><strong>Business Icon:</strong> <img src="uploads/<%= business.getBusiness_icon() %>" alt="Icon" width="100"></p>
    <p><strong>Location:</strong> Lat: <%= business.getLocation_lat() %>, Long: <%= business.getLocation_long() %></p>
<% } else { %>
    <p>No business found for the given email.</p>
<% } %>
</body>
</html>
