package user;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class UserDAO
{
	private Connection conn;
	private PreparedStatement pstmt;
	private ResultSet rs;

	public UserDAO()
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

	public int login(String userID, String userPassword)
	{
		String SQL = "SELECT user_pwd FROM USER WHERE user_id = ?";
		try
		{
			pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, userID);
			rs = pstmt.executeQuery();

			if (rs.next())
			{
				if (rs.getString(1).equals(userPassword))
				{
					return 1; // 로그인 성공
				}
				else
				{
					return 0; // 비밀번호 불일치
				}
			}
			return -1; // 아이디가 없음
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -2; // 데이터베이스 오류
	}

	public int join(User user)
	{
		String SQL = "INSERT INTO USER VALUES(?, ?, ?, ?)";
		try
		{
			pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, user.getUser_id());
			pstmt.setString(2, user.getUser_pwd());
			pstmt.setString(3, user.getUser_name());
			pstmt.setInt(4, getNext());
			return pstmt.executeUpdate();
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -1; // 데이터베이스 오류
	}

	public int check(String user_id)
	{
		if (user_id.equals("")) return 1;
		try
		{
			String query = "SELECT COUNT(*) FROM user WHERE user_id = ?";
			PreparedStatement pstmt = conn.prepareStatement(query);
			pstmt.setString(1, user_id);
			ResultSet rs = pstmt.executeQuery();

			// 결과 처리
			if (rs.next())
			{
				int count = rs.getInt(1);
				if (count > 0)
				{

					return 1;
				}
				else
				{
					return -1;
				}
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}

		return 1;
	}

	public String getUserName(String userID)
	{
		String SQL = " select user_name from user where user_id = ?";
		try
		{
			pstmt = conn.prepareStatement(SQL);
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

	public int getSeller(String userID)
	{
		String SQL = "select seller from user where user_id = ?;";
		try
		{
			pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, userID);
			rs = pstmt.executeQuery();

			if (rs.next())
			{
				return rs.getInt(1);
			}
			return -1; // 아이디가 없음
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -1;
	}

	public ArrayList<User> getList(int pageNumber)
	{
		String SQL = "SELECT * FROM user WHERE seller < ? ORDER BY seller desc LIMIT 10";
		ArrayList<User> list = new ArrayList<User>();
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, getNext() - (pageNumber - 1) * 10);
			rs = pstmt.executeQuery();
			while (rs.next())
			{
				User bbs = new User();
				bbs.setUser_id(rs.getString(1));
				bbs.setUser_pwd(rs.getString(2));
				bbs.setUser_name(rs.getString(3));
				bbs.setSeller(rs.getInt(4));
				list.add(bbs);
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return list;
	}

	public int getNext()
	{
		String SQL = "SELECT seller FROM user ORDER BY seller DESC";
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

	public int getListCount()
	{
		String SQL = "select count(*) from user";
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
}
