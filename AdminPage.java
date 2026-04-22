package SVNIT;
import  java.util.Scanner;
public class AdminPage 
{
	static Scanner sc=new Scanner(System.in);
	private String password;
	
	public static void login()
	{
		AdminPage ad=new AdminPage();
		
		System.out.print("------------------------WELCOME TO ADMIN LOGIN --------------------------");
		System.out.print("Enter your password ");
		String pass=sc.nextLine();
		if(pass.equals("1234"))
		{
			System.out.println("Welcome Admin-----");
			AdminPage.WorkPlace();
		}
		
		
	}
	public static void WorkPlace()
	{
		int sel;
		
		
		System.out.println("There are Student requests");
		System.out.println("Select one ");
		System.out.print("1]New Student Request\n2]Student Updates\n3]Student Drop subject\n4]lOG OUT");
		sel=sc.nextInt();
		
		
		switch(sel)
		{
		case	1	:	System.out.println("Showing you the new student Requests");
						BDBmanager.showRequests();
						AdminPage.WorkPlace();
						break;
						
		case	2	:	System.out.println("Showing you the student Update Requests");
						BDBmanager.handleSemesterRequests();
						AdminPage.WorkPlace();
						break;
						
		case 	3	: 	System.out.println("Showing you Subject droop Requests");
						BDBmanager.handleDropRequests();
						AdminPage.WorkPlace();
						
		case 	4	:	System.out.println("Loging out");
						BDBmanager.CloseCon();
						System.exit(0);
		default		: 	MainPage.Page();
		}
	}
	
}
