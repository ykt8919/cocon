<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html><html><head><meta charset="UTF-8">
<title>Insert title here</title></head><body>
<c:if test="${result > 0}">
	<script type="text/javascript">
		alert("거래가 성립되어 프로젝트가 등록되었습니다");
		location.href="/cocon/views/product/pdContentAction.pd?prodno=${prodno }";
	</script>
</c:if>
<c:if test="${result == 0}">
	<script type="text/javascript">
		alert("프로젝트 등록 실패입니다!");
		history.back();
	</script>
</c:if>
<c:if test="${result == -1}">
	<script type="text/javascript">
		alert("중복되었습니다!!");
		history.back();
	</script>
</c:if>
</body>
</html>