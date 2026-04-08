<%@page import="java.sql.*,java.util.*,java.text.*"%>
<%@page import="CT.*"%>
<%@page import="databaseconnection.*"%>
<%
String uname= request.getParameter("uname");
String pass= request.getParameter("pass");
String country= request.getParameter("country");
String state= request.getParameter("state");
String city= request.getParameter("city");
String pincode= request.getParameter("pinCode");
String email= request.getParameter("email");
String phno=request.getParameter("phno");
String mobile=request.getParameter("mobile");
String area=request.getParameter("area");
String latitude=request.getParameter("latitude");
String longitude=request.getParameter("longitude");

//
//DateFormat dateFormat = new SimpleDateFormat("yyyy/MM/dd HH:mm:ss");
//Calendar cal = Calendar.getInstance();
//System.out.println("Current Date and Time:"+dateFormat.format(cal.getTime())); //2014/08/06 16:00:22
 //tstamp=email11+dateFormat.format(cal.getTime());
try
{
ResultSet rs=null;
int id=0;
int i=0;
String ngoid=null;
String str="BCID";
Connection con=databasecon.getconnection();
	
		Statement st=con.createStatement();
		String qry="select max(id) from branch";
		rs=st.executeQuery(qry);
		if(rs.next())
			{
		 i=rs.getInt(1);
		i++;
		ngoid=str+i;
		System.out.println(ngoid);
	}

PreparedStatement ps=con.prepareStatement("insert into branch values(?,?,?,?,?,?,?,?,?,?,?,?,?)");
ps.setInt(1,i);
ps.setString(2,ngoid);
ps.setString(3,uname);
ps.setString(4,pass);
ps.setString(5,country);
ps.setString(6,state);
ps.setString(7,city);
ps.setString(8,pincode);
ps.setString(9,mobile);
ps.setString(10,email);
ps.setString(11,latitude);
ps.setString(12,longitude);
ps.setString(13,area);
ps.executeUpdate();

String sub="::: New Branch Registered :::";
String body="<font color=#ef4818><b>Hello,<br>Dear branch manager, <br><br> Please Login in to the application by using the follwoing details. <br><br> <table bordder cellspacing=5><tr><td>UserID<td>"+email+" <tr><td>Password<td>"+pass+"</table><br>Thanks your blood to saves life.</font>";
body=body+"</table><br><br><hr>Thanks & regard<br>Blood Bank</b>";

String[] emails={email};
mail.mailsend(emails,sub,body);


st.executeUpdate("insert into blood values('"+email+"','0','0','0','0','0','0','0','0')");
response.sendRedirect("addpoi.jsp?m="+email);
//out.print("USER REGISTERED SUCCESSFULLY");
}
catch(Exception e1)
{
out.println(e1.getMessage());
}


%>

</body>
</html>


<%@ include file="footer.jsp"%>