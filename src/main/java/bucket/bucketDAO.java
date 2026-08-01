package bucket;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class bucketDAO
{
	private Connection conn;
	private ResultSet rs;

	public bucketDAO()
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

	public int getNext()
	{
		String SQL = "SELECT no FROM bucket ORDER BY no DESC";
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

	public int write(String userID, int pd_no, int pd_count, int sum_price)
	{
		String SQL = "insert into bucket values(?,?,?,?,?,?)";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);

			pstmt.setInt(1, getNext());
			pstmt.setInt(2, pd_no);
			pstmt.setString(3, userID);
			pstmt.setInt(4, 1);
			pstmt.setInt(5, pd_count);
			pstmt.setInt(6, sum_price);

			return pstmt.executeUpdate();
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -1; // 데이터베이스 오류
	}
	
	public int getSum_price(int bbsID) {
		String SQL = "SELECT sum_price FROM bucket WHERE no = ?";

		try 
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, bbsID);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				return rs.getInt(1);
			}			
		} 
		catch(Exception e) {
			e.printStackTrace();
		}
		return -1;
	}
	
	public bucket getbucket(int bbsID) {
		String SQL = "SELECT * FROM bucket WHERE pd_no = ?";

		try 
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, bbsID);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				bucket bbs = new bucket();
				bbs.setNo(rs.getInt(1));
				bbs.setPd_no(rs.getInt(2));
				bbs.setUser_id(rs.getString(3));
				bbs.setBc_available(rs.getInt(4));
				bbs.setPd_count(rs.getInt(5));
				bbs.setSum_price(rs.getInt(6));
				return bbs;
			}			
		} 
		catch(Exception e) {
			e.printStackTrace();
		}
		return null;
	}
	
	public ArrayList<bucket> getbuyList(String userID)
	{
		String SQL = "SELECT * FROM bucket WHERE user_id = ? AND bc_available = 1 ORDER BY no desc";
		ArrayList<bucket> list = new ArrayList<bucket>();
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, userID);
			rs = pstmt.executeQuery();
			while (rs.next())
			{
				bucket bbs = new bucket();
				bbs.setNo(rs.getInt(1));
				bbs.setPd_no(rs.getInt(2));
				bbs.setUser_id(rs.getString(3));
				bbs.setBc_available(rs.getInt(4));
				bbs.setPd_count(rs.getInt(5));
				bbs.setSum_price(rs.getInt(6));
				list.add(bbs);
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return list;
	}

	public ArrayList<bucket> getList(int pageNumber, String userID)
	{
		String SQL = "SELECT * FROM bucket WHERE no < ? AND bc_available = 1 and user_id=? ORDER BY no desc LIMIT 12";
		ArrayList<bucket> list = new ArrayList<bucket>();
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, getNext() - (pageNumber - 1) * 13);
			pstmt.setString(2, userID);
			rs = pstmt.executeQuery();
			while (rs.next())
			{
				bucket bbs = new bucket();
				bbs.setNo(rs.getInt(1));
				bbs.setPd_no(rs.getInt(2));
				bbs.setUser_id(rs.getString(3));
				bbs.setBc_available(rs.getInt(4));
				bbs.setPd_count(rs.getInt(5));
				bbs.setSum_price(rs.getInt(6));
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
		String SQL = "SELECT * FROM bucket WHERE no < ? AND bc_available = 1";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, getNext() - (pageNumber - 1) * 12);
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
	
	

	public int delete(int bbsID)
	{
		String SQL = "UPDATE bucket SET bc_available = 0 WHERE no = ?";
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

	public int getListCount()
	{
		String SQL = "select count(*) from bucket where bc_available = 1";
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
	
	public int getCount(String id)
	{
		String SQL = "select count(*) from bucket where user_id=? and bc_available = 1";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, id);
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
}
