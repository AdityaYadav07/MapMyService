<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@page import="map.beans.*"%>
<%@page import="java.util.*"%>
<%@page import="map.dao.*"%>
<html>
<head>
<meta charset="UTF-8">
<title>MapMyService</title>
<!-- include all css here -->
<%@include file="/common/common_css.html" %>

<style>   
 .feedback-div {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 30px;
    padding: 40px 20px;
    background-color: #f4f6f9;
}

.feedback-card {
    background-color: #ffffff;
    width: 300px;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
    transition: transform 0.4s ease, box-shadow 0.4s ease;
    text-align: center;
    position: relative;
    overflow: hidden;
}

.feedback-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 12px 25px rgba(0, 0, 0, 0.2);
    z-index: 1;
}

.feedback-card img {
    width: 100px;
    height: 100px;
    object-fit: cover;
    border-radius: 50%;
    border: 3px solid #007bff;
    margin-bottom: 15px;
    transition: transform 0.3s;
}

.feedback-card img:hover {
    transform: scale(1.1);
}

.feedback-card h6 {
    font-size: 15px;
    margin: 8px 0;
    color: #333;
    word-wrap: break-word;
}

.feedback-card h6:nth-child(2) {
    color: #ffc107;
    font-weight: bold;
}

.feedback-card h6:last-child {
    font-style: italic;
    color: #555;
}
    </style>
    
</head>
<body>
<%
CommonDao dao=new CommonDao();
ArrayList<FeedBack> feedbackList=dao.allFeedBacks();
String projectPath=request.getContextPath();
%>
<div class="main-div">
<div class="container-fluid d-flex" style="background-color: orange">
<h1 class="text-dark" style="width: 100%; height: 30px; font-size: 24px; padding: 4px;"><marquee>MapMyService</marquee></h1>
</div>

<!-- header included here -->
<%@ include file="/common/header.html" %>
</div>

<!-- carousel code start -->


  <div id="carouselExample" class="carousel slide">
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="/MapMyService/images/pic2.jpg" class="d-block  " alt="..." style="height: 540px;width: 100%;">
    </div>
    <div class="carousel-item">
      <img src="/MapMyService/images/pic1.jpg" class="d-block " alt="..." style="height: 540px;width: 100%;">
    </div>
    <div class="carousel-item">
      <img src="/MapMyService/images/pic3.jpg" class="d-block " alt="..." style="height: 540px;width: 100%;">
    </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExample" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExample" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>

<!-- carousel code end -->

<div class="feedback-div">

<%
for(FeedBack f:feedbackList)
{
String picPath= f.getUser().getProfile_pic();
String imageURL=projectPath+"/"+picPath;
%>

<div class="feedback-card">

<img alt="" src="<%=imageURL%>">
<h6>Rating:<%=f.getRating() %></h6>
<h6>Review:<%=f.getReview() %></h6>
<h6>Posted By:<%=f.getName() %></h6>

</div>
<%} %>


</div>




<!-- footer include here -->
<%@ include file="/common/footer.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
</body>
</html>