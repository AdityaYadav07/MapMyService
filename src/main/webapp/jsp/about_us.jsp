<%@page import="java.util.ResourceBundle"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About Us | MapMyService</title>

<%
    ResourceBundle rb=ResourceBundle.getBundle("map/dbutils/db_info"); 
        		String slogan=rb.getString("app.tagLine");
    %>
    <h1 style="text-align: center"><%=slogan %></h1>
    
<%@ include file="/common/common_css.html" %>

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f8f9fa;
        color: #212529;
    }

    .section {
        padding: 60px 100px;
    }

    .section:nth-child(even) {
        background-color: #ffffff;
    }

    .section-title {
        font-size: 32px;
        font-weight: bold;
        margin-bottom: 20px;
        border-left: 6px solid #007bff;
        padding-left: 12px;
        color: #007bff;
    }

    .section p, .section li {
        font-size: 16px;
        line-height: 1.8;
        margin-bottom: 15px;
    }

    .features-list, .tech-list {
        list-style-type: disc;
        padding-left: 25px;
    }

    .highlight {
        font-weight: bold;
        color: #333;
    }

    .about-header {
        background-color: cyan;
        color: black;
        padding: 60px 100px;
        text-align: center;
    }

    .about-header h1 {
        font-size: 42px;
        margin-bottom: 10px;
    }

    .about-header p {
        font-size: 18px;
        opacity: 0.9;
    }

    @media screen and (max-width: 768px) {
        .section, .about-header {
            padding: 40px 20px;
        }

        .section-title {
            font-size: 26px;
        }

        .about-header h1 {
            font-size: 32px;
        }
    }
</style>
</head>
<body>
<%@ include file="/common/header.html" %>



<div class="about-header">
    <h1>About MapMyService</h1>
    <p>A Smart Web Platform for Digital Service Booking and Vendor Management</p>
</div>

<div class="section">
    <h2 class="section-title">Project Overview</h2>
    <p>
        <span class="highlight">MapMyService</span> is a web-based platform built using JSP, Servlets, and MySQL. 
        It offers a unified solution for service booking, vendor registration, feedback systems, and location management. 
        With separate portals for Users, Vendors, and Admins, it ensures smooth interaction and effective control across the system.
    </p>
</div>

<div class="section">
    <h2 class="section-title">Core Modules & Features</h2>
    <ul class="features-list">
        <li><b>User Module:</b> Registration, Login, Feedback submission, Profile management.</li>
        <li><b>Vendor Module:</b> Vendor registration, map-based location selection, feedback viewing.</li>
        <li><b>Admin Module:</b> Admin dashboard to manage users, vendors, and feedback.</li>
        <li><b>Feedback Module:</b> Capture and display service feedback to improve quality.</li>
        <li><b>Map Integration:</b> Vendors can mark available service zones across Indian cities.</li>
        <li><b>Contact Support:</b> Users can submit queries via a contact form.</li>
    </ul>
</div>

<div class="section">
    <h2 class="section-title">Technology Stack</h2>
    <ul class="tech-list">
        <li><b>Frontend:</b> HTML, CSS, Bootstrap, JSP</li>
        <li><b>Backend:</b> Java Servlets, JDBC, DAO Design Pattern</li>
        <li><b>Database:</b> MySQL</li>
        <li><b>Tools:</b> Eclipse/IntelliJ, Apache Tomcat, MySQL Workbench</li>
        <li><b>Optional:</b> Google Maps API (for location integration)</li>
    </ul>
</div>

<div class="section">
    <h2 class="section-title">Our Mission</h2>
    <p>
        Our mission is to simplify and digitize service provider interactions across India. 
        MapMyService empowers vendors with smart location-based tools and gives users a smooth, responsive platform 
        for booking and rating services, ultimately creating a trusted digital marketplace.
    </p>
</div>

<%@ include file="/common/footer.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
