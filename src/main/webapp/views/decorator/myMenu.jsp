<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html><html><head><meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">@import url("/cocon/css/mypagecommon.css")</style>
</head>
<body>
		<div id="myMenu_wrap">
			<section id="profile_preview">
				<div id="profile_preImg"><%-- <img src="${pageContext.request.contextPath}/images/defprofile.jpg" alt="프로필이미지"> --%></div>
				<div id="profile_pretext">
					<p id="profile_pre_nname">${member.nname }</p>
					<c:if test="${member.exper != 0 }">
						<p id="profile_pre_exper">${member.exper }</p>	<!-- exper 가 0이 아닌 경우에만 표시 -->
					</c:if>
				</div>
			</section>
			<ul id="myMenu">
				<li><a href="/cocon/views/mypage/myhome.oh">프로필 및 회원정보 수정</a></li>
				<li><a href="/cocon/views/mypage/myproject.oh">프로젝트 진행 내역</a></li>
				<li><a href="/cocon/views/mypage/myfavorite.oh">찜목록</a></li>
				<li><a href="/cocon/views/mypage/mymembershipcancel.oh">회원탈퇴</a></li>
			</ul>
			<div id="mymenu_logo_wrap"><div id="mymenu_logo"></div></div>
		</div>
</body>
</html>