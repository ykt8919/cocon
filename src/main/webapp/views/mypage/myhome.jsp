<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="sessionChk.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">@import url("/cocon/css/reset.css")</style>
<style type="text/css">@import url("/cocon/css/main.css")</style>
<style type="text/css">@import url("/cocon/css/mypagecommon.css")</style>
<style type="text/css">@import url("/cocon/css/headerfooter.css")</style>
<script type="text/javascript">
	function chk() {
		if (frm.password.value != frm.password2.value) {
			alert("암호와 암호 확인이 다릅니다");
			frm.password.focus();
			frm.password.value = "";
			frm.password2.value = "";
			return false;
		}
	}
	
	function change_img_url(){
		frm.fileInput.click();
	}
	frm.fileInput.change(function(event){
		const file = event.target.files[0];
		
		if(file){
			const reader = new FileReader();
			reader.onload = function(e){
				frm.profile_img.style.backgroundImage= "url(${e.target.result})";
			};
			reader.readAsDaraURL(file);
			uploadProfileImage(file);
		}else {
			console.log('선택된 파일 없음');
		}
	});
	
	function uploadProfileImage(file){
		const formData = new FormData();
		formData.append('profileImageFile',file);
		
		fetch('/cocon/member/updateProfileImage',{
			method: "POST", body: formData
		})
		.then(response => response.json())
		.then(data => {
			if(data.success){
				console.log('프로필 이미지 변경 성공',data.newImageUrl);
				frm.profile_img.style.backgroundImage= "url('${data.newImageUrl}')";
				alert('프로필 이미지가 변경되었습니다');
			}else {
				console.error('프로필 이미지 변경 실패 : ', data.message);
			}
		})
		.catch(error=>{
			console.error('이미지 업로드 중 오류 발생 :', error);
			alert("이미지 업로드 중 오류가 발생했습니다");
		});
	}
</script>
</head>
<body>

		<section id="myMenu_content_wrap">
			<h2> 프로필 및 회원정보 수정</h2>
			<form action="updateResult.oh" method="post" name="frm" onsubmit="return chk()">
				<div id="profile_card">
					<div id="profile_img">
						<button id="profile_img_change" onclick="change_img_url()" name="profile_image_url">이미지변경</button>
						<input type="file" id="fileInput" style="display: none;" accept="image/*">
					</div>
					<div id="profile_text">
						<div id="profile_developer_f_wrap">
							<c:if test="${member.exper != 0 }">
								<div id="profile_exper_wrap">
									<input type="number" id="profile_exper" name="exper" placeholder="${member.exper }">
									년차 개발자
								</div>
							</c:if>
							<div id="profile_developer_f">
							<!-- 0 이면 일반회원, 1이면 개발자를 default로 놓고 selectbox 써서 바꿀 수 있게-->
								<select id ="developer_select" name="developer_f">
									<c:if test="${member.developer_f == '0' }">
										<option id="developer_f" value="0" selected>일반회원</option>
										<option id="developer_f" value="1">개발자</option>
									</c:if>
									<c:if test="${member.developer_f != '0' }">
										<option id="developer_f" value="0">일반회원</option>
										<option id="developer_f" value="1" selected>개발자</option>
									</c:if>
								</select>
							</div>
						</div>
						<div id="profile_nname">
							<p>닉네임</p>
							<input id="nname_edit" name="nname" type="text" value=${member.nname } maxlength="20" required="required">
						</div>
						<div id="profile_intro">
							<p>소개</p>
							<textarea id="intro_edit" name="intro" maxlength="200" cols="50">${member.intro }</textarea>
						</div>
					</div>
				</div>
				<section id="myinfo_wrap">
					<ul id="myinfo">
						<li>
							<p class="myinfo_title">이메일</p>
							<p id="myinfo_email">${member.email }</p>
						</li>
						<li>
							<p class="myinfo_title">비밀번호변경</p>
							<p id="myinfo_pw"><input class="pw_edit" type="password" name="password" id="password" required="required"></p>
						</li>
						<li>
							<p class="myinfo_title">비밀번호변경확인</p>
							<p id="myinfo_pw2"><input class="pw_edit" type="password" name="password2" id="password2" required="required"></p>
						</li>
					</ul>
				</section>
				<input type="submit" value="수정 완료" id="mypage_confirm">
			</form>
		</section>
		


</body>
</html>