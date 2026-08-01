package serv;

import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import pdc.pdc;
import pdc.pdcDAO;

public class admin_bookService implements CommaldHandler
{

	@Override
	public String process(HttpServletRequest request, HttpServletResponse response) throws ClassNotFoundException, SQLException
	{
		return "admin_book";
	}

}
