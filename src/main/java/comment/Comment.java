package comment;

public class Comment
{
	private int post_id;
	private String user_id;
	private String comment_text;
	private int comment_available;
	private int comment_id;
	private String comment_date;

	public int getPost_id()
	{
		return post_id;
	}

	public void setPost_id(int post_id)
	{
		this.post_id = post_id;
	}

	public String getUser_id()
	{
		return user_id;
	}

	public void setUser_id(String user_id)
	{
		this.user_id = user_id;
	}

	public String getComment_text()
	{
		return comment_text;
	}

	public void setComment_text(String comment_text)
	{
		this.comment_text = comment_text;
	}

	public int getComment_available()
	{
		return comment_available;
	}

	public void setComment_available(int comment_available)
	{
		this.comment_available = comment_available;
	}

	public int getComment_id()
	{
		return comment_id;
	}

	public void setComment_id(int comment_id)
	{
		this.comment_id = comment_id;
	}

	public String getComment_date()
	{
		return comment_date;
	}

	public void setComment_date(String comment_date)
	{
		this.comment_date = comment_date;
	}

}
