package serv;

import java.io.FileInputStream;
import java.io.IOException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Properties;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebInitParam;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns="*.do",
initParams={@WebInitParam(name="config"
,
value="/WEB-INF/commandHandler.properties")})

public class ControllerServlet extends HttpServlet
{
	private static final long serialVersionUID = 1L;

	public ControllerServlet()
	{
		super();
	}

	private Map<String, CommaldHandler> commandHandlerMap = new HashMap<>();

	public void init(ServletConfig config) throws ServletException
	{
		String configFile = config.getInitParameter("config");
		Properties prop = new Properties();
		String configFilePath = config.getServletContext().getRealPath(configFile);

		try (FileInputStream fis = new FileInputStream(configFilePath))
		{
			prop.load(fis);
		}
		catch (IOException e)
		{
			throw new ServletException(e);
		}

		Iterator<Object> keyIter = prop.keySet().iterator();
		while (keyIter.hasNext())
		{
			String command = (String) keyIter.next();
			String handlerClassName = prop.getProperty(command);
			try
			{
				Class<?> handlerClass = Class.forName(handlerClassName);
				CommaldHandler handlerInstance = (CommaldHandler) handlerClass.newInstance();
				commandHandlerMap.put(command, handlerInstance);
			}
			catch (ClassNotFoundException | InstantiationException | IllegalAccessException e)
			{
				throw new ServletException(e);
			}
		}
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{

		try
		{
			process(request, response);
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		doGet(request, response);
	}

	private void process(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		
		
			String command = request.getRequestURI();
			command = command.substring(request.getContextPath().length() + 1);
			
			CommaldHandler handler = commandHandlerMap.get(command);
			
			String viewPage = null;
			try
			{
				viewPage = handler.process(request, response);
			}
			catch (Exception e)
			{
				//System.out.println(command);
				throw new ServletException(e);
			}
			
			if(viewPage != null)
			{
					RequestDispatcher rd = request.getRequestDispatcher("/" + viewPage + ".jsp");
					rd.forward(request, response);
			}
		}
}
