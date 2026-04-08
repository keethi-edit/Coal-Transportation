<% String sub="Add Update ";%>

<%@ include file="dheader.jsp"%>

          <%
                                                       String id=request.getParameter("message");
                                                       if(id!=null )
                                                       {
                                                               out.println("<font color='red' size=+2><blink>Text update posted !!</font><br></h3>");
                                                       }
													  %>



<%@ page  import="java.sql.ResultSet" import="databaseconnection.*" import="CT.*"%>


<%
String uid=(String)session.getAttribute("driverid");
String name=(String)session.getAttribute("drivername");
String vehicleid="";
String vehiclenum="";
ResultSet rs=DriverDAO.getData(uid);
if (rs.next()){
vehicleid=rs.getString("vehicleid");

vehiclenum=rs.getString("vehiclenum");
}

%>
<a href="viewownupdates.jsp"><b>View Updates</b></a>
<center>

<h2>Add Update</h2><br>
<form action="insert_update.jsp" method="post">
    <table id="tab">
    <tr>
		<td><label for="userid">User ID:</label><br>
    <input class="form-control"   type="text" id="userid" name="userid"  value="<%=uid%>" readonly required><br>

    <label for="name">Name:</label><br>
    <input class="form-control"   type="text" id="name" name="name"  value="<%=name%>" readonly  required><br>

    <label for="vehicleid">Vehicle ID:</label><br>
    <input class="form-control"   type="text" id="vehicleid" name="vehicleid" value="<%=vehicleid%>" readonly ><br>

    <label for="vehiclenum">Vehicle Number:</label><br>
    <input class="form-control"   type="text" id="vehiclenum" name="vehiclenum" value="<%=vehiclenum%>" readonly><br>

    <label for="update">Update:</label><br>
    <textarea class="form-control"   id="update" name="update" rows="4" cols="50"></textarea class="form-control"  ><br>
	
	    <input class="form-control"   type="submit" value="Add Update">
	</td>


    </tr>
    </table>


</form>


<%@ include file="footer.jsp"%>