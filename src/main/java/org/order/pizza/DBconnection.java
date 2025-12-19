package org.order.pizza;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DBconnection {
    private static final String READ_QUERY = "select type,flavour,size,price,crust,userid from order_info";

    private static final String INSERT_QUERY = "insert into order_info(type,flavour,size,price,crust,userid) values(?,?,?,?,?,?)";

    private static final String USER_INSERT_QUERY = "insert into user_info(name,phoneNo,address) values(?,?,?)";
    
    public void placeOrder(String type, String flavour, String size, String price, String crust , int userId) {
    	try {
    		Class.forName("com.mysql.jdbc.Driver");
    	
    		Connection connection=DriverManager.getConnection(  
    				"jdbc:mysql://localhost:3306/order_pizza","root","");  
    	
    		PreparedStatement preparedStatement = connection.prepareStatement(INSERT_QUERY);
    		preparedStatement.setString(1, type);
    		preparedStatement.setString(2, flavour);    	
    		preparedStatement.setString(3, size);
    		preparedStatement.setString(4, price);
    		preparedStatement.setString(5, crust);
    		preparedStatement.setInt(6, userId);
    	
    		preparedStatement.executeUpdate();
        
    	} catch (SQLException | ClassNotFoundException e) {
        	e.printStackTrace();
        }
    }
    public void readData() {

    	try {
    	Class.forName("com.mysql.jdbc.Driver");
    	
    	Connection connection=DriverManager.getConnection(  
    	"jdbc:mysql://localhost:3306/order_pizza","root","");  
    	
    	// Step 2:Create a statement using connection object
            Statement stmt = connection.createStatement();
            // Step 3: Execute the query or update query
            ResultSet rs = stmt.executeQuery(READ_QUERY);

            // Step 4: Process the ResultSet object.
            while (rs.next()) {
                String type = rs.getString("type");
                String flavour = rs.getString("flavour");
                String size = rs.getString("size");
                String price = rs.getString("price");
                String crust = rs.getString("crust");

                System.out.println(type + "," + flavour + "," + size + "," + price + "," + crust);
            }
        } catch (SQLException | ClassNotFoundException e) {
        	e.printStackTrace();
        }
    }
	public int createUser(String userName, String userphoneNo, String userAddress) {
		// TODO Auto-generated method stub
        ResultSet generatedKeys = null;

	   	try {
    		Class.forName("com.mysql.jdbc.Driver");
    	
    		Connection connection=DriverManager.getConnection(  
    				"jdbc:mysql://localhost:3306/order_pizza","root","");  
    	
    		PreparedStatement preparedStatement = connection.prepareStatement(USER_INSERT_QUERY,PreparedStatement.RETURN_GENERATED_KEYS);
    		preparedStatement.setString(1, userName);
    		preparedStatement.setString(2, userphoneNo);    	
    		preparedStatement.setString(3, userAddress);
    		
            int affectedRows = preparedStatement.executeUpdate();
            if (affectedRows > 0) {
                // Retrieve the generated keys
                generatedKeys = preparedStatement.getGeneratedKeys();
                if (generatedKeys.next()) {
                    // Get the primary key value
                    int primaryKey = generatedKeys.getInt(1);
                    return primaryKey;
                }
            }
        
    	} catch (SQLException | ClassNotFoundException e) {
        	e.printStackTrace();
        }
		return 0;
	}

	public int getUser(String userphoneNo) {
        int id=-1;

        try {
        	
    		Class.forName("com.mysql.jdbc.Driver");

    		// Creating statement
        	Connection connection=DriverManager.getConnection(  
    				"jdbc:mysql://localhost:3306/order_pizza","root","");  
        	  Statement stmt = connection.createStatement();

            // Query to retrieve the column data
        	  ResultSet rs1 = stmt.executeQuery("SELECT userid from user_info where phoneNo='"+userphoneNo+"'");

            // Iterating through the result set
            while (rs1.next()) {
                id = rs1.getInt("userid");
            }

        } catch (SQLException | ClassNotFoundException sqlEx) {
            sqlEx.printStackTrace();
        } 
        
        return id;
	}
}