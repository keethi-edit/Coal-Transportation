<% String sub="Find Blood Banks";%>
	<%@ include file="uheader.jsp"%>

<%@ page  import="java.sql.*" import="databaseconnection.*" import="details.*" %>

<h2>Get Nearest Blood Banks</h2><br>
<form method="post" action="nearme.jsp">
You can filter by mentioning maximum distance:<br>
<input type="number" name="dist" min="1">
<input type="submit" value="Filter">
</form>
<br><br>
<%

String dist=request.getParameter("dist");
String dlat=(String)session.getAttribute("userlat");
String dlon=(String)session.getAttribute("userlon");

String[] res=null;
String id=null;

%>
<%
try{

Connection con = databasecon.getconnection();
Statement st=con.createStatement();
Statement st2=con.createStatement();
PreparedStatement ps=con.prepareStatement ("insert into temp values(?,?,?,?,?,?,?,?,?)");

st2.executeUpdate("delete from temp");
ResultSet rs=st.executeQuery("SELECT * FROM  branch");
while(rs.next())
{
	id=rs.getString("trid");
	res=Details.main(id);


	double d=DistCalc.distance(dlat,dlon,res[3],res[4],"K");
	
	


		
		ps.setString(1,id);
		ps.setString(2,res[0]);
		ps.setString(3,res[1]);
		ps.setString(4,res[2]);
		ps.setString(5,res[3]);
		ps.setString(6,res[4]);
		ps.setString(7,res[5]);
		ps.setString(8,d+"");
		ps.setInt(9,0);

		ps.executeUpdate();
}
rs=st.executeQuery("SELECT * FROM  dataset where city like 'hyderabad'  or city like 'secundr' ");
while(rs.next())
{
	id=rs.getString("trid");
	res=Details.main2(id);
	double d=DistCalc.distance(dlat,dlon,res[3],res[4],"K");
	
	


		
		ps.setString(1,id);
		ps.setString(2,res[0]);
		ps.setString(3,res[1]);
		ps.setString(4,res[2]);
		ps.setString(5,res[3]);
		ps.setString(6,res[4]);
		ps.setString(7,res[5]);
		ps.setString(8,d+"");
		ps.setInt(9,0);

		ps.executeUpdate();
}

%>
<table cellspacing="10" id="tab">
<tr><th>Branch Id<th>Branch Name<th>Area<th>City<th>State<th>Dist (KM)<th>
<%
rs=st.executeQuery("SELECT * FROM  temp where v8<='"+dist+"' order by v8  ");
while(rs.next())
{
%>
<tr><td><%=rs.getString(1)%><td><%=rs.getString(2)%><td><%=rs.getString(7)%><td><%=rs.getString(4)%><td><%=rs.getString(3)%><td><%=rs.getString(8)%><td><a href="#" onclick="window.open('view2.jsp?lat=<%=rs.getString("v5")%>&&lon=<%=rs.getString("v6")%>', 'newwindow', 'width=750, height=600'); return false;">View Location</a>
<%}


}
catch(Exception e)
{
e.printStackTrace();
out.println(e);
	}


%>
</table>
<br><br><br><br>
	<%@ include file="footer.jsp"%>
