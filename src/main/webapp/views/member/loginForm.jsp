<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html><html><head><meta charset="UTF-8">
<title>회원 로그인</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
<style type="text/css">@import url("/cocon/css/decorator.css");</style>
</head>
<body>
<div class="container text-center" style="padding-top: 20px;">
	<h2 class="text-primary" style="padding-bottom: 20px; font-size:30px;">로그인</h2>
</div>
<div class="container text-center"  style="padding-bottom: 30px;">
<form action="/cocon/views/member/login.mb" method="post">
<table class="table table-striped table-success">
	<tr>
		<th>이메일</th>
		<td><input type="text" name="email"	required="required" autofocus="autofocus" class="form-control">
		</td>
	</tr>
	<tr>
		<th>암호</th>
			<td><input type="password" name="password"	required="required" class="form-control">
		</td>
	</tr>
	<tr><th colspan="2"><input type="submit" value="로그인" class="btn btn-info"></th></tr>
</table>
</form><br>
<button onclick="location.href='/cocon/views/member/joinForm.mb'" class="btn btn-success">회원가입</button>
</div>
</body>
</html>