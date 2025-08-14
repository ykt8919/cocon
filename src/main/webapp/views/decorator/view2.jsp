<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="deco" uri="http://www.opensymphony.com/sitemesh/decorator" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>cocon</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
<style type="text/css">@import url("/cocon/css/reset.css")</style>
<style type="text/css">@import url("/cocon/css/headerfooter.css")</style>
<style type="text/css">@import url("/cocon/css/main.css")</style>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<deco:head></deco:head>
</head>
<body>
	<jsp:include page="header.jsp"></jsp:include>
	<div id="mypage_center_wrap">
		<jsp:include page="myMenu.jsp"></jsp:include>
		<deco:body></deco:body>
	</div>
	<jsp:include page="footer.jsp"></jsp:include>
	
</body>
</html>