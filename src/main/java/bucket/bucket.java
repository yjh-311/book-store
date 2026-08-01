package bucket;

public class bucket
{
	private int no;
	private int pd_no;
	private String user_id;
	private int bc_available;
	private int sum_price;
	private int pd_count;
	
	public int getSum_price()
	{
		return sum_price;
	}
	public void setSum_price(int sum_price)
	{
		this.sum_price = sum_price;
	}
	public int getPd_count()
	{
		return pd_count;
	}
	public void setPd_count(int pd_count)
	{
		this.pd_count = pd_count;
	}
	public int getBc_available()
	{
		return bc_available;
	}
	public void setBc_available(int bc_available)
	{
		this.bc_available = bc_available;
	}
	public int getNo()
	{
		return no;
	}
	public void setNo(int no)
	{
		this.no = no;
	}
	public int getPd_no()
	{
		return pd_no;
	}
	public void setPd_no(int pd_no)
	{
		this.pd_no = pd_no;
	}
	public String getUser_id()
	{
		return user_id;
	}
	public void setUser_id(String user_id)
	{
		this.user_id = user_id;
	}
	
	
}
