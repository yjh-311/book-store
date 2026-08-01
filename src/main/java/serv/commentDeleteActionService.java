package serv;

import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class commentDeleteActionService implements CommaldHandler
{

	@Override
	public String process(HttpServletRequest request, HttpServletResponse response) throws ClassNotFoundException, SQLException
	{
		// TODO 자동 생성된 메소드 스텁
		return "commentDeleteAction";
	}

}
