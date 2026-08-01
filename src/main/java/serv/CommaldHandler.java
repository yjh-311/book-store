package serv;

import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public interface CommaldHandler
{
	public String process(HttpServletRequest request, 
			HttpServletResponse response) throws ClassNotFoundException, SQLException;
}
