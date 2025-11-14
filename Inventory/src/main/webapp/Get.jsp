<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@page import="javax.swing.*"%>
<%@page import="java.sql.*" %>
<% 

String btnval=request.getParameter("b1");
if(btnval.equalsIgnoreCase("Save"))
{
	
	try
	{
		Class.forName("oracle.jdbc.driver.OracleDriver");
		Connection conn =DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","inventory","inventory");
		PreparedStatement psmt=conn.prepareStatement("insert into Get values(?,?,?,?,?,?,?,?,?,?,?)");
		String t1=request.getParameter("t1");
		String t2=request.getParameter("t2");
		String t3=request.getParameter("t3");
		String t4=request.getParameter("t4");
		String t5=request.getParameter("t5");
		String t6=request.getParameter("t6");
		String t7=request.getParameter("t7");
		String t8=request.getParameter("t8");
		String t9=request.getParameter("t9");
		String t10=request.getParameter("t10");
		String t11=request.getParameter("t11");
		
		psmt.setString(1,t1);
		psmt.setString(2,t2);
		psmt.setString(3,t3);   
		psmt.setString(4,t4);
		psmt.setString(5,t5);
		psmt.setString(6,t6);   
		psmt.setString(7,t7);
		psmt.setString(8,t8);
		psmt.setString(9,t9);   
		psmt.setString(10,t10);
		psmt.setString(11,t11);
		  
		psmt.executeQuery();
		out.println("Record Save");
	}
	catch(Exception e)
	{  
		out.println(e.toString());
	}
}

%>

</body>
</html>