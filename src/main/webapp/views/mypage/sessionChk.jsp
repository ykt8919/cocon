<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="memid" value="${sessionScope.memid }"></c:set>
<c:if test="${empty memid}">
	<script>
		location.href="myhome.do";
	</script>
</c:if>