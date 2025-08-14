<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<c:set var="id" value='${sessionScope.memid}'></c:set>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<!-- 
<style type="text/css">
	@import url("/cocon/css/common.css")
</style>
 -->
<!-- 세모전거 복붙한 스크립트임 -->
<script type="text/javascript">
	// nav active control
	$(document).ready(function() { // window.onload보다 document.ready가 더 빠르고 안정적!
		var curUrl = window.location.href; // 현재 url가져오기
		var sliceUrl = curUrl.split("/"); // 필요한 부분만 슬라이스
		
		//$('.nav_main a').removeClass("active");
		$('#'+sliceUrl[5]).addClass("active");
//		alert(curUrl+" : "+sliceUrl[5]);
		// modal open
		$('#search').click(function () {
			$('.modal_search').show();
			$('html body').css('overflow', 'hidden');
			$('input[name=srch]').val('');
		});
		
		// modal close
		$('.close, .dim_box').on('click', function() {
			$('.modal_search').hide();
			$('html body').css('overflow', 'auto');
		});
	});
	
	function ssChk(name) {
		if (${empty id}) {
			var con = confirm("로그인 후 이용해 주시기 바랍니다.");
			if (con) {
				if (name == 'main') {
					location.href = "/cocon/views/member/loginForm.mb";
				} else if (name == 'book') {
					location.href = "";
				}
			} 
		} else {
			if (name == 'main') {
				location.href = "/cocon/views/product/pdList.pd";
			} else if (name == 'book') {
				location.href = "";
			}
		}
	}
</script>

</head>
<body>
	<div id="header_wrap">
		<header>
			<h1 id="logo">
				<a href="/cocon/views/display/main.ji">cocon</a>
			</h1>
			<nav>
				<ul class='nav_sub'>
					<c:choose>
					    <c:when test="${not empty sessionScope.memid}">
							<li><a href="/cocon/views/mypage/myhome.oh">마이페이지</a></li>
							<li><a href="/cocon/views/member/logout.mb">로그아웃</a></li>
					    </c:when>
					    <c:otherwise>
							<li><a href="/cocon/views/member/loginForm.mb">로그인</a></li>
							<li><a href="/cocon/views/member/joinForm.mb">회원가입</a></li>
					    </c:otherwise>
					</c:choose>
<%-- 
					<c:if test="${empty id }">
						<li><a href="/cocon/views/member/loginForm.mb">로그인</a></li>
						<li><a href="/cocon/views/member/joinForm.mb">회원가입</a></li>
					</c:if>
					<c:if test="${not empty id }">
						<c:if test="${id != 'admin'}">
							<li><a href="/cocon/views/member/logout.mb">로그아웃</a></li>
						</c:if>
						<c:if test="${id == 'admin'}">
							<li><a href="/semojeon/views/member/logout.na">로그아웃</a></li>
							<li><a href="/semojeon/views/admin/adminMain.na">관리자페이지</a></li>
						</c:if>
					</c:if>
 --%>
				</ul>
			</nav>
			<nav id="mainmenu">
				<h2 class="hidden">메인메뉴</h2>
				<ul class="mainmenu_list">
					
					<li<c:if test="${field == 0 }"> class="selected"</c:if>><a href="/cocon/views/product/pdListAction.pd?pageNum=${pageNum}&field=0">전체보기</a></li>
					<li<c:if test="${field == 1 }"> class="selected"</c:if>><a href="/cocon/views/product/pdListAction.pd?field=1">UI/UX</a></li>
					<li<c:if test="${field == 2 }"> class="selected"</c:if>><a href="/cocon/views/product/pdListAction.pd?field=2">프론트엔드</a></li>
					<li<c:if test="${field == 3 }"> class="selected"</c:if>><a href="/cocon/views/product/pdListAction.pd?field=3">백엔드</a></li>
					<li<c:if test="${field == 4 }"> class="selected"</c:if>><a href="/cocon/views/product/pdListAction.pd?field=4">풀스택</a></li>
				</ul>
			</nav>
		</header>
	</div>
</body>
</html>