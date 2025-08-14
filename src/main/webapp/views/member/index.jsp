<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html><html><head>
<meta charset="UTF-8">
<title>Insert title here</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body>
<div class="container text-center">
<h2 class="text-primary">index.jsp</h2>

<!-- <script type="text/javascript">
	location.href="/cocon/views/member/loginForm.mb";
//	location.href="joinForm.do";
</script>
 -->

<button onclick="location.href='/cocon/views/member/joinForm.mb'" class="btn btn-info">회원가입</button>
<button onclick="location.href='/cocon/views/member/loginForm.mb'" class="btn btn-info">로그인</button>
<button onclick="location.href='/cocon/views/product/ErmtForm.mb'" class="btn btn-info">상품등록</button>
<button onclick="location.href='/cocon/views/member/joinForm.mb'" class="btn btn-info">찜목록</button>
<button onclick="location.href='/cocon/views/member/joinForm.mb'" class="btn btn-info">리뷰관리</button>

</div> 
</body>
</html>
