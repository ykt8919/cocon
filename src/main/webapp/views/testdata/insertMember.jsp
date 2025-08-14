<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="cocon.dao.*, cocon.model.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
	MemberDao md=MemberDao.getInstance();

	int i_developer_f=0;
	int exper=0;
	
	for (int i=1; i<153; i++){
	    Member member = new Member();
	    
	    //member.setMemid();
	    member.setEmail("nname"+i+"@cocon.com");
	    member.setPassword("1");
	    member.setNname("nname"+i);
	    
	    // i가 5의 배수일 때만 개발자 set
	    i_developer_f = 0;
	    i_developer_f = i % 5;
	    if (i_developer_f == 0) member.setDeveloper_f("1");
	    else member.setDeveloper_f("0");
	    
	    if (i_developer_f == 0) member.setIntro("안녕하세요! 저는 nname"+i+" 입니다. 개발자입니다. 잘 부탁 드립니다.");
	    else member.setIntro("안녕하세요! 저는 nname"+i+" 입니다. 좋은 만남을 기대합니다.");
	    
	    //member.setRegdate();
	    //member.setDeldate();
	    //member.setDel();
	    //member.setProfile_image_url();
	    exper = i % 10;
	    member.setExper(exper);

	    int result = md.insert(member);
	}
%>
입력 완료
</body>
</html>