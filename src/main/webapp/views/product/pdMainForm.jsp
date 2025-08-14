<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html><html><head>
<meta charset="UTF-8">
<title>Insert title here</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
<style type="text/css">@import url("/cocon/css/decorator.css");</style>

</head>
<body>
<div class="container text-center" style="padding-top: 20px;">
	<h2 class="text-primary" style="padding-bottom: 20px; font-size:30px;">pdMainForm.jsp</h2>
</div>

<div class="container text-center">

<!-- <script type="text/javascript">
	location.href="/cocon/views/member/loginForm.mb";
//	location.href="joinForm.do";
</script>
 -->

<button onclick="location.href='/cocon/views/product/pdListAction.pd'" class="btn btn-info">상품관리</button>
<button onclick="location.href='/cocon/views/member/joinForm.mb'" class="btn btn-info">찜목록</button>
<button onclick="location.href='/cocon/views/member/joinForm.mb'" class="btn btn-info">리뷰관리</button>

</div> 

</body>
</html>
