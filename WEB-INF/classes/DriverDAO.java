

package CT;

import databaseconnection.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class DriverDAO {

    public static ResultSet getData(String id) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        String query = "SELECT * FROM driver where userid=?";

        try {
            conn = databasecon.getconnection();
            stmt = conn.prepareStatement(query);
            stmt.setString(1, id);

            rs = stmt.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        } 
        return rs;
    }
}
