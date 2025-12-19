package org.order.pizza;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet implementation class OrderServlet
 */
public class OrderServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public OrderServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("inside doPost : ");
		String price = null;
		String type = request.getParameter("pizzaType");
		String flavour = request.getParameter("pizzaFlavour");
		String crust = request.getParameter("pizzatossed");
		String size = request.getParameter("pizzasize");
		if(size.equalsIgnoreCase("small"))
			price = "2.99$";
		else if(size.equalsIgnoreCase("medium"))
			price = "3.99$";
		else if(size.equalsIgnoreCase("large"))
			price = "4.99$";
		else if(size.equalsIgnoreCase("extra large"))
			price = "5.99$";

		String userName = request.getParameter("fullname");
		String userphoneNo = request.getParameter("phone");
		String userAddress = request.getParameter("address");
		
		DBconnection dBconnection = new DBconnection();
		
		int userId = dBconnection.getUser(userphoneNo);
		
		if(userId == -1)
			userId = dBconnection.createUser(userName, userphoneNo, userAddress);
		  		
		dBconnection.placeOrder(type, flavour, size , price , crust , userId);
		
	       // Forward the request to the JSP page
        RequestDispatcher dispatcher = request.getRequestDispatcher("index.jsp");
        dispatcher.forward(request, response);
	}

}
