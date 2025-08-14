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
	ProductDao pd=ProductDao.getInstance();

	int memid=0;
	int i_field=0;
	String s_field = null;
	int exper=0;
	String prodintro = null;
	String price = null;
	
	for (int i=1; i<153; i++){
	    Product product = new Product();
	    
	    //product.setProdno("");
	    memid++;
	    if(memid == 21) memid=1;
	    product.setMemid(memid);

	    i_field++;
	    if(i_field == 5) i_field = 1;
	    s_field = String.valueOf((i_field));
	    product.setField(s_field);

	    product.setTitle("제목_"+i);
	    
	    if (i_field == 1) product.setSkills("Figma, Visual Studio Code");
	    else if (i_field == 2) product.setSkills("asp, jsp, html, react, css, bootstrap");
	    else if (i_field == 3) product.setSkills("java, Oracle, Tomcat");
	    else if (i_field == 4) product.setSkills("asp, jsp, html, react, css, bootstrap, java, Oracle, Tomcat");
	    
	    exper = i % 15;
	    product.setExper(exper);
	    
	    prodintro = "반갑습니다. ";
	    if (i_field == 1) prodintro = prodintro + " UI-UX 개발자입니다. 어떤 화면이든 자신 있습니다.";
	    else if (i_field == 2) prodintro = prodintro + " 플런트엔드 개발자입니다. 많이 신청해 주세요.";
	    else if (i_field == 3) prodintro = prodintro + " 백엔드 개발자입니다. 화면은 잘 못해요....";
	    else if (i_field == 4) prodintro = prodintro + " 풀스택 개발자입니다. 모든 기능 구현 가능합니다.";
	    product.setProdintro(prodintro);

	    price = "일당 25만원";
	    product.setPrice(price);
	    //product.setRegdate("");
	    //product.setDeldate("");
	    //product.setDel("");
	    //product.setReadcount("");

	    int result = pd.insert(product);
	}
%>
입력 완료
</body>
</html>