<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html><html><head><meta charset="UTF-8">
<title>Insert title here</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
<style type="text/css">@import url("/cocon/css/decorator.css");</style>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
</head>
<body>
<div class="container text-center" style="padding-top: 20px;">
	<h2 class="text-primary" style="padding-bottom: 20px; font-size:30px;">상품구매신청</h2>
</div>

<div class="container text-center">
<table class="table table-striped table-light table-bordered">
	<tr><th  style="width: 20%;" >제목</th><td class="pdContentTd">${product.title }</td></tr>
	<tr><th  style="width: 20%;">분야</th>
		<td class="pdContentTd">
		<c:if test="${product.field == 1 }">
			UI-UX
		</c:if>
		<c:if test="${product.field == 2 }">
			프론트엔드
		</c:if>
		<c:if test="${product.field == 3 }">
			백엔드
		</c:if>
		<c:if test="${product.field == 4 }">
			풀스텍
		</c:if>
		</td>
	</tr>		
	<tr><th  style="width: 20%;">보유스킬</th><td class="pdContentTd">${product.skills }</td></tr>
	<tr><th  style="width: 20%;">경력</th><td class="pdContentTd">${product.exper }&nbsp;년</td></tr>
	<tr><th  style="width: 20%;">상품설명</th><td class="pdContentTd">${product.prodintro }</td></tr>
	<tr><th  style="width: 20%;">가격</th><td class="pdContentTd">${product.price }</td></tr>
	<tr><th  style="width: 20%;">조회수</th><td class="pdContentTd">${product.readcount }</td></tr>
</table>

<form action="/cocon/views/project/pjErmtAction.pj" method="post" name="frm" onsubmit="return chk()">
<input type="hidden" name="memid" value="${memid }">
<input type="hidden" name="prodno" value="${product.prodno }">
<table class="table table-striped table-light table-bordered">
    <tr>
        <th> product.prodno </th><td>${product.prodno }</td>
    </tr>
    <tr>
        <th> sessonScope.memid </th><td>${memid }</td>
    </tr>
	<tr><th>리뷰내용*</th>
		<td><textarea rows="5"  class="form-control" name="revcon" required="required"></textarea>
		</td>
	</tr>
	<tr><th colspan="2"><input type="submit" value="구매신청" class="btn btn-info"></th></tr>
</table>
</form>
   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>