<% String sub="View Vehicles";%>

<%@ include file="aheader.jsp"%>
<% if(request.getParameter("msg")!=null)
	{
out.println("<script>alert('Data updated !!')</script>");
}
%>

    <script type="text/javascript">
        function confirmAction() {
            return confirm("Are you sure you want to delete?");
        }
    </script>

<%@ page  import="java.sql.*" import="databaseconnection.*" %>

	<% 
						String message = request.getParameter("msg");
						if (message != null) {
					%>
						<p style="color:green;"><%= message %></p>
					<% 
						}
					%>

					<h2 class="h3-w3l">View Vehicles</h2> 



<div class="contact_wthreerow agileits-w3layouts">
			
				<div class="col-md-12 w3l_contact_form">
				<br>
				<table class="table table-striped">
					<thead>
						<tr>
							<th># Vehicle ID</th>
			
							<th>Model</th>
							<th>Manufacturer</th>
							<th>Registration Number</th>
							<th>Body Type</th>
							<th>Fuel Type</th>
							<th width="5%"><th width="5%">

						</tr>
					</thead>
					<tbody>

					<% 
					  String sql = "select * from vehicles ";
					  Connection conn = databasecon.getconnection();


						// Creating a PreparedStatement object
						PreparedStatement pst = conn.prepareStatement(sql);

						// Executing the SQL query
											ResultSet rs= pst.executeQuery();
					
						while(rs.next()){
						%>
						<tr><td><%=rs.getString(1)%><td><%=rs.getString(2)%><td><%=rs.getString(3)%><td><%=rs.getString(7)%>
						<td><%=rs.getString(4)%><td><%=rs.getString(6)%><td>    
	<form action="deletecar.jsp" method="post">
<input class="form-control"   type="hidden" name="id" value="<%=rs.getString(1)%>">    <input class="form-control"   type="submit" value="Delete" onclick="return confirmAction();" />
    </form><td>
	<form action="editcar.jsp" method="post">
<input class="form-control"   type="hidden" name="id" value="<%=rs.getString(1)%>">    <input class="form-control"   type="submit" value="Edit"  />
    </form>


					
						<%
							}	
						%>
					</table>
						</div>
						</div>
						</div>
					
				
<%@ include file="footer.jsp"%>