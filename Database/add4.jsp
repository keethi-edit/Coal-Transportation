
<%@ page  import="java.sql.*" import="databaseconnection.*" import="CT.*"%>
<%@ page  import="java.sql.*" import="databaseconnection.*" import="Mail.*"%>



<%
String blood=request.getParameter("blood");
String name=request.getParameter("name");
String ph=request.getParameter("ph");
String email=request.getParameter("email");
int qua=1;
String d=DateDemo.getDate();
%>

<%
try{

	Connection con = databasecon.getconnection();
	Statement st=con.createStatement();

	int q= st.executeUpdate("update blood set "+blood+"="+blood+"+'"+qua+"' where id='"+session.getAttribute("branchemail")+"' ");
	st.executeUpdate("insert into history(branch, uname, email, phone, operation, blood, quantity, date_) values ('"+session.getAttribute("branchemail")+"','"+name+"','"+email+"','"+ph+"','donate','"+blood+"',1, '"+d+"') ");



String sub="::: Thank you for donating blood :::";
String body="<font color=#ef4818><b>Hello,<br>Dear donor, <br><br> We appriciate to donate blood in our blood bank branch. <br>Thanks your blood to saves life.</font>";
body=body+"</table><br><br><hr>Thanks & regard<br>Blood Bank</b>";


String[] emails={email};

mail.mailsend(emails,sub,body);
response.sendRedirect("add.jsp?message=succ");

}
catch(Exception e)
{
e.printStackTrace();
	}
%>
