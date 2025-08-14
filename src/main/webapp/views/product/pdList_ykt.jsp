
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html><html><head><meta charset="UTF-8">
<title>나의 상품 목록</title>
<style type="text/css">@import url("/cocon/css/decorator.css");</style>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">


<!-- <style type="text/css">@import url("common.css");</style> -->
</head>
<body>
<div class="container text-center" style="padding-top: 20px;">
	<h2 class="text-primary" style="padding-bottom: 20px; font-size:30px;">상품 목록</h2>
</div>
	<div class="container text-center">
		<table class="table  table-bordered table-striped table-hover">
			<tr>
				<th style="width: 15%;">상품번호</th>
				<th style="width: 40%;">제목</th>
				<th style="width: 15%;">작성자</th>
				<th style="width: 15%;">작성일</th>
				<th style="width: 15%;">조회수</th>
				<!-- <th style="width: 10%;">삭제</th> -->
			</tr>
			<c:if test="${empty list}">
			<tr>
				<th colspan="5">게시글이 없습니다</th>
			</tr>
			</c:if>
			<c:if test="${not empty list}">
				<c:forEach var="product" items="${list }">
					<tr>
						<td>${product.prodno}<c:set var="prodno"
								value="${product.prodno}"></c:set></td>
						<c:if test="${product.del == 'y' }">
							<th colspan="4">삭제된 글입니다</th>
						</c:if>
						<c:if test="${product.del != 'y' }">
							<td title="${product.title }">
							<%-- 				
							<c:if test="${product.re_level > 0 }">
								<img alt="" src="images/level.gif" width="${product.re_level*10 }" height="5">
								<img alt="" src="images/re.gif">
							</c:if>
							--%>
							
							<c:if test="${not empty sessionScope.memid }">
							<a href="/cocon/views/product/pdContentAction.pd?prodno=${product.prodno}&pageNum=${currentPage}&field=${field}">${product.title }</a>
							</c:if>
							<c:if test="${empty sessionScope.memid }">
							${product.title }
							</c:if>
							<c:if test="${product.readcount > 50 }">
								<img alt="" src="images/hot.gif">
							</c:if>
							</td>
							<td>${product.nname }</td>
							<td>${product.regdate }</td>
							<td>${product.readcount }</td>
<%-- 
							<td><button class="btn btn-sm btn-warning" 
								onclick="location.href='/cocon/views/product/pdDeleteAction.pd?prodno=${product.prodno}&pageNum=${currentPage}'">삭제</button>
							</td>
 --%>
						</c:if>
					</tr>
				</c:forEach>
			</c:if>
			<tr><th colspan="6">
			<div align="center">
				<c:if test="${startPage > PAGE_PER_BLOCK }">
					<button class="btn btn-sm btn-info"
						onclick="location.href='/cocon/views/product/pdListAction.pd?pageNum=${startPage-1 }&field=${field}'">◀이전</button>
				</c:if>
				<c:forEach var="i" begin="${startPage }" end="${endPage }">
					<button class="btn btn-sm btn-info"
						onclick="location.href='/cocon/views/product/pdListAction.pd?pageNum=${i }&field=${field}'">${i }</button>
				</c:forEach>
				<c:if test="${endPage < totalPage }">
					<button class="btn btn-sm btn-info"
						onclick="location.href='/cocon/views/product/pdListAction.pd?pageNum=${endPage+1 }&field=${field}'">다음▶</button>
				</c:if>
				<!-- <p style="padding-top: 20px; padding-bottom: 20px;"> -->
					<button	onclick="location.href='/cocon/views/product/pdErmtForm.pd?num=0&pageNum=1'"
						class="btn btn-sm btn-success">상품등록</button>
			</div>
			</tr>
		</table>
	</div>
</body>
</html>