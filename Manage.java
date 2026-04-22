package SVNIT;
import Extras.Delay;
import java.util.Scanner;
public class Manage 
{
	Scanner sc=new Scanner(System.in);
	public static void check(int n)
	{
		Manage Mj=new Manage();		
		switch(n)
		{
			case 1	: 	//Student
						Mj.LogOrSign("Student",Mj);
						break;
			case 2	:   // Professor
						System.out.print("Redirecting to Professor page ");
						Delay.delay(30);
						System.out.print(".");
						Delay.delay(30);
						System.out.print(".");
						Delay.delay(30);
						System.out.println(".");
						Mj.LogOrSign("Professor", Mj);
						break;
			case 3	:	//Admit
						System.out.print("Redirecting to Admin login ");
						Delay.delay(30);
						System.out.print(".");
						Delay.delay(30);
						System.out.print(".");
						Delay.delay(30);
						System.out.print(".");
						Delay.delay(30);
						AdminPage.login();
						break;
						
		}
	}
	void LogOrSign(String s1,Object obj)
	{
		int n;
	    Manage St = (Manage) obj;

	    System.out.println("Welcome " + s1);
	    System.out.println("1) LOG IN\n2) SIGN IN");
	    System.out.print("Enter Option : ");
	    n = sc.nextInt();
	    sc.nextLine();

	    if (s1.equalsIgnoreCase("Student")) {
	        if (n == 1) St.S_Log_In();
	        else if (n == 2) St.S_Sign_In();
	    } else if (s1.equalsIgnoreCase("Professor")) {
	        if (n == 1) P_login();
	    }
	}
	void  P_login()
	{
		int trial=3;
		
		if(trial!=0) 
		{
			int student_id;
			System.out.println("======== Log in =========");
				while(trial!=0)
				{
					System.out.println("You Have "+trial+" trial");
					System.out.print("Enter your username :");
					int userid= sc.nextInt();
					sc.nextLine();
					System.out.print("Enter your password :");
					String password = sc.nextLine();
					student_id = BDBmanager.Professor_login(userid, password);
					if(student_id!=-1)
					{
						Prof_page.ProfDesk(sc,userid);
					}
					else
					{
						trial--;
					}
				}
		}
		if(trial==0)
		{
			System.out.println("You are out of trials ");
			BDBmanager.CloseCon();
		}
	}
	void S_Log_In()
	{
		int trial=3;
		
		if(trial!=0) 
		{
			int student_id;
			System.out.println("======== Log in =========");
				while(trial!=0)
				{
					System.out.println("You Have "+trial+" trial");
					System.out.print("Enter your username :");
					String username = sc.nextLine();
					System.out.print("Enter your password :");
					String password = sc.nextLine();
					student_id = BDBmanager.Student_login(username, password);
					if(student_id!=-1)
					{
						Student_page.Student_info(student_id);
					}
					else
					{
						trial--;
					}
				}
		}
		if(trial==0)
		{
			System.out.println("You are out of trials ");
			BDBmanager.CloseCon();
		}
	
	}
	void S_Sign_In() 
	{
		int key;
		float[] arr=new float[8];
		System.out.println("======== sign in =========");
		System.out.print("Enter your name  : ");
		String name = sc.nextLine();
		System.out.print("Enter your username : ");
		String username = sc.nextLine();
		BDBmanager.check(username);
		System.out.print("Enter your Password : ");
		String password = sc.nextLine();
		BDBmanager.Show_dep();
		System.out.print("Enter your Department id : ");
		int dep = sc.nextInt();
		System.out.print("you are in Semester 1");
		int sem = 1;
		System.out.println("This are your subjects ");
		BDBmanager.showSubjectsPreview(dep,sem);
		
		key=BDBmanager.Student_req(name, username, password, dep, sem);
//		System.out.print("Enter GPA");
//		for(int i=0;i<sem-1;i++)
//		{
//			System.out.print("Enter SEM-"+(i+1)+"GPA : ");
//			arr[i]=sc.nextFloat();
//		}
//		BDBmanager.req_gp(arr, key, sem);
		sc.nextLine();
		System.out.print("Your data is Taken \nyour id will be created after admins approval ");
		MainPage.Page();
	}
}
