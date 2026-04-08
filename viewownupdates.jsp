<% String sub="View own updates";%>

<%@ include file="dheader.jsp"%>



<%@ page  import="java.sql.*" import="databaseconnection.*" %>

	<% 
				String uid=(String)session.getAttribute("driverid");

					%>

					<h2 class="h3-w3l">View Own Updates</h2> 



<div class="contact_wthreerow agileits-w3layouts">
			
				<div class="col-md-12 w3l_contact_form">
				<br>
				<table class="table table-striped">
					<thead>
						<tr>
							<th># ID</th>
			
							<th>User ID</th>
							<th  width="60%">Update</th>
							<th>Date & Time</th>
						</tr>
					</thead>
					<tbody>

					<% 
					  String sql = "select * from updates where userid='"+uid+"' order by id desc ";
					  Connection conn = databasecon.getconnection();


						// Creating a PreparedStatement object
						PreparedStatement pst = conn.prepareStatement(sql);

						// Executing the SQL query
						ResultSet rs= pst.executeQuery();
					
						while(rs.next()){
						%>
						<tr><td><%=rs.getString(1)%><td><%=rs.getString(2)%><td><%=rs.getString("update_text")%><td><%=rs.getString("date_time")%>

					
						<%
							}	
						%>
					</table>
						</div>
						</div>
						</div>
					
				
<%@ include file="footer.jsp"%>