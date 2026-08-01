package order;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class orderDAO
{
	private Connection conn;
	private ResultSet rs;

	public orderDAO()
	{
		try
		{
			String dbURL = "jdbc:mysql://localhost:3306/spmall?serverTimezone=UTC";
			String dbID = "root";
			String dbPassword = "kusatyd";
			Class.forName("com.mysql.jdbc.Driver");
			conn = DriverManager.getConnection(dbURL, dbID, dbPassword);
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
	}

	public String getDate()
	{
		String SQL = "SELECT NOW()";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			rs = pstmt.executeQuery();
			if (rs.next())
			{
				return rs.getString(1);
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return ""; // 데이터베이스 오류
	}

	public int getNext()
	{
		String SQL = "SELECT order_no FROM order_ ORDER BY order_no DESC";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			rs = pstmt.executeQuery();
			if (rs.next())
			{
				return rs.getInt(1) + 1;
			}
			return 1; // 현재 게시물이 없는 경우
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -1; // 데이터베이스 오류
	}

	public int write(String pd_name, int pd_count, String user_name, String phone_number, String address, String address_v, int sum_price, String pay_type, String order_status, String user_id)
	{
		String SQL = "insert into order_ values(?,?,?,?,?,?,?,?,?,?,?,?,?);";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);

			pstmt.setInt(1, getNext());
			pstmt.setString(2, pd_name);
			pstmt.setInt(3, pd_count);
			pstmt.setString(4, user_name);
			pstmt.setString(5, phone_number);
			pstmt.setString(6, address);
			pstmt.setString(7, address_v);
			pstmt.setInt(8, sum_price);
			pstmt.setString(9, pay_type);
			pstmt.setString(10, order_status);
			pstmt.setString(11, getDate());
			pstmt.setString(12, user_id);
			pstmt.setInt(13, 1);

			return pstmt.executeUpdate();
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -1; // 데이터베이스 오류
	}

	public order getList(int pageNumber)
	{
		String SQL = "SELECT * FROM order_ WHERE order_no = ? AND order_available = 1 ORDER BY order_no desc";
		/* ArrayList<order> list = new ArrayList<order>(); */
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, pageNumber);
			rs = pstmt.executeQuery();
			order bbs = new order();
			if (rs.next())
			{
				bbs.setOrder_no(rs.getInt(1));
				bbs.setPd_name(rs.getString(2));
				bbs.setPd_count(rs.getInt(3));
				bbs.setUser_name(rs.getString(4));
				bbs.setPhone_number(rs.getString(5));
				bbs.setAddress(rs.getString(6));
				bbs.setAddress_v(rs.getString(7));
				bbs.setSum_price(rs.getInt(8));
				bbs.setPay_type(rs.getString(9));
				bbs.setOrder_status(rs.getString(10));
				bbs.setOrder_date(rs.getString(11));
				bbs.setUser_id(rs.getString(12));
				bbs.setOrder_available(rs.getInt(13));
				return bbs;
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return null;
	}

	public ArrayList<order> getOrderViewList(String pageNumber)
	{
		String SQL = "SELECT * FROM order_ WHERE user_id = ? AND order_available = 1 ORDER BY order_no desc";
		ArrayList<order> list = new ArrayList<order>();
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, pageNumber);
			rs = pstmt.executeQuery();
			
			while (rs.next())
			{
				order bbs = new order();
				bbs.setOrder_no(rs.getInt(1));
				bbs.setPd_name(rs.getString(2));
				bbs.setPd_count(rs.getInt(3));
				bbs.setUser_name(rs.getString(4));
				bbs.setPhone_number(rs.getString(5));
				bbs.setAddress(rs.getString(6));
				bbs.setAddress_v(rs.getString(7));
				bbs.setSum_price(rs.getInt(8));
				bbs.setPay_type(rs.getString(9));
				bbs.setOrder_status(rs.getString(10));
				bbs.setOrder_date(rs.getString(11));
				bbs.setUser_id(rs.getString(12));
				bbs.setOrder_available(rs.getInt(13));
				list.add(bbs);
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return list;
	}

	public ArrayList<order> getList1(int pageNumber)
	{
		String SQL = "SELECT * FROM order_ WHERE order_no < ? AND order_available = 1 ORDER BY order_no desc";
		ArrayList<order> list = new ArrayList<order>();
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, getNext() - (pageNumber - 1) * 10);
			rs = pstmt.executeQuery();
			while (rs.next())
			{
				order bbs = new order();
				bbs.setOrder_no(rs.getInt(1));
				bbs.setPd_name(rs.getString(2));
				bbs.setPd_count(rs.getInt(3));
				bbs.setUser_name(rs.getString(4));
				bbs.setPhone_number(rs.getString(5));
				bbs.setAddress(rs.getString(6));
				bbs.setAddress_v(rs.getString(7));
				bbs.setSum_price(rs.getInt(8));
				bbs.setPay_type(rs.getString(9));
				bbs.setOrder_status(rs.getString(10));
				bbs.setOrder_date(rs.getString(11));
				bbs.setUser_id(rs.getString(12));
				bbs.setOrder_available(rs.getInt(13));
				list.add(bbs);
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return list;
	}

	public boolean nextPage(int pageNumber)
	{
		String SQL = "SELECT * FROM order_ WHERE order_no < ? AND order_available = 1";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, getNext() - (pageNumber - 1) * 10);
			rs = pstmt.executeQuery();
			if (rs.next())
			{
				return true;
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return false;
	}

	public order getOrder(int bbsID)
	{
		String SQL = "SELECT * FROM order_ WHERE order_no = ?";

		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, bbsID);
			rs = pstmt.executeQuery();
			if (rs.next())
			{
				order bbs = new order();
				bbs.setOrder_no(rs.getInt(1));
				bbs.setPd_name(rs.getString(2));
				bbs.setPd_count(rs.getInt(3));
				bbs.setUser_name(rs.getString(4));
				bbs.setPhone_number(rs.getString(5));
				bbs.setAddress(rs.getString(6));
				bbs.setAddress_v(rs.getString(7));
				bbs.setSum_price(rs.getInt(8));
				bbs.setPay_type(rs.getString(9));
				bbs.setOrder_status(rs.getString(10));
				bbs.setOrder_date(rs.getString(11));
				bbs.setUser_id(rs.getString(12));
				bbs.setOrder_available(rs.getInt(13));
				return bbs;
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return null;
	}

	public int update(int order_no, String order_status)
	{
		String SQL = "update order_ set order_status = ? where order_no = ?";

		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(2, order_no);
			pstmt.setString(1, order_status);
			return pstmt.executeUpdate();
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -1;
	}

	
	
	public int delete(int bbsID)
	{
		String SQL = "UPDATE order_ SET order_available = 0 WHERE order_no = ?";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, bbsID);

			return pstmt.executeUpdate();
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -1; // 데이터베이스 오류
	}

	public List<Integer> getPageList(int postCount)
	{
		if (postCount < 10)
		{
			return Collections.singletonList(1);
		}
		int pageCount = (postCount + 9) / 10;
		List<Integer> pageList = new ArrayList<>();
		for (int i = 1; i <= pageCount; i++)
		{
			pageList.add(i);
		}
		return pageList;
	}

	public int getListCount()
	{
		String SQL = "select count(*) from order_ where order_available = 1";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			rs = pstmt.executeQuery();
			if (rs.next())
			{
				return rs.getInt(1);
			}
			return 1; // 현재 게시물이 없는 경우
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -1; // 데이터베이스 오류
	}

	public String getUserName(String userID)
	{
		String SQL = "select user_name from order_ where user_id = ?";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, userID);
			rs = pstmt.executeQuery();

			if (rs.next())
			{
				return rs.getString(1);
			}
			return null; // 아이디가 없음
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return null;
	}

}
