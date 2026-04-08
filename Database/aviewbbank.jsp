<% String sub="View Blood Bank";%>

<%@ include file="aheader.jsp"%>

<%@ page import="java.sql.*" import="databaseconnection.databasecon"  %>



<h1>View Blood Bank</h1>
 <table cellspacing=20 width=500 id="tab" >
 <tr><th color=#ffff66><font size="+2" color="">A+ <th><font size="+2" color="">A-<th><font size="+2" color="">B+<th><font size="+2" color="">B-<th><font size="+2" color="">O+<th><font size="+2" color="">O-<th><font size="+2" color="">AB+<th><font size="+2" color="">AB-
<%
String sql="SELECT * FROM blood where id='"+request.getParameter("id")+"'";
System.out.println(sql);
	
	
	
	
	Connection con1 = databasecon.getconnection();
	Statement st1 = con1.createStatement();
	
	ResultSet rs=st1.executeQuery(sql);
	while(rs.next())
	{
	%>


		

	<tr>  <td align=center><h3><h3><%=rs.getString(2)%> </h3></h3> Units <td align=center><h3><%=rs.getString(3)%> </h3> Units <td align=center><h3><%=rs.getString(4)%> </h3> Units <td align=center><h3><%=rs.getString(5)%> </h3> Units <td align=center><h3><%=rs.getString(6)%> </h3> Units <td align=center><h3><%=rs.getString(7)%> </h3> Units <td align=center><h3><%=rs.getString(8)%> </h3>	 Units <td align=center><h3><%=rs.getString(9)%> </h3> Units
	
		</form>
	<%
	}
%>


</table>








<br><br><br><br>
<%@ include file="footer.jsp"%>