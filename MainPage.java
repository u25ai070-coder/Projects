package SVNIT;
import java.util.Scanner;
import Extras.Delay;

public class MainPage 
{
	public static void main(String args[])
	{
		
		Character arr[]= {'S','A','R','D','A','R',' ','V','A','L','L','A','B','H','B','H','A','I',' ','N','A','T','I','O','N','A','L',' ','I','N','S','T','I','T','U','T','E',' ','O','F',' ','T','E','C','H','N','O','L','O','G','Y'};
		System.out.print("\t\t\t\t\t");
		for(int i=0;i<arr.length;i++)
		{
			System.out.print("\u001B[32m"+arr[i]+"\u001B[0m");
			Delay.delay(30);
		}
		System.out.println("");
		MainPage.Page();
	}
	public static void Page()
	{
		int n;
		Scanner sc=new Scanner(System.in);
		System.out.println("Choose who you Are\n1)Student\n2)Professor\n3)Admin");
		System.out.print("Enter Option :");
		n=sc.nextInt();
		if(n<1 ||n>3)
		{
			while(n>=1 || n<=3)
			{
				System.out.print("Enter right option :");
				n=sc.nextInt();
			}
		}
		sc.nextLine();
		BDBmanager.getConnection();
		Manage.check(n);
		sc.close();
	}
}
