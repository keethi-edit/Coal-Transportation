
<%@ page  import="java.sql.*" import="databaseconnection.*" %>



<%
String check=request.getParameter("check");

String email=request.getParameter("email");
%>


<%
if(check==null){
	response.sendRedirect("deduct3.jsp?email=");
}else{
	try{

Connection con = databasecon.getconnection();
Statement st=con.createStatement();

ResultSet rs= st.executeQuery("select * from user where email='"+email+"' ");


if(rs.next())
{
response.sendRedirect("deduct3.jsp?email="+email);
}
else{
	response.sendRedirect("add.jsp?id=fail");
}
}
catch(Exception e)
{
e.printStackTrace();
	}



}
%>
