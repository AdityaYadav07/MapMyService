package map.cookies;
import javax.servlet.http.Cookie;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class ReadCookies
 */
@WebServlet("/ReadCookies")
public class ReadCookies extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ReadCookies() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		{
			Cookie[] cookieArray=request.getCookies();//it will return cookies
			String data=null;
			if(cookieArray!=null &&cookieArray.length>1)
			{
				for(Cookie c:cookieArray)
				{
					String name=c.getName();
					if(name.equals("myCookie"))
					{
						data=c.getValue();
						break;
					}
					
				}//for close
				
				System.out.println("data stored in cookie "+data);
				
				String[] array=data.split("#");
				String userEmail=array[0];
				String userPass=array[1];
				System.out.println("User email is "+userEmail);
				
				System.out.println("User pass is "+userPass);
			}
			
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
