<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<c:set var="memid" value='${sessionScope.memid}'></c:set>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">@import url("/cocon/css/decorator.css");</style>
<style type="text/css">
@import url("/cocon/css/reset.css");
@import url("/cocon/css/main.css");
</style>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script type="text/javascript">
	function chk(field_num) {
		// $('#field').hide();
		$.post('field.ji', "field=" + field_num, function(data) {
			$('#field').html(data);
		})

		// selected 클래스 옮기기
		$('.productmenu_list li').removeClass('selected'); // 모든 li에서 제거
		$(event.target).closest('li').addClass('selected'); // 클릭한 버튼의 부모 li에 추가
	}
	
	
	function ssChk(img, prodno) {
		alert(prodno)
		alert(img)
		if (${empty memid}) {
			var con = confirm("로그인 후 이용해 주시기 바랍니다.");
			if (con) {
					location.href = "/cocon/views/member/loginForm.mb";
			} 
		} else {
 			const state = img.getAttribute('data-state');
			if (state === 'off') {
			       var form = document.createElement("form");
			       form.method = "POST";
			       form.action = "/cocon/views/favorite/fvErmtAction.fv?prodno="+prodno;
			       document.body.appendChild(form);
			       form.submit();
			       
				   img.setAttribute('data-state','on');
			} else {
			       var form = document.createElement("form");
			       form.method = "POST";
			       form.action = "/cocon/views/favorite/fvDeleteAction.fv?prodno="+prodno;
			       document.body.appendChild(form);
			       form.submit();

				   img.setAttribute('data-state','off');
			}
		}
	}
</script>
</head>
<body>
<%-- <jsp:include page="/views/decorator/header.jsp" /> --%>

	<div id="contents_wrap">
		<section id="intro_section">
			<h2>코콘(Cocon), 코드를 연결하다</h2>
			<p>내 취향과 작업 스타일에 딱 맞는 프로젝트 파트너 찾기 !</p>
		</section>
		<section id="product_section">
			<h2 class="section_title">코콘의 특별한 커미션들</h2>
<!-- ykt			
			<nav id="productmenu">
				<h3 class="hidden">상품 카테고리</h3>
				<ul class="productmenu_list">
					<li class="selected"><button onclick="chk('')">전체보기</button></li>
					<li><button onclick="chk('1')">UI/UX</button></li>
					<li><button onclick="chk('2')">프론트엔드</button></li>
					<li><button onclick="chk('3')">백엔드</button></li>
					<li><button onclick="chk('4')">풀스택</button></li>
				</ul>
			</nav>
 -->			
			<div class="productcard_list">
				<div class="album bg-body-tertiary">
					<div class="container-fruid" id="field">
						<div class="row row-cols-1 row-cols-sm-1 row-cols-md-5 g-3">

							<c:if test="${not empty list}">
							<%-- <c:forEach var="product" items="${product_list }"> --%>
							<c:forEach var="product" items="${list }">

    							<div class="col">

        							<c:if test="${not empty sessionScope.memid }">
    								<div class="card shadow-sm" onclick="window.location.href='/cocon/views/product/pdContentAction.pd?prodno=${product.prodno}&pageNum=${currentPage}&field=${field}'">
        							</c:if>
        							<c:if test="${empty sessionScope.memid }">
    								<div class="card shadow-sm">
        							</c:if>

										<img src="/cocon/images/product_img.png">
										<div class="card-body">
											<p class="card-text card_nname">
												<span class="profile_pic"></span> ${product.nname }
											</p>
											<p class="card_title">${product.title }</p>
											<div
												class="d-flex justify-content-between align-items-center">
												<div class="btn-group">
													<span class="field-badge">
														<c:if test="${product.field == '1'}">UI-UX</c:if> 
														<c:if test="${product.field == '2'}">프론트엔드</c:if> 
														<c:if test="${product.field == '3'}">백엔드</c:if> 
														<c:if test="${product.field == '4'}">풀스텍</c:if> 
													</span>
												</div>
											</div>
											<div class="fav_btn">
<%-- 
											    <c:if test="${memid == product.favid }">
												<img src="/cocon/images/heart_fav.png" data-state="on" onclick="ssChk(this,${product.prodno})">
												</c:if>
											    <c:if test="${memid != product.favid }">
												<img src="/cocon/images/heart.png" data-state="off" onclick="ssChk(this,${product.prodno})">
												</c:if>
 --%>
                            					<c:choose>
                            					    <c:when test="${memid == product.favid && product.favdel == 'n'}">
													<img src="/cocon/images/heart_fav.png" data-state="on" onclick="ssChk(this,${product.prodno})">
                            					    </c:when>
                            					    <c:otherwise>
													<img src="/cocon/images/heart.png" data-state="off" onclick="ssChk(this,${product.prodno})">
                            					    </c:otherwise>
                            					</c:choose>
												<!-- <img src="/cocon/images/heart.png" data-state="off" onclick="fav(this)"> -->
											</div>
										</div>
									</div>
								</div>
							</c:forEach>
							</c:if>
	
						</div>
					</div>
				</div>
			</div>

			<div style="padding-top: 20px" align="center">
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
		
		</section>
		
		<section id="review_section">
			<h2 class="section_title">후기를 확인해보세요</h2>
			<div class="review_list">
    			<c:if test="${not empty review_list}">
				<c:forEach var="review" items="${review_list }" begin="0" end="3">
					<div>
						<p class="rv_title">상품제목 : ${review.title }</p>
						<p class="rv_content">후기내용 : ${review.revcon }</p>
						<p class="rv_info">
							<span class="rv_author">${review.nname }</span> <span class="rv_period">작업기간 : ${review.period }일</span>
						</p>
					</div>
				</c:forEach>
				</c:if>
    			<c:if test="${empty review_list}">
    			등록된 후기가 없습니다.
				</c:if>
			</div>
		</section>
		
		<section id="newproduct_list">
			<h2 class="section_title">새롭게 등록된 커미션들을 둘러보세요</h2>
			<div class="productcard_list">
				<div class="album">
					<div class="container-fruid" id="field">
						<div class="row row-cols-1 row-cols-sm-1 row-cols-md-5 g-3">

							<c:if test="${not empty newList}">
							<c:forEach var="newProduct" items="${newList }">
							<%-- <c:forEach var="product" items="${product_list }"> --%>
								<div class="col">
									<div class="card shadow-sm">
										<img src="/cocon/images/product_img.png">
										<div class="card-body">
											<p class="card-text card_nname">
												<span class="profile_pic"></span> ${newProduct.nname }
											</p>
											<p class="card-text card_title">${newProduct.title }</p>
											<div
												class="d-flex justify-content-between align-items-center">
												<div class="btn-group">
													<span class="field-badge">${newProduct.field}</span>
												</div>
											</div>
											<div class="fav_btn">
<%-- 
											    <c:if test="${memid == newProduct.favid }">
												<img src="/cocon/images/heart_fav.png" data-state="on" onclick="ssChk(this,${newProduct.prodno})">
												</c:if>
											    <c:if test="${memid != newProduct.favid }">
												<img src="/cocon/images/heart.png" data-state="off" onclick="ssChk(this,${newProduct.prodno})">
												</c:if>
 --%>
                            					<c:choose>
                            					    <c:when test="${memid == newProduct.favid && newProduct.favdel == 'n'}">
													<img src="/cocon/images/heart_fav.png" data-state="on" onclick="ssChk(this,${newProduct.prodno})">
                            					    </c:when>
                            					    <c:otherwise>
													<img src="/cocon/images/heart.png" data-state="off" onclick="ssChk(this,${newProduct.prodno})">
                            					    </c:otherwise>
                            					</c:choose>
											</div>
											<div>${newProduct.prodno }</div>
<%-- 
											<div>memid = ${memid }</div>
											<div>favid = ${newProduct.favid }</div>
 --%>
										</div>
									</div>
								</div>
							</c:forEach>
							</c:if>

						</div>
					</div>
				</div>
			</div>
		</section>
	</div>


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

<%-- <jsp:include page="/views/decorator/footer.jsp" /> --%>
</body>
</html>