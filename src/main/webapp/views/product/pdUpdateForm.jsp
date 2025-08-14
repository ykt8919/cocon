<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>등록된 상품 수정</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
<style type="text/css">@import url("/cocon/css/decorator.css");</style>
<!-- <style type="text/css">@import url("common.css");</style> -->
<script type="text/javascript">
	function chk() {
		let s_memid = "${sessionScope.memid}";
		/* let s_memid = sessionStorage.getItem("memid"); */
		let productMemid = "${product.memid}";  // 따옴표로 문자열 처리
	
		console.log("세션 memid:", s_memid);
		console.log("상품 memid:", productMemid);
	
		if (!s_memid || String(productMemid) !== String(s_memid)) {
			alert('작성자만 수정할 수 있습니다');
			return false;
		}
	}
</script>
</head>
<body>
<div class="container text-center" style="padding-top: 20px;">
	<h2 class="text-primary" style="padding-bottom: 20px; font-size:30px;">등록된 상품 수정</h2>
</div>

<div class="container text-center">
<form action="/cocon/views/product/pdUpdateAction.pd" method="post" name="frm" onsubmit="return chk()">
<input type="hidden" name="prodno" value="${product.prodno }">
<input type="hidden" name="pageNum" value="${pageNum }">
<table class="table table-striped table-light table-bordered">
	<tr><th>제목*</th>
		<td>
			<div class="col-auto">
				<input type="text" name="title"  value="${product.title }" required="required"	placeholder="상품게시글 제목을 입력해 주세요"
				autofocus="autofocus" class="form-control">
			</div>
		</td>
	</tr>
	<tr><th>개발분야*</th>
		<td>
			<input type="radio" name="field" value="1" id="m1"  <c:if test="${product.field == 1 }">checked</c:if>><label for="m1">&nbsp;UI-UX</label>&nbsp;&nbsp;&nbsp;
			<input type="radio" name="field" value="2" id="m2"  <c:if test="${product.field == 2 }">checked</c:if>><label for="m2">&nbsp;프런트앤드</label>&nbsp;&nbsp;&nbsp;
			<input type="radio" name="field" value="3" id="m3"  <c:if test="${product.field == 3 }">checked</c:if>><label for="m3">&nbsp;백앤드</label>&nbsp;&nbsp;&nbsp;
			<input type="radio" name="field" value="4" id="m4"  <c:if test="${product.field == 4 }">checked</c:if>><label for="m4">&nbsp;풀스택</label>
		</td>
	</tr>
	<tr><th>보유스킬*</th>
		<td>
			<div >
				<input type="text" name="skills"  value="${product.skills }" required="required"	placeholder="java, spring, bootstrap, proC, oracle, my-sql, Jeus 등"
				autofocus="autofocus" class="form-control">
			</div>
		</td>
	</tr>
	<tr><th>개발경력*</th>
	    <td>
			<div class="row">
		    	<div class="col-auto">
		    		<input type="number" name="exper"  value="${product.exper }" required="required" value=0 class="form-control">
		    	</div>
		    	<div class="col-auto">
		    		<label >년</label>
		    	</div>
			</div>
	    </td>
	</tr>
	<tr><th>상품설명*</th>
		<td>
			<textarea rows="5"  class="form-control" name="prodintro" required="required" 
				placeholder="일반 게시판 작성은 2일정도 소요됩니다 등등">${product.prodintro }</textarea>
		</td>
	</tr>
	<tr><th>가격</th>
		<td>
			<div >
				<input type="text" name="price"  value="${product.price }"  required="required"	placeholder="20만 ~ 25만"
				autofocus="autofocus" class="form-control">
			</div>
		</td>
	</tr>    		
	<tr><th colspan="2"><input type="submit" value="수정" class="btn btn-info"></th></tr>
</table>
</form>
   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>