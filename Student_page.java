package SVNIT;
import java.util.Scanner;
import Extras.Delay;
public class Student_page 
{
	public static void Student_info(int student_id)
	{
		int sel=0;
		Scanner sc=new Scanner(System.in);
		System.out.println("Successfully Logged in to your Account");
		
		while(sel!=-1)
		{
			System.out.println("Enter your choice ");
			System.out.print("1] CGPA \n2]GPA \n3]SUBJECTS \n4]INFO \n5]UPDATE \n6]Drop subject\n7]Schedule\n8]Complain\n9]Complain Status\n10]Log out");
			sel=sc.nextInt();
			switch(sel)
			{
			case	1	:	System.out.println("Here are your CGPA ");
							int year=1;
							float[] gpa=BDBmanager.Student_GPA(student_id,"CGPA");
							for(int i =0;i<7;i=i+2)
							{
								if(gpa[i+1]!=0)
								{
									System.out.println("CPGA OF YEAR-"+year+" : "+(gpa[i]+gpa[i+1])/2);
									year++;
								}
								else
								{
									break;
								}
							}
							break;
							
			case	2	:	System.out.println("GPA");
							BDBmanager.Student_GPA(student_id,"GPA");
							
							break;
			
			case	3	:	System.out.println("Subjects");
							BDBmanager.showAssignedSubjects(student_id);

							break;
			
			case	4	:	System.out.println("Your info--->");
							BDBmanager.Student_info(student_id);
							
							break;
							
			case 	5	:	System.out.println("Update the Sem");
							BDBmanager.requestSemesterUpdate(student_id);
						
							break;
							
			case 	6	:	System.out.println("Drop the subject");
							BDBmanager.requestDropSubject(student_id);
							break;
							
			case 	7	:	System.out.print("Showing you the Schedule ");
							BDBmanager.showStudentSchedule(student_id);
							break;
							
			case	8	:	System.out.print("Complain section ");
							BDBmanager.raiseComplaint(student_id);
							break;
							
			case 	9	:	System.out.print("View Your complain");
							BDBmanager.viewMyComplaints(student_id);
							break;
							
			case	10	:	System.out.println("loging out");
							System.out.println(".");
							Delay.delay(30);
							System.out.println(".");
							Delay.delay(30);
							System.out.println(".");
							Delay.delay(30);
							System.out.println("Sucessfully logged out");
							BDBmanager.CloseCon();
							sc.close();
							break;
							
			}
		}
	}
}
