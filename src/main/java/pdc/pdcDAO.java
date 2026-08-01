package pdc;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class pdcDAO 
{
	private Connection conn;
	private ResultSet rs;

	public pdcDAO() 
	{
		try {
			String dbURL = "jdbc:mysql://localhost:3306/spmall?serverTimezone=UTC";
			String dbID = "root";
			String dbPassword = "kusatyd";
			Class.forName("com.mysql.jdbc.Driver");
			conn = DriverManager.getConnection(dbURL, dbID, dbPassword);
		} catch (Exception e) {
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
			if(rs.next())
			{
				return rs.getString(1);
			}
		}
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		return ""; //데이터베이스 오류
	}

	public int getNext()
	{
		String SQL = "SELECT pd_no FROM product ORDER BY pd_no DESC";
		try 
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			rs = pstmt.executeQuery();
			if(rs.next())
			{
				return rs.getInt(1) + 1;
			}
			return 1;  //현재 게시물이 없는 경우
		}
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		return -1; //데이터베이스 오류
	}

	public int write(String userID, String name, String explane, int price, String writer, int page, String writedDate, String conName)
	{
		String SQL = "insert into product values(?,?,?,?,?,?,?,?,?,?,?);";
		try 
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);

			pstmt.setString(1, userID);
			pstmt.setInt(2, getNext());
			pstmt.setString(3, name);
			pstmt.setString(4, explane);
			pstmt.setInt(5, price);
			pstmt.setInt(6, 1);
			pstmt.setString(7, getDate());
			pstmt.setString(8, writer);
			pstmt.setInt(9, page);
			pstmt.setString(10, writedDate);
			pstmt.setString(11, conName);


			return pstmt.executeUpdate();
		}
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		return -1; //데이터베이스 오류
	}
	
	public int update(int id, String userID, String name, String explane, int price, String writer, int page, String writedDate, String conName)
	{
		String SQL = "update product set user_id=?,pd_name=?,pd_explane=?,pd_price=?,pd_available=?,pd_date=?,pd_writer=?,pd_page=?,pd_writed_date=?,pd_com_name=? where pd_no=?";
		try 
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);

			pstmt.setString(1, userID);
			pstmt.setInt(11, id);
			pstmt.setString(2, name);
			pstmt.setString(3, explane);
			pstmt.setInt(4, price);
			pstmt.setInt(5, 1);
			pstmt.setString(6, getDate());
			pstmt.setString(7, writer);
			pstmt.setInt(8, page);
			pstmt.setString(9, writedDate);
			pstmt.setString(10, conName);


			return pstmt.executeUpdate();
		}
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		return -1; //데이터베이스 오류
	}

	public ArrayList<pdc> getList(int pageNumber)
	{
		String SQL = "SELECT * FROM product WHERE pd_no < ? AND pd_available = 1 ORDER BY pd_no desc LIMIT 12";
		ArrayList<pdc> list = new ArrayList<pdc>();
		try 
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, getNext() - (pageNumber - 1) * 12);
			rs = pstmt.executeQuery();
			while(rs.next())
			{
				pdc bbs = new pdc();
				bbs.setUser_id(rs.getString(1));
				bbs.setPd_no(rs.getInt(2));
				bbs.setPd_name(rs.getString(3));
				bbs.setPd_explane(rs.getString(4));
				bbs.setPd_price(rs.getInt(5));
				bbs.setPd_available(rs.getInt(6));
				bbs.setPd_date(rs.getString(7));
				bbs.setPd_writer(rs.getString(8));
				bbs.setPd_page(rs.getInt(9));
				bbs.setPd_writed_date(rs.getString(10));
				bbs.setPd_com_name(rs.getString(11));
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
		String SQL = "SELECT * FROM board WHERE post_id < ? AND post_available = 1";
		try 
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, getNext() - (pageNumber - 1) * 10);
			rs = pstmt.executeQuery();
			if(rs.next())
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


	public pdc getPdc(int bbsID) {
		String SQL = "SELECT * FROM product WHERE pd_no = ?";

		try 
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, bbsID);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				pdc bbs = new pdc();
				bbs.setUser_id(rs.getString(1));
				bbs.setPd_no(rs.getInt(2));
				bbs.setPd_name(rs.getString(3));
				bbs.setPd_explane(rs.getString(4));
				bbs.setPd_price(rs.getInt(5));
				bbs.setPd_available(rs.getInt(6));
				bbs.setPd_date(rs.getString(7));
				bbs.setPd_writer(rs.getString(8));
				bbs.setPd_page(rs.getInt(9));
				bbs.setPd_writed_date(rs.getString(10));
				bbs.setPd_com_name(rs.getString(11));
				return bbs;
			}			
		} 
		catch(Exception e) 
		{
			e.printStackTrace();
		}
		return null;
	}


	public int update(int bbsID, String title, String content) {
		String SQL = "update board set post_title = ?, post_content = ? where post_id = ?";

		try 
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, title);
			pstmt.setString(2, content);
			pstmt.setInt(3, bbsID);
			return pstmt.executeUpdate();
		} 
		catch(Exception e) 
		{
			e.printStackTrace();
		}
		return -1;
	}


	public int delete(int bbsID) {
		String SQL = "UPDATE product SET pd_available = 0 WHERE pd_no = ?";
		try {
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, bbsID);

			return pstmt.executeUpdate();
		} catch(Exception e) {
			e.printStackTrace();
		}
		return -1; // 데이터베이스 오류
	}

	public List<Integer> getPageList(int postCount) 
	{
		if (postCount < 11) 
		{
			return Collections.singletonList(1);
		}
		int pageCount = (postCount + 11) / 12;
		List<Integer> pageList = new ArrayList<>();
		for (int i = 1; i <= pageCount; i++) 
		{
			pageList.add(i);
		}
		return pageList;
	}

	public int getListCount()
	{
		String SQL = "select count(*) from product where pd_available = 1";
		try 
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			rs = pstmt.executeQuery();
			if(rs.next())
			{
				return rs.getInt(1);
			}
			return 1;  //현재 게시물이 없는 경우
		}
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		return -1; //데이터베이스 오류
	}

	public String getUserName(String userID)
	{
		String SQL = "select user_name from user where user_id = ?";
		try {
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1,userID);
			rs = pstmt.executeQuery();

			if (rs.next()) {
				return rs.getString(1);
			}
			return null; // 아이디가 없음
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	public String getComName(String userID)
	{
		String SQL = "select pd_com_name from product where user_id = ?";
		try {
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1,userID);
			rs = pstmt.executeQuery();

			if (rs.next()) {
				return rs.getString(1);
			}
			return null; // 아이디가 없음
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	public String getName(int userID)
	{
		String SQL = "select pd_name from product where pd_no = ?";
		try {
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1,userID);
			rs = pstmt.executeQuery();

			if (rs.next()) {
				return rs.getString(1);
			}
			return null; // 아이디가 없음
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

}
