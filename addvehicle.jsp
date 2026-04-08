<%@ page  import="java.sql.*" import="CT.*" %>
<% String sub="Add Vehicle";%>
<%@ include file="aheader.jsp"%>
	                  <%
                                                       String mm=request.getParameter("m");
                                                       if(mm!=null )
                                                       {
                                                               out.println("<h5><blink>Registration success  !! </blink></font><br></h3><br>");
                                                       }
                                               %>

<% if(request.getParameter("msg")!=null)
	{
out.println("<script>alert('Email already exist.....!')</script>");
}
if(request.getParameter("msgkey")!=null){
out.println("<script>alert('Vehicle Added Successfully ..')</script>");
}
%>
<a href="viewVehicles.jsp"><h4><u><b>View Vehicles</b></u> </h3></h2></a>

<center>

<h2>Add Vehicle Page</h3></h2>
 <form action="addvehicle2.jsp" method="post"    >

 
             <table align="center" cellpadding="5" cellspacing="5" width="500">
              <tr> 
                <td><font size="+1" color=#006666><strong>Vehicle ID</strong></font><br>
                <input class="form-control"  type="text" name="id" id = "name" value="<%=GenerateRandomNumber.main()%>"  required></td>
              <tr> 
                <td><font size="+1" color=#006666><strong>Model Name</strong></font><br>
                <input class="form-control"  type="text" name="model" id = "name"   required></td>
              <tr> 
				<td><font size="+1" color=#006666><strong>Manufacturer</strong></font><br>
                <input class="form-control"  type="text" name="manufacture" id = "lname"   required></td>	
              </tr>           <tr> 
				<td><font size="+1" color=#006666><strong>Registration Number</strong></font><br>
                <input class="form-control"  type="text" name="registration_no" id = "lname"   required></td>	
              </tr>
			  
		
			  <tr> 
                <td><font size="+1"color=#006666><strong>Body Type</strong></font>
				<br>
				     <input class="form-control"  type="text" name="carBodyType" id = "lname"   required></td>	
           
              </tr>
	
        
		
<tr><td><font size="+1" color=#006666><strong>Fuel Type
	<select name="Fuel_Type"  class="form-control" >
		<option value="Diesel" selected>Diesel
		<option value="Petrol">Petrol
		<option value="Hybrid">Hybrid
		<option value="Electric">Electric
	</select>
			  <tr> 
                <td>
				<input class="form-control"  type="submit" Value="Register" id = "register" name = "register" >
				
				<td>
               </table>
			   <center>
 
 </form> 
<%@ include file="footer.jsp"%>
