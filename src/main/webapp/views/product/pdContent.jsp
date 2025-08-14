<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<c:set var="id" value='${sessionScope.id}'></c:set>
<head>
<meta charset="UTF-8">
<title>상품 게시글 상세보기</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
<style type="text/css">@import url("/cocon/css/decorator.css");</style>
<style type="text/css">@import url("../common.css");</style>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script type="text/javascript">
	function updateValidateAndSubmit() {
		let s_memid = "${sessionScope.memid}";
		let productMemid = "${product.memid}";  // 따옴표로 문자열 처리
	
		console.log("세션 memid:", s_memid);
		console.log("상품 memid:", productMemid);
	
		if (!s_memid || String(productMemid) !== String(s_memid)) {
			alert('작성자만 수정할 수 있습니다');
			return false;
		}
		
	    var form = document.createElement("form");
	    form.method = "POST";
	    form.action = "/cocon/views/product/pdUpdateForm.pd?prodno=${product.prodno}&pageNum=${pageNum}";
	    document.body.appendChild(form);
	    form.submit();
	}
	function deleteValidateAndSubmit() {
		let s_memid = "${sessionScope.memid}";
		let productMemid = "${product.memid}";  // 따옴표로 문자열 처리
	
		console.log("세션 memid:", s_memid);
		console.log("상품 memid:", productMemid);
	
		if (!s_memid || String(productMemid) !== String(s_memid)) {
			alert('작성자만 삭제할 수 있습니다');
			return false;
		}
		
	    var form = document.createElement("form");
	    form.method = "POST";
	    form.action = "/cocon/views/product/pdDeleteAction.pd?prodno=${product.prodno}&pageNum=${pageNum}";
	    document.body.appendChild(form);
	    form.submit();
	}
</script>
</head>
<body>
<div class="container text-center" style="padding-top: 20px;">
	<h2 class="text-primary" style="padding-bottom: 20px; font-size:30px;">상품 게시글 상세보기</h2>
</div>

<div class="container text-center">
<table class="table table-striped table-light table-bordered">
	<tr><th  style="width: 20%;" >제목</th><td class="pdContentTd">${product.title }</td></tr>
	<tr><th  style="width: 20%;">분야</th>
		<c:if test="${product.field == 1 }">
			<td class="pdContentTd">UI-UX</td>
		</c:if>
		<c:if test="${product.field == 2 }">
			<td class="pdContentTd">프론트엔드</td>
		</c:if>
		<c:if test="${product.field == 3 }">
			<td class="pdContentTd">백엔드</td>
		</c:if>
		<c:if test="${product.field == 4 }">
			<td class="pdContentTd">풀스텍</td>
		</c:if>
	</tr>		
	<tr><th  style="width: 20%;">보유스킬</th><td class="pdContentTd">${product.skills }</td></tr>
	<tr><th  style="width: 20%;">경력</th><td class="pdContentTd">${product.exper }&nbsp;년</td></tr>
	<tr><th  style="width: 20%;">상품설명</th><td class="pdContentTd">${product.prodintro }</td></tr>
	<tr><th  style="width: 20%;">가격</th><td class="pdContentTd">${product.price }</td></tr>
	<tr><th  style="width: 20%;">조회수</th><td class="pdContentTd">${product.readcount }</td></tr>
	<tr><th colspan="2">
<%-- 
		<button class="btn btn-sm btn-primary" onclick="updateValidateAndSubmit()">수정</button>
		<button class="btn btn-sm btn-primary" onclick="deleteValidateAndSubmit()">삭제</button>
 --%>
 		 
		<button class="btn btn-sm btn-primary" <c:if test="${sessionScope.memid != product.memid}">disabled</c:if>
		    onclick="location.href='/cocon/views/product/pdUpdateForm.pd?prodno=${product.prodno}&pageNum=${pageNum}&field=${field}'">수정</button>
		<button class="btn btn-sm btn-warning"  <c:if test="${sessionScope.memid != product.memid}">disabled</c:if>
		    onclick="location.href='/cocon/views/product/pdDeleteAction.pd?prodno=${product.prodno}&pageNum=${pageNum}&field=${field}'">삭제</button>
		<button class="btn btn-sm btn-success" onclick="location.href='/cocon/views/product/pdListAction.pd?pageNum=${pageNum}&field=${field}'">목록</button>
		<c:if test="${not empty sessionScope.memid}">
 		<button class="btn btn-sm btn-info" onclick="location.href='/cocon/views/project/pjErmtForm.pj?prodno=${product.prodno}'">구매신청</button>
			<c:if test="${fv_result == 1 }">
 			<button class="btn btn-sm btn-danger" onclick="location.href='/cocon/views/favorite/fvDeleteAction.fv?prodno=${product.prodno}&pageNum=${pageNum}'">찜</button>
			</c:if>
			<c:if test="${fv_result == 0 }">
 			<button class="btn btn-sm btn-light" onclick="location.href='/cocon/views/favorite/fvErmtAction.fv?prodno=${product.prodno}&pageNum=${pageNum}'">찜</button>
			</c:if>
		</c:if>
		</th>
	</tr>
</table>
<div id="disp">
</div>
<script type="text/javascript">
	// id가 disp인 곳에 list.jsp를 실행하여 보여줘  (여기서는 게시글 리스트임)
	// list.jsp table에서 table은 list.jsp에서 table만 보이라는 뜻.
	$('#disp').load('/cocon/views/product/pdListAction.pd?pageNum=${pageNum}&field=${field} table');
</script>
</div>
</body>
</html>