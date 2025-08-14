<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html><html><head><meta charset="UTF-8">
<title>Insert title here</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
<style type="text/css">@import url("/cocon/css/decorator.css");</style>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script type="text/javascript">
	function email_dupChk() {
		if (!frm.email.value) {
			alert("이메일을 입력하고 중복체크를 해주세요.");
			frm.email.focus();
			return false;
		}
		$.post('confirmEmail.mb', "email="+frm.email.value, function(data) {
			$('#err1').html(data); // id가 err1인 곳에 data내용을 html형식으로 출력
		});
	}
	function nname_dupChk() {
		if (!frm.nname.value) {
			alert("닉네임을 입력하고 중복체크를 해주세요.");
			frm.nname.focus();
			return false;
		}
		$.post('confirmNname.mb', "nname="+frm.nname.value, function(data) {
			$('#err2').html(data); // id가 err2인 곳에 data내용을 html형식으로 출력
		});
	}
	function chk() {
		if (frm.password.value != frm.password2.value) {
			alert('암호와 암호확인이 다릅니다');
			frm.password.value="";
			frm.password2.value="";
			frm.password.focus();
			return false;
		}
	}
</script>
</head>
<body>
<div class="container text-center" style="padding-top: 20px;">
	<h2 class="text-primary" style="padding-bottom: 20px; font-size:30px;">회원가입</h2>
</div>
<div class="container text-center"  style="padding-bottom: 30px;">
<form action="/cocon/views/member/join.mb" method="post" name="frm" onsubmit="return chk()">
<table class="table table-striped table-success">
	<tr><th>이메일</th>
		<td>
			<div class="row">
				<div class="col-auto">
					<input type="text" name="email" required="required"	placeholder="xxx@google.com"
					autofocus="autofocus" class="form-control">
				</div>
				<div class="col-auto">
					<input type="button" value="중복체크"	onclick="email_dupChk()" class="btn btn-warning btn-sm">
					<span id="err1"></span>
				</div>
			</div>
		</td>
	</tr>
	<tr><th>암호</th><td><input type="password" name="password"	required="required" class="form-control"></td></tr>
	<tr><th>암호</th><td><input type="password" name="password2"	required="required" class="form-control"></td></tr>
	<tr>
		<th>닉네임</th>
		<td>
			<div class="row">
				<div class="col-auto">
					<input type="text" name="nname" required="required"	placeholder="tiger" class="form-control">
				</div>
				<div class="col-auto">
					<input type="button" value="중복체크" onclick="nname_dupChk()" class="btn btn-warning btn-sm"> <span id="err2"></span>
				</div>
			</div>
		</td>
	</tr>
	<tr><th>개발자여부</th>
		<td>
			<input type="checkbox" name="developer_f" value="1" id="m1" autofocus="autofocus">
			<label for="m1">개발자입니다</label>
		</td>
	</tr>
	<tr><th>자기소개</th>
		<td><textarea rows="5"  class="form-control" name="intro" required="required"></textarea>
		</td>
	</tr>
	<tr><th>개발경력</th>
	    <td>
			<div class="row">
		    	<div class="col-auto">
		    		<input type="number" name="exper" required="required" value=0 class="form-control">
		    	</div>
		    	<div class="col-auto">
		    		<label >년</label>
		    	</div>
			</div>
	    </td>
	</tr>
	    		
	<!-- <tr><th colspan="2"><input type="submit" value="회원가입" class="btn btn-info"></th></tr> -->
</table>
</form><br>
<a href='/cocon/views/member/loginForm.mb' class="btn btn-success">로그인</a>
</div>
   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>