<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="sessionChk.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
<script type="text/javascript">

</script>
</head>
<body>

	<section id="myMenu_content_wrap">
		<h2> 프로젝트 진행 내역 </h2>
		<div class="btn-group" role="group" aria-label="Basic radio toggle button group" id="user_toggle_btn">	<!-- 버튼 누르면 일반회원내역, 개발자내역 따로 보였으면 좋겠는데 우째하는 것임.. -->

			  <input type="radio" class="btn-check" name="btnradio" id="btnradio2" value="0" autocomplete="off">
			  <label class="btn btn-outline-primary" for="btnradio1">일반회원</label>
			
			  <c:if test="${member.developer_f == 1 }">
			  	<input type="radio" class="btn-check" name="btnradio" id="btnradio1" value="1" autocomplete="off">
			  	<label class="btn btn-outline-primary" for="btnradio2">개발자</label>
			  </c:if>

		</div>
		<c:if test="${member.developer_f == 0 }">
			<div id="project_btn_wrap">
				<button type="button" id="total_project_btn" class="project_btn"onclick="location.href='/cocon/views/mypage/myproject.oh">전체 내역</button>
				<button type="button" id="ongoing_project_btn" class="project_btn">진행중인 내역</button>
				<button type="button" id="finish_project_btn" class="project_btn">종료 내역</button>
			</div>
		</c:if>
		<c:if test="${member.developer_f == 1 }">
			<div id="project_btn_wrap">
				<button type="button" id="total_project_btn" class="project_btn" onclick="location.href='/cocon/views/mypage/myprojAction.oh?pageNum=${pageNum}&status=4'">전체 내역</button>
				<button type="button" id="ongoing_project_btn" class="project_btn" onclick="location.href='/cocon/views/mypage/myprojAction.oh?status=1 & status=2'">진행중인 내역</button>
				<button type="button" id="finish_project_btn" class="project_btn" onclick="location.href='/cocon/views/mypage/myprojAction.oh?status=0 & status=3'">종료 내역</button>
				<button type="button" id="total_product_btn" class="project_btn" onclick="location.href='/cocon/views/mypage/myprojAction.oh?memid=${memid}'">게시글 내역</button>
			</div>
		</c:if>
		
		<div id="project_content_wrap">
			<ul id="project_content">
				<li id="project_content_title">
					<ul class="project_content_row">
						<li class="project_title">제목</li>
						<li class="project_partner">이름</li>
						<li class="project_status">상태</li>
						<li class="project_startDate">시작일</li>
						<li class="project_endDate">종료(취소)일</li>
						<li class="project_review">리뷰</li>
						<li class="project_chat">채팅하기</li>
					</ul>
				</li>
				<li>
					<c:forEach var="project" items="${projlist}">
						<ul class="project_content_row">
							<li class="project_title">${project.title }</li>
							<li class="project_partner">${project.nname }</li>
							<li class="project_status">${project.status }</li>
							<li class="project_startDate">${project.stdate }</li>
							<li class="project_endDate">${project.enddate }</li>
							<li class="project_review"><a href="#">리뷰</a></li>
							<li class="project_chat"><a href="#">채팅하기</a></li>
						</ul>
					</c:forEach>
				</li>
				 <c:if test="${empty projlist}">
			        <p style="text-align: center; padding: 20px;">아직 진행 중인 프로젝트가 없습니다.</p>
			    </c:if>
			</ul>
		</div>
		<div id="mypage_btn_wrap">
			<c:if test="${startPage > PAGE_PER_BLOCK }">
			    <button class="btn btn-sm btn-info" onclick="location.href='/cocon/views/product/pdListAction.pd?pageNum=${startPage-1 }'" >◀이전</button>
			</c:if>
				<c:forEach var="i" begin="${startPage }" end="${endPage }">
					<button  class="btn btn-sm btn-info" onclick="location.href='/cocon/views/product/pdListAction.pd?pageNum=${i }'">${i }</button>
				</c:forEach>
			<c:if test="${endPage < totalPage }">
			    <button class="btn btn-sm btn-info" onclick="location.href='/cocon/views/product/pdListAction.pd?pageNum=${endPage+1 }'">다음▶</button>
			</c:if>
		</div>
		
	</section>
</body>

</html>