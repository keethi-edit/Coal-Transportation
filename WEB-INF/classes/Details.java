package details;
import databaseconnection.*;
import java.sql.*;
import java.util.Vector;

public class  Details
{

static Connection con1=null;
static Statement st1=null;

static String[] res=new String[6];


public static String[] main(String pid) {
try{


System.out.println("------"+pid);
con1 = databasecon.getconnection();
st1 = con1.createStatement();
 String sql=null;;
sql="select * from branch where trid='"+pid+"'";
System.out.println(sql);
ResultSet rs=null;
rs=st1.executeQuery(sql);

while(rs.next())
{
//System.out.println(rs.getString("user"));
	res[0]=rs.getString("name");
	//System.out.println(rs.getString("id"));
		res[1]=rs.getString("state").trim();
			res[2]=rs.getString("city").trim();
					res[3]=rs.getString("latitude");	res[4]=rs.getString("longitude");
							res[5]=rs.getString("area");
}
}
	catch(Exception e){
		System.out.println(e);
	}
	finally{
		try{
		con1.close();
		st1.close();
//		rs.close();
		}
		catch(Exception e){
		System.out.println(e);
		}
	}
	return res;
}




public static String[] main2(String pid) {
try{


System.out.println("------"+pid);
con1 = databasecon.getconnection();
st1 = con1.createStatement();
 String sql=null;;
sql="select * from dataset where trid='"+pid+"'";
System.out.println(sql);
ResultSet rs=null;
rs=st1.executeQuery(sql);

while(rs.next())
{
//System.out.println(rs.getString("user"));
	res[0]=rs.getString("name");
	//System.out.println(rs.getString("id"));
		res[1]=rs.getString("state").trim();
			res[2]=rs.getString("city").trim();
					res[3]=rs.getString("latitude");	res[4]=rs.getString("longitude");
							res[5]=rs.getString("area");
}
}
	catch(Exception e){
		System.out.println(e);
	}
	finally{
		try{
		con1.close();
		st1.close();
//		rs.close();
		}
		catch(Exception e){
		System.out.println(e);
		}
	}
	return res;
}



	public static int enquiry(String email, String blood) {
		int i=0;
		try{



			con1 = databasecon.getconnection();
			st1 = con1.createStatement();
			String sql=null;;
			sql="select "+blood+" from blood where id='"+email+"'";
			System.out.println(sql);
			ResultSet rs=null;
			rs=st1.executeQuery(sql);

		while(rs.next())
		{
		i=rs.getInt(1);
		}
		}
			catch(Exception e){
				System.out.println(e);
			}
			finally{
				try{
				con1.close();
				st1.close();
		//		rs.close();
				}
				catch(Exception e){
				System.out.println(e);
				}
			}
			return i;
		}




	public static String[] getEmails(String blood) {
		String email[]=null;
		Vector<String> v=new  		Vector<String>();

		try{



			con1 = databasecon.getconnection();
			st1 = con1.createStatement();
			String sql=null;;
			sql="select * from donor where blood='"+blood+"'";
			System.out.println(sql);
			ResultSet rs=null;
			rs=st1.executeQuery(sql);

		while(rs.next())
		{
			v.add(rs.getString("email"));
		}
	email=new String[v.size()];
		int i=0;
		if(v.size()>0){
		for (String v1:v )
		{
			email[i]=v1;
			i++;
		}
		}
		}
			catch(Exception e){
				System.out.println(e);
			}
			finally{
				try{
				con1.close();
				st1.close();
		//		rs.close();
				}
				catch(Exception e){
				System.out.println(e);
				}
			}
			return email;
		}



	
	public static void main(String[] args) 
	{
		
String[] r=Details.main("BCO001");
for(String rr:r)
		{
System.out.println(rr);
}



	}

}



