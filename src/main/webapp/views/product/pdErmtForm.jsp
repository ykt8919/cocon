<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html><html><head><meta charset="UTF-8">
<title>Insert title here</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
<style type="text/css">@import url("/cocon/css/decorator.css");</style>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
</head>
<body>
<div class="container text-center" style="padding-top: 20px;">
	<h2 class="text-primary" style="padding-bottom: 20px; font-size:30px;">상품게시등록</h2>
</div>

<div class="container text-center">
<form action="/cocon/views/product/pdErmtAction.pd" method="post" name="frm" onsubmit="return chk()">
<table class="table table-striped table-light table-bordered">
	<tr><th>제목*</th>
		<td>
				<div class="col-auto">
					<input type="text" name="title" required="required"	placeholder="상품게시글 제목을 입력해 주세요"
					autofocus="autofocus" class="form-control">
				</div>
		</td>
	</tr>
	<tr><th>개발분야*</th>
		<td>
			<input type="radio" name="field" value="1" id="m1" ><label for="m1">&nbsp;UI-UX</label>&nbsp;&nbsp;&nbsp;
			<input type="radio" name="field" value="2" id="m2" ><label for="m2">&nbsp;프런트앤드</label>&nbsp;&nbsp;&nbsp;
			<input type="radio" name="field" value="3" id="m3" ><label for="m3">&nbsp;백앤드</label>&nbsp;&nbsp;&nbsp;
			<input type="radio" name="field" value="4" id="m4" checked><label for="m4">&nbsp;풀스택</label>
		</td>
	</tr>
	<tr><th>보유스킬*</th>
		<td>
				<div >
					<input type="text" name="skills" required="required"	placeholder="java, spring, bootstrap, proC, oracle, my-sql, Jeus 등"
					autofocus="autofocus" class="form-control">
				</div>
		</td>
	</tr>
	<tr><th>개발경력*</th>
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
	<tr><th>상품설명*</th>
		<td><textarea rows="5"  class="form-control" name="prodintro" required="required" placeholder="일반 게시판 작성은 2일정도 소요됩니다. 아래 가격은 게시판 작성 금액입니다."></textarea>
		</td>
	</tr>
	<tr><th>가격</th>
		<td>
				<div >
					<input type="text" name="price" required="required"	placeholder="20만 ~ 25만"
					autofocus="autofocus" class="form-control">
				</div>
		</td>
	</tr>    		
	<tr><th colspan="2"><input type="submit" value="상품등록" class="btn btn-info"></th></tr>
</table>
</form><br>
<a href='/cocon/views/member/loginForm.mb' class="btn btn-success">로그인</a>
</div>
   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>