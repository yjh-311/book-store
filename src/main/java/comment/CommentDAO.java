package comment;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class CommentDAO
{
	private Connection conn; // db에 접근하는 객체
	private ResultSet rs;

	public CommentDAO()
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
		String SQL = "SELECT comment_id FROM comment ORDER BY comment_id DESC";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			rs = pstmt.executeQuery();
			if (rs.next())
			{
				return rs.getInt(1) + 1;
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return 1; // 첫번째 댓글인 경우
	}

	public int write(int bbsID, String userID, String commentText)
	{
		String SQL = "INSERT INTO comment VALUES(?, ?, ?, ?, ?, ?)";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);

			pstmt.setInt(1, bbsID);
			pstmt.setString(2, userID);
			pstmt.setString(3, commentText);
			pstmt.setInt(4, 1);
			pstmt.setInt(5, getNext());
			pstmt.setString(6, getDate());

			return pstmt.executeUpdate();
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -1; // 데이터베이스 오류
	}

	public String getUpdateComment(int commentID)
	{
		String SQL = "SELECT comment_text FROM comment WHERE comment_id = ?";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, commentID);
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
		return ""; // 오류
	}

	public ArrayList<Comment> getList(int bbsID)
	{
		String SQL = "SELECT * FROM comment WHERE post_id= ? AND comment_available = 1 ORDER BY comment_id DESC";
		ArrayList<Comment> list = new ArrayList<Comment>();
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, bbsID);
			rs = pstmt.executeQuery();
			while (rs.next())
			{
				Comment cmt = new Comment();
				cmt.setPost_id(rs.getInt(1));
				cmt.setUser_id(rs.getString(2));
				cmt.setComment_text(rs.getString(3));
				cmt.setComment_available(rs.getInt(4));
				cmt.setComment_id(rs.getInt(5));
				cmt.setComment_date(rs.getString(6));
				list.add(cmt);
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return list; // 데이터베이스 오류
	}

	public int update(int commentID, String commentText)
	{
		String SQL = "UPDATE comment SET comment_text = ? WHERE comment_id LIKE ?";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, commentText);
			pstmt.setInt(2, commentID);
			return pstmt.executeUpdate();
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -1; // 데이터베이스 오류
	}

	public Comment getComment(int commentID)
	{
		String SQL = "SELECT * FROM comment WHERE comment_id = ? ORDER BY comment_id DESC";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, commentID);
			rs = pstmt.executeQuery();
			while (rs.next())
			{
				Comment cmt = new Comment();
				cmt.setPost_id(rs.getInt(1));
				cmt.setUser_id(rs.getString(2));
				cmt.setComment_text(rs.getString(3));
				cmt.setComment_available(rs.getInt(4));
				cmt.setComment_id(rs.getInt(5));
				cmt.setComment_date(rs.getString(6));
				return cmt;
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return null;
	}

	public int delete(int commentID)
	{
		String SQL = "UPDATE comment SET comment_available = 0 WHERE comment_id = ?";
		try
		{
			PreparedStatement pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, commentID);
			return pstmt.executeUpdate();
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return -1; // 데이터베이스 오류
	}
}