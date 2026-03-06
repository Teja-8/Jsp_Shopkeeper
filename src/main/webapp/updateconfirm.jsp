<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
String id=request.getParameter("id");
if(id!=null){
	try{
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");
		PreparedStatement ps=con.prepareStatement("update products set name=?,brand=?,cost=?,quantity=? where id=?");
		ps.setString(1, request.getParameter("name"));
		ps.setString(2, request.getParameter("brand"));
		ps.setDouble(3, Double.parseDouble(request.getParameter("cost")));
		ps.setInt(4, Integer.parseInt(request.getParameter("quantity")));
		ps.setInt(5, Integer.parseInt(request.getParameter("id")));
		int rs=ps.executeUpdate();
		if(rs>0){
			out.println("Updated sucessfully");
		}
		else{
			out.println("not updated");
		}	
	}
	catch(Exception e){
		out.println(e);
	}
}
%>
<form action="">
<h1>If you want to go back click here</h1>
<button><a href="adminhome.jsp">back</a></button>
</form>
</body>
</html>