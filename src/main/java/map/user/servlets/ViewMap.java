package map.user.servlets;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import map.beans.Businessdetails;
import map.dao.UserDao;

/**
 * Servlet implementation class ViewMap
 */
@WebServlet("/ViewMap")
public class ViewMap extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ViewMap() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		
		UserDao dao=new UserDao();
		
		ArrayList<Businessdetails>businessList=dao.viewAllBusiness();
		for(Businessdetails b:businessList)
		{
		
		System.out.println(b.getBusiness_name());
		/* System.out.println(b.getLocation_lat()); */
		System.out.println(b.getEmail());
		System.out.println(b.getDescription());
		System.out.println(b.getPhone());
		System.out.println(b.getAddress());
		System.out.println(b.getGst_no());
		System.out.println(b.getLocation_lat());
		System.out.println(b.getLocation_long());
		System.out.println(b.getBusiness_icon());
		System.out.println(b.getCity());
		
	}
		request.setAttribute("bData", businessList);
	RequestDispatcher rd=request.getRequestDispatcher("/user/view_map.jsp");
	rd.forward(request, response);
		
	/*
	 * RequestDispatcher rd=request.getRequestDispatcher("/user/view_map.jsp");
	 * rd.forward(request, response);
	 */
		
		//rd.include(request, response);
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}