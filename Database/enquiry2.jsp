<% String sub="Find Blood Banks";%>
	<%@ include file="uheader.jsp"%>

<%@ page  import="java.sql.*" import="databaseconnection.*" import="details.*" %>

<h2>Get Nearest Blood Banks</h2><br>

<%

String ulat=(String)session.getAttribute("userlat");
String ulon=(String)session.getAttribute("userlon");
String blood=request.getParameter("blood");
String bl=blood.replaceAll("p","+");
bl=bl.replaceAll("nn","-");
bl=bl.replaceAll("n","-");
bl=bl.toUpperCase();
String[] res=null;

int i=0;
String id=null;

try{

Connection con = databasecon.getconnection();
Statement st=con.createStatement();
Statement st2=con.createStatement();
PreparedStatement ps=con.prepareStatement ("insert into temp values(?,?,?,?,?,?,?,?,?)");
st2.executeUpdate("delete from temp");
ResultSet rs=st.executeQuery("SELECT * FROM  branch ");

while(rs.next())
{

	id=rs.getString("trid");
	
	i=Details.enquiry(rs.getString("email"),blood);

	if(i>0){

		res=Details.main(id);
		double d=DistCalc.distance(ulat,ulon,res[3],res[4],"K");
	

			ps.setString(1,id);
			ps.setString(2,res[0]);
			ps.setString(3,res[1]);
			ps.setString(4,res[2]);
			ps.setString(5,res[3]);
			ps.setString(6,res[4]);
			ps.setString(7,res[5]);
			ps.setString(8,d+"");
			ps.setString(9,i+"");

			ps.executeUpdate();

	}

}

rs=st.executeQuery("SELECT count(*) FROM  temp");
boolean b=false;
rs.next();
if(rs.getInt(1)>0){
b=true;
}
if(b){
%>



<table cellspacing="10" id="tab" width="100%">

<tr><th>Branch Id<th>Branch Name<th>Area<th>City<th>State<th>No. of Units of <%=bl%> Group<th>Dist (KM)<th>
<%
rs=st.executeQuery("SELECT * FROM  temp order by v8");
while(rs.next())
{
%>
<tr><td><%=rs.getString(1)%><td><%=rs.getString(2)%><td><%=rs.getString(7)%><td><%=rs.getString(4)%><td><%=rs.getString(3)%><td><%=rs.getString(9)%>
<td><%=rs.getString(8)%><td><a href="#" onclick="window.open('view2.jsp?lat=<%=rs.getString("v5")%>&&lon=<%=rs.getString("v6")%>', 'newwindow', 'width=750, height=600'); return false;">View Location</a>
<%}



%>
</table>
<%
}else{
out.println("<h5>Not available of this group group.  Send request to donors..");
}
}
catch(Exception e)
{
e.printStackTrace();
out.println(e);
	}


%>

<br><br><br><br>
	<%@ include file="footer.jsp"%>
