package SVNIT;

import java.util.Scanner;

public class Prof_page 
{
	public static void ProfDesk(Scanner sc,int prof_id)
	{
		System.out.println("Successfully logged in -------------->");
		while(true)
		{
			System.out.println("1]View Subject \n2]Schedule \n3]View complain\n4]Log outEnter your choice");
			int n=sc.nextInt();
			
			switch(n)
			{
			case	1	:	BDBmanager.showProfessorSubjects(prof_id);
							break;
							
			case	2	:	BDBmanager.showProfessorSchedule(prof_id);
							break;
							
			case	3	:	BDBmanager.showComplaints(prof_id);
							break;
							
			case	4	:	System.out.print("Loging out");
							BDBmanager.CloseCon();
							System.exit(0);
							break;
							
			default		:	Prof_page.ProfDesk(sc, prof_id);
			}
		}
	}
}
