
<%@ page  import="java.sql.*" import="databaseconnection.*" import="CT.*"%>



<%
String blood=request.getParameter("blood");
String name=request.getParameter("name");
String ph=request.getParameter("ph");
String email=request.getParameter("email");
int qua=Integer.parseInt(request.getParameter("qua"));

String d=DateDemo.getDate();
%>

<%
try{

	Connection con = databasecon.getconnection();
	Statement st=con.createStatement();

	int q= st.executeUpdate("update blood set "+blood+"="+blood+"-'"+qua+"' where id='"+session.getAttribute("branchemail")+"' ");

	st.executeUpdate("insert into history(branch, uname, email, phone, operation, blood, quantity, date_) values ('"+session.getAttribute("branchemail")+"','"+name+"','"+email+"','"+ph+"','donate','"+blood+"',1, '"+d+"') ");


	response.sendRedirect("deduct.jsp?message=succ");

}
catch(Exception e)
{
e.printStackTrace();
	}
%>
