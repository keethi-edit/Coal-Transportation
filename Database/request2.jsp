
<%@ page  import="java.sql.*" import="databaseconnection.*" import="details.*" %>
<%@ page  import="java.sql.*" import="databaseconnection.*" import="CT.*" %>

<%

String blood=request.getParameter("blood");
String name=request.getParameter("name");
String email=request.getParameter("email");
String ph=request.getParameter("ph");
String loc=request.getParameter("loc");
String needfor=request.getParameter("needfor");

String bl=blood.replaceAll("p","+");
bl=bl.replaceAll("nn","-");
bl=bl.replaceAll("n","-");
bl=bl.toUpperCase();

String[] emails=Details.getEmails(blood);

String sub="::: Need "+bl+" blood immediately :::";
String body="<font color=#ef4818><b>Hello,<br>Dear donor, <br><br>We have received a urgent for "+bl+" blood group, please find the details in the following. <br><br> <table><tr><td>Need for<td>"+needfor+"<tr><td>Location<td>"+loc+"<tr><td>Contact Details<td>"+name+",<br>"+email+",<br>"+ph+" </font>";
body=body+"</table><br><br><hr>Thanks & regard<br>Blood Bank</b>";


mail.mailsend(emails,sub,body);


int i=0;
String id=null;

try{

Connection con = databasecon.getconnection();
Statement st=con.createStatement();
Statement st2=con.createStatement();
PreparedStatement ps=con.prepareStatement ("insert into request(blood, name, email, phone, needfor, location, date_) values(?,?,?,?,?,?,?)");
			ps.setString(1,bl);
			ps.setString(2,name);
			ps.setString(3,email);
			ps.setString(4,ph);
			ps.setString(5,needfor);
			ps.setString(6,loc);
			ps.setString(7,DateDemo.getDate());

			ps.executeUpdate();

	}
catch(Exception e)
{
e.printStackTrace();
out.println(e);
	}

	response.sendRedirect("request.jsp?message=succ");
%>

