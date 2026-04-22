package SVNIT;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Scanner;
import Extras.Delay;
import java.sql.SQLException;

public class BDBmanager 
{
	static Connection con;
	static Scanner sc=new Scanner(System.in);
	//to open the connection to database
	public static void getConnection()
    {
        try
        {
        	String driver="com.mysql.cj.jdbc.Driver";
            Class.forName(driver);

            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/SVNIT",
                    "root",
                    "aryan123"
            );
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        catch(ClassNotFoundException e)
        {
            System.out.println(e);
        }
    }
	public static void Show_dep()
	{
		PreparedStatement show=null;
		ResultSet pr=null;
		try
		{
			String query="SELECT * FROM depart";
			show=con.prepareStatement(query);
			pr=show.executeQuery();
			while(pr.next())
	        {
	            System.out.println(
	                pr.getInt("dep_id") + " - " +
	                pr.getString("dep_name")
	            );
	        }

		}
		catch(SQLException e)
		{
			e.printStackTrace();
		}
		finally
	    {
	        try { if(pr != null) pr.close(); } catch(SQLException ex) { ex.printStackTrace(); }
	        try { if(show != null) show.close(); } catch(SQLException ex) { ex.printStackTrace(); }
	    }
	}
	//----- make a request to pass to admin 
	public static int Student_req(String name,String username,String password,int dep,int sem)
	{
	    int req_id = 0;
	    PreparedStatement pst=null;
	    ResultSet rs=null;
	    try
	    {
	        String query = "INSERT INTO request_student(name,username,password,dep_id,current_sem) VALUES(?,?,?,?,?)";
	        
	        
	        pst = con.prepareStatement(query, PreparedStatement.RETURN_GENERATED_KEYS);

	        pst.setString(1, name);
	        pst.setString(2, username);
	        pst.setString(3, password);
	        pst.setInt(4, dep);
	        pst.setInt(5, sem);

	        pst.executeUpdate();

	        // Get generated req_id
	        rs = pst.getGeneratedKeys();

	        if(rs.next())
	        {
	            req_id = rs.getInt(1);
	        }
	    }
	    catch(SQLException e)
	    {
	        e.printStackTrace();
	    }
	    finally
	    {
	    	try
	    	{
	    		if(rs!=null)rs.close();
	    		if(pst!=null)pst.close();	    		
	    	}
	    	catch(SQLException ex)
	    	{
	    		ex.printStackTrace();
	    	}
	    }

	    return req_id;
	}
	//this is for if a student sign in up but his data exists then it will redirect it to log in page
	public static void check(String username)
	{
		PreparedStatement pst=null;
		ResultSet rs =null;
		try {
		String query = "SELECT username FROM student WHERE username = ?";
		pst = con.prepareStatement(query);

		pst.setString(1, username);

		rs = pst.executeQuery();
		if(rs.next())
		{
		    System.out.print("Username exists");
		    Delay.delay(20);
		    System.out.print(".");
		    Delay.delay(20);
		    System.out.print(".");
		    Delay.delay(20);
		    System.out.print(".");
		    Delay.delay(20);
		    System.out.println("Redirecting to login page ");
		    Manage mj=new Manage();
		    try
		    {
		    	if(rs!=null)rs.close();
		    	if(pst!=null)pst.close();
		    }
		    catch(SQLException ex)
		    {
		    	ex.printStackTrace();
		    }
		    mj.S_Log_In();
		}
		else
		{
		    
		}
		}
		catch(SQLException ex)
		{
			ex.printStackTrace();
		}
		finally
	    {
	    	try
	    	{
	    		if(rs!=null)rs.close();
	    		if(pst!=null)pst.close();	    		
	    	}
	    	catch(SQLException ex)
	    	{
	    		ex.printStackTrace();
	    	}
	    }
		
	}
	//this is little bit controvartial for now 
	public static void req_gp(float arr[], int key, int sem)
	{
		PreparedStatement pst =null;
	    try
	    {
	        String query = "INSERT INTO request_gpa(req_id, sem_id, gpa) VALUES(?,?,?)";
	        pst = con.prepareStatement(query);

	        for(int i = 0; i < sem-1; i++)
	        {
	            pst.setInt(1, key);        // req_id
	            pst.setInt(2, i+1);        // semester
	            pst.setFloat(3, arr[i]);   // GPA

	            pst.executeUpdate();
	        }

	        //System.out.println("GPA inserted into request_gpa.");
	    }
	    catch(SQLException ex)
	    {
	        ex.printStackTrace();
	    }
	    finally
	    {
	    	try
	    	{
	    		if(pst!=null)pst.close();
	    	}
	    	catch(SQLException ex)
	    	{
	    		ex.printStackTrace();
	    	}
	    }
	}
	//if admin rejecct the request then the  data in request table will be removed
	public static void rejectStudent(int req_id)
	{
	    PreparedStatement pst = null;

	    try
	    {
	        String deleteGPA = "DELETE FROM request_gpa WHERE req_id=?";
	        pst = con.prepareStatement(deleteGPA);
	        pst.setInt(1, req_id);
	        pst.executeUpdate();

	        pst.close();

	        String deleteStudent = "DELETE FROM request_student WHERE req_id=?";
	        pst = con.prepareStatement(deleteStudent);
	        pst.setInt(1, req_id);
	        pst.executeUpdate();

	        System.out.println("Request Rejected and Deleted.");
	    }
	    catch(SQLException e)
	    {
	        e.printStackTrace();
	    }
	}
	//check student username and pass if correct then return the s_id to manage class 
	public static int Student_login(String username, String password)
	{
	    int student_id = -1;
	    PreparedStatement pst = null;
	    ResultSet rs =null;
	    try
	    {
	        String query = "SELECT student_id FROM student WHERE username=? AND password=?";
	        pst = con.prepareStatement(query);

	        pst.setString(1, username);
	        pst.setString(2, password);

	        rs =pst.executeQuery();

	        if(rs.next())
	        {
	            student_id = rs.getInt("student_id");
	        }
	    }
	    catch(SQLException e)
	    {
	        e.printStackTrace();
	    }

	    return student_id;
	}
	//for the existing student to update his sem 
	public static void requestSemesterUpdate(int student_id)
	{
	    
	    try
	    {
//	        System.out.print("Enter new semester: ");
//	        int newSem = sc.nextInt();
	    	 System.out.print("Enter new semester: ");
	         int newSem = sc.nextInt();
	         sc.nextLine();

	         // ─── ADD THIS: Show preview of new semester subjects ───────────────
	         System.out.println("\nHere are the subjects you'll study in Semester " + newSem + ":");
	         
	         // Get student's department
	         String getDep = "SELECT dep_id FROM student WHERE student_id = ?";
	         PreparedStatement pst = con.prepareStatement(getDep);
	         pst.setInt(1, student_id);
	         ResultSet rs = pst.executeQuery();
	         
	         int dep_id = 0;
	         if(rs.next()) {
	             dep_id = rs.getInt("dep_id");
	         }
	         rs.close();
	         pst.close();
	         
	         // Show subjects preview
	         BDBmanager.showSubjectsPreview(dep_id, newSem);

	        // Insert semester update request
	        String insertReq = "INSERT INTO update_sem_request(student_id,new_sem) VALUES(?,?)";
	        pst = con.prepareStatement(insertReq, PreparedStatement.RETURN_GENERATED_KEYS);

	        pst.setInt(1, student_id);
	        pst.setInt(2, newSem);
	        pst.executeUpdate();

	        rs = pst.getGeneratedKeys();
	        int req_sem_id = 0;

	        if(rs.next())
	            req_sem_id = rs.getInt(1);

	        // Take GPA for all previous semesters
	        for(int i = 1; i < newSem; i++)
	        {
	            System.out.print("Enter GPA for Semester " + i + ": ");
	            float gpa = sc.nextFloat();

	            String insertGpa = "INSERT INTO request_gpa(req_id, sem_id, gpa) VALUES(?,?,?)";
	            pst = con.prepareStatement(insertGpa);

	            pst.setInt(1, req_sem_id);
	            pst.setInt(2, i);
	            pst.setFloat(3, gpa);

	            pst.executeUpdate();
	        }

	        System.out.println("Semester update request sent to admin.");
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	}
	// for the admin to view the update request of exissting student 
	public static void handleSemesterRequests()
	{
	    PreparedStatement pst = null;
	    ResultSet rs = null;
	    

	    try
	    {
	        String query = "SELECT req_sem_id, student_id, new_sem FROM update_sem_request";
	        pst = con.prepareStatement(query);
	        rs = pst.executeQuery();

	        while(rs.next())
	        {
	            int reqId = rs.getInt("req_sem_id");
	            int studentId = rs.getInt("student_id");
	            int newSem = rs.getInt("new_sem");

	            System.out.println("--------------------------------");
	            System.out.println("Request ID: " + reqId);
	            System.out.println("Student ID: " + studentId);
	            System.out.println("Requested Semester: " + newSem);

	            System.out.print("1 Approve | 2 Reject : ");
	            int choice = sc.nextInt();

	            if(choice == 1)
	            {
	                approveSemesterUpdate(reqId);
	            }
	            else
	            {
	                rejectSemesterUpdate(reqId);
	            }
	        }
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	}
	//when admins rejects the approval then data of the update will be removed and this method is called from above
	public static void rejectSemesterUpdate(int req_sem_id)
	{
	    try
	    {
	        String deleteGpa = "DELETE FROM request_gpa WHERE req_id=?";
	        PreparedStatement pst = con.prepareStatement(deleteGpa);
	        pst.setInt(1, req_sem_id);
	        pst.executeUpdate();

	        String deleteReq = "DELETE FROM update_sem_request WHERE req_sem_id=?";
	        pst = con.prepareStatement(deleteReq);
	        pst.setInt(1, req_sem_id);
	        pst.executeUpdate();

	        System.out.println("Request Rejected.");
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	}
	//-----------------------existing----Student-----admin reqest to approve upadate 
	public static void approveSemesterUpdate(int req_sem_id)
	{
	    try
	    {
	        // First, get student_id before deleting the request
	        String getStudentId = "SELECT student_id FROM update_sem_request WHERE req_sem_id=?";
	        PreparedStatement pst = con.prepareStatement(getStudentId);
	        pst.setInt(1, req_sem_id);
	        ResultSet rs = pst.executeQuery();
	        
	        int student_id = 0;
	        if(rs.next()) {
	            student_id = rs.getInt("student_id");
	        }
	        rs.close();
	        pst.close();

	        // Update semester
	        String updateStudent =
	        "UPDATE student SET current_sem = " +
	        "(SELECT new_sem FROM update_sem_request WHERE req_sem_id=?) " +
	        "WHERE student_id = " +
	        "(SELECT student_id FROM update_sem_request WHERE req_sem_id=?)";

	        pst = con.prepareStatement(updateStudent);
	        pst.setInt(1, req_sem_id);
	        pst.setInt(2, req_sem_id);
	        pst.executeUpdate();
	        pst.close();

	        // ─── ADD THIS: Clear old subjects ─────────────────────────────────
	        BDBmanager.clearSubjects(student_id);
	        
	        // ─── ADD THIS: Assign new subjects ───────────────────────────────
	        BDBmanager.assignSubjects(student_id);
	        // ──────────────────────────────────────────────────────────────────

	        String moveGPA =
	        "INSERT IGNORE INTO student_gpa(student_id, sem_id, gpa) " +
	        "SELECT u.student_id, r.sem_id, r.gpa " +
	        "FROM request_gpa r JOIN update_sem_request u " +
	        "ON r.req_id = u.req_sem_id WHERE u.req_sem_id=?";

	        pst = con.prepareStatement(moveGPA);
	        pst.setInt(1, req_sem_id);
	        pst.executeUpdate();
	        pst.close();

	        String delete1 = "DELETE FROM request_gpa WHERE req_id=?";
	        pst = con.prepareStatement(delete1);
	        pst.setInt(1, req_sem_id);
	        pst.executeUpdate();
	        pst.close();

	        String delete2 = "DELETE FROM update_sem_request WHERE req_sem_id=?";
	        pst = con.prepareStatement(delete2);
	        pst.setInt(1, req_sem_id);
	        pst.executeUpdate();
	        pst.close();

	        System.out.println("Semester updated successfully.");
	        System.out.println("Courses automatically updated for new semester.");
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	}
	//-----to close the con that is static -----
	public static void CloseCon()
	{
		System.out.println("Successfully Logged out ");
		try
		{
			if(con!=null)con.close();
		} 
		catch (SQLException e)
		{
			e.printStackTrace();
		}
		finally
		{
			sc.close();
			System.exit(0);
		}
	}
	//------------student-----------------------------
	public static void Student_info(int student_id)
	{
	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try
	    {
	        String query = "SELECT name, username, dep_id, current_sem FROM student WHERE student_id=?";
	        pst = con.prepareStatement(query);
	        pst.setInt(1, student_id);

	        rs = pst.executeQuery();

	        if(rs.next())
	        {
	            System.out.println("Name: " + rs.getString("name"));
	            System.out.println("Username: " + rs.getString("username"));
	            System.out.println("Department ID: " + rs.getInt("dep_id"));
	            System.out.println("Current Semester: " + rs.getInt("current_sem"));
	        }
	    }
	    catch(SQLException e)
	    {
	        e.printStackTrace();
	    }
	    finally
	    {
	        try
	        {
	            if(rs != null) rs.close();
	            if(pst != null) pst.close();
	        }
	        catch(SQLException e)
	        {
	            e.printStackTrace();
	        }
	        System.exit(0);
	    }
	    
	}
	//---studetn----Subject view 
	// ─────────────────────────────────────────────────────────────────────────
	// 1. SHOW SUBJECTS PREVIEW (for new students & sem updates)
	// Fetch from: dep_sem_sub + sub table
	// ─────────────────────────────────────────────────────────────────────────

	public static void showSubjectsPreview(int dep_id, int sem_id) {
	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try {
	        String query = "SELECT sub.sub_id, sub.sub_code, sub.sub_name, sub.credits " +
	                       "FROM dep_sem_sub dss " +
	                       "JOIN sub ON dss.sub_id = sub.sub_id " +
	                       "WHERE dss.dep_id = ? AND dss.sem_id = ?";

	        pst = con.prepareStatement(query);
	        pst.setInt(1, dep_id);
	        pst.setInt(2, sem_id);
	        rs = pst.executeQuery();

	        System.out.println("\n========== Subjects for Semester " + sem_id + " ==========");
	        System.out.printf("%-6s %-12s %-30s %-8s\n", "ID", "Code", "Name", "Credits");
	        System.out.println("---------------------------------------------");

	        int count = 0;
	        while (rs.next()) {
	            System.out.printf("%-6d %-12s %-30s %-8d\n",
	                rs.getInt("sub_id"),
	                rs.getString("sub_code"),
	                rs.getString("sub_name"),
	                rs.getInt("credits"));
	            count++;
	        }

	        if (count == 0) {
	            System.out.println("No subjects available for this semester.");
	        }
	        System.out.println("==================================================\n");

	    } catch (SQLException e) {
	        e.printStackTrace();
	    } finally {
	        try {
	            if (rs != null) rs.close();
	            if (pst != null) pst.close();
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	    }
	}


	// ─────────────────────────────────────────────────────────────────────────
	// 2. SHOW ASSIGNED SUBJECTS (for logged-in student)
	// Fetch from: student_subjects + sub table
	// ─────────────────────────────────────────────────────────────────────────

	public static void showAssignedSubjects(int student_id) {
	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try {
	        String query = "SELECT sub.sub_id, sub.sub_code, sub.sub_name, sub.creditS " +
	                       "FROM student_subjects ss " +
	                       "JOIN sub ON ss.sub_id = sub.sub_id " +
	                       "WHERE ss.student_id = ?";

	        pst = con.prepareStatement(query);
	        pst.setInt(1, student_id);
	        rs = pst.executeQuery();

	        System.out.println("\n========== Your Enrolled Subjects ==========");
	        System.out.printf("%-6s %-12s %-30s %-8s\n", "ID", "Code", "Name", "Credits");
	        System.out.println("---------------------------------------------");

	        int count = 0;
	        while (rs.next()) {
	            System.out.printf("%-6d %-12s %-30s %-8d\n",
	                rs.getInt("sub_id"),
	                rs.getString("sub_code"),
	                rs.getString("sub_name"),
	                rs.getInt("credits"));
	            count++;
	        }

	        if (count == 0) {
	            System.out.println("No subjects enrolled yet.");
	        }
	        System.out.println("===========================================\n");

	    } catch (SQLException e) {
	        e.printStackTrace();
	    } finally {
	        try {
	            if (rs != null) rs.close();
	            if (pst != null) pst.close();
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	    }
	}


	// ─────────────────────────────────────────────────────────────────────────
	// 3. ASSIGN SUBJECTS (auto-enroll from dep_sem_sub)
	// Get dep_id + current_sem from student table
	// Insert all subjects using single SQL query: INSERT INTO SELECT
	// ─────────────────────────────────────────────────────────────────────────

	public static void assignSubjects(int student_id) {
	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try {
	        // Step 1: Get student's dep_id and current_sem
	        String getStudentQuery = "SELECT dep_id, current_sem FROM student WHERE student_id = ?";
	        pst = con.prepareStatement(getStudentQuery);
	        pst.setInt(1, student_id);
	        rs = pst.executeQuery();

	        int dep_id = 0;
	        int current_sem = 0;

	        if (rs.next()) {
	            dep_id = rs.getInt("dep_id");
	            current_sem = rs.getInt("current_sem");
	        } else {
	            System.out.println("Student not found.");
	            return;
	        }

	        rs.close();
	        pst.close();

	        // Step 2: Insert all subjects from dep_sem_sub using single query
	        String assignQuery = "INSERT INTO student_subjects(student_id, sub_id) " +
	                            "SELECT ?, sub_id FROM dep_sem_sub " +
	                            "WHERE dep_id = ? AND sem_id = ?";

	        pst = con.prepareStatement(assignQuery);
	        pst.setInt(1, student_id);
	        pst.setInt(2, dep_id);
	        pst.setInt(3, current_sem);

	        int rowsInserted = pst.executeUpdate();
	        System.out.println("Successfully assigned " + rowsInserted + " subjects to student.");

	        pst.close();

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}


	// ─────────────────────────────────────────────────────────────────────────
	// 4. CLEAR SUBJECTS (delete old enrollment)
	// Delete all subjects for a student
	// ─────────────────────────────────────────────────────────────────────────

	public static void clearSubjects(int student_id) {
	    PreparedStatement pst = null;

	    try {
	        String query = "DELETE FROM student_subjects WHERE student_id = ?";
	        pst = con.prepareStatement(query);
	        pst.setInt(1, student_id);

	        int rowsDeleted = pst.executeUpdate();
	        System.out.println("Cleared " + rowsDeleted + " old subjects.");

	        pst.close();

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}
//	public static void Student_Subjects(int student_id)
//	{
//	    PreparedStatement pst = null;
//	    ResultSet rs = null;
//
//	    try
//	    {
//	        // Step 1: Get department and semester
//	        String infoQuery = "SELECT dep_id, current_sem FROM student WHERE student_id=?";
//	        pst = con.prepareStatement(infoQuery);
//	        pst.setInt(1, student_id);
//
//	        rs = pst.executeQuery();
//
//	        int dep = 0;
//	        int sem = 0;
//
//	        if(rs.next())
//	        {
//	            dep = rs.getInt("dep_id");
//	            sem = rs.getInt("current_sem");
//	        }
//
//	        rs.close();
//	        pst.close();
//
//	        // Step 2: Get subjects
//	        String subQuery = "SELECT sub.sub_name " +
//	                          "FROM dep_sem_sub dss " +
//	                          "JOIN sub ON sub.sub_id = dss.sub_id " +
//	                          "WHERE dss.dep_id=? AND dss.sem_id=?";
//
//	        pst = con.prepareStatement(subQuery);
//	        pst.setInt(1, dep);
//	        pst.setInt(2, sem);
//
//	        rs = pst.executeQuery();
//
//	        System.out.println("Your Subjects:");
//
//	        while(rs.next())
//	        {
//	            System.out.println(rs.getString("sub_name"));
//	        }
//	    }
//	    catch(SQLException e)
//	    {
//	        e.printStackTrace();
//	    }
//	    finally
//	    {
//	        try
//	        {
//	            if(rs != null) rs.close();
//	            if(pst != null) pst.close();
//	        }
//	        catch(SQLException e)
//	        {
//	            e.printStackTrace();
//	        }
//	    }
//	}
	//------------student ----gpa view and also cgpa logic combined----
	public static float[] Student_GPA(int student_id,String s1)
	{
	    PreparedStatement pst = null;
	    ResultSet rs = null;
	    float[] gpa=new float[8];
	    int i=0;
	    try
	    {
	        String query = "SELECT sem_id, gpa FROM student_gpa WHERE student_id=? ORDER BY sem_id"; //the sem and gpa will be selected with the belonging student id and it will be in accesnding order by sem_id
	        pst = con.prepareStatement(query);
	        pst.setInt(1, student_id);

	        rs = pst.executeQuery();

	        if(s1.equalsIgnoreCase("GPA"))System.out.println("Semester GPA:");
	        if(rs.next())System.out.println("Sem 1 student");
	        while(rs.next())
	        {
	            if(s1.equalsIgnoreCase("GPA"))System.out.println("Sem " + rs.getInt("sem_id") +
	                               " GPA: " + rs.getFloat("gpa"));
	            gpa[i]=rs.getFloat("gpa");i++;
	        }
	        
	    }
	    catch(SQLException e)
	    {
	        e.printStackTrace();
	    }
	    finally
	    {
	        try
	        {
	            if(rs != null) rs.close();
	            if(pst != null) pst.close();
	        }
	        catch(SQLException e)
	        {
	            e.printStackTrace();
	        }
	    }
	    return gpa;
	}
	//---student --------new student data tranfer from req to main table
	
	public static void approveStudent(int req_id)
	{
	    PreparedStatement pst = null;
	    ResultSet rs = null;
	    int student_id = 0;

	    try
	    {
	        // 1. Insert into student table and get student_id
	        String insertStudent = "INSERT INTO student(name,username,password,dep_id,current_sem) " +
	                               "SELECT name,username,password,dep_id,current_sem FROM request_student WHERE req_id=?";
	        pst = con.prepareStatement(insertStudent, PreparedStatement.RETURN_GENERATED_KEYS);
	        pst.setInt(1, req_id);
	        pst.executeUpdate();

	        rs = pst.getGeneratedKeys();
	        if(rs.next())
	        {
	            student_id = rs.getInt(1);
	        }

	        rs.close();
	        pst.close();

	        // 2. Get student's dep_id and current_sem for subject enrollment
	        String getStudentInfo = "SELECT dep_id, current_sem FROM student WHERE student_id = ?";
	        pst = con.prepareStatement(getStudentInfo);
	        pst.setInt(1, student_id);
	        rs = pst.executeQuery();

	        int dep_id = 0;
	        int current_sem = 0;
	        if(rs.next())
	        {
	            dep_id = rs.getInt("dep_id");
	            current_sem = rs.getInt("current_sem");
	        }

	        rs.close();
	        pst.close();

	        // 3. Fetch all subjects for this student's department and semester
	        String getSubjects = "SELECT sub_id FROM dep_sem_sub WHERE dep_id = ? AND sem_id = ?";
	        pst = con.prepareStatement(getSubjects);
	        pst.setInt(1, dep_id);
	        pst.setInt(2, current_sem);
	        rs = pst.executeQuery();

	        // 4. Insert each subject into student_subjects
	        String insertSubject = "INSERT INTO student_subjects(student_id, sub_id) VALUES (?, ?)";
	        PreparedStatement pstInsertSub = con.prepareStatement(insertSubject);

	        while(rs.next())
	        {
	            int sub_id = rs.getInt("sub_id");
	            pstInsertSub.setInt(1, student_id);
	            pstInsertSub.setInt(2, sub_id);
	            pstInsertSub.executeUpdate();
	        }

	        rs.close();
	        pst.close();
	        pstInsertSub.close();

//	        // 5. Insert GPA into student_gpa
//	        String insertGPA = "INSERT INTO student_gpa(student_id, sem_id, gpa) " +
//	                           "SELECT ?, sem_id, gpa FROM request_gpa WHERE req_id=?";
//	        pst = con.prepareStatement(insertGPA);
//	        pst.setInt(1, student_id);
//	        pst.setInt(2, req_id);
//	        pst.executeUpdate();
//
//	        pst.close();
//
//	        // 6. Delete request GPA
//	        String deleteReqGPA = "DELETE FROM request_gpa WHERE req_id=?";
//	        pst = con.prepareStatement(deleteReqGPA);
//	        pst.setInt(1, req_id);
//	        pst.executeUpdate();
//
//	        pst.close();

	        // 7. Delete request student
	        String deleteReqStudent = "DELETE FROM request_student WHERE req_id=?";
	        pst = con.prepareStatement(deleteReqStudent);
	        pst.setInt(1, req_id);
	        pst.executeUpdate();

	        pst.close();

	        System.out.println("Student Approved Successfully!");
	        System.out.println("All courses for semester " + current_sem + " automatically enrolled.");
	    }
	    catch(SQLException e)
	    {
	        e.printStackTrace();
	    }
	}
//	
//	public static void approveStudent(int req_id)
//	{
//	    PreparedStatement pst = null;
//	    ResultSet rs = null;
//	    int student_id = 0;
//
//	    try
//	    {
//	        // Insert into student
//	        String insertStudent = "INSERT INTO student(name,username,password,dep_id,current_sem) " +
//	                               "SELECT name,username,password,dep_id,current_sem FROM request_student WHERE req_id=?";
//	        pst = con.prepareStatement(insertStudent, PreparedStatement.RETURN_GENERATED_KEYS);
//	        pst.setInt(1, req_id);
//	        pst.executeUpdate();
//
//	        rs = pst.getGeneratedKeys();
//	        if(rs.next())
//	        {
//	            student_id = rs.getInt(1);
//	        }
//	        
//
//	        rs.close();
//	        pst.close();
//
//	        // Insert GPA into student_gpa
//	        String insertGPA = "INSERT INTO student_gpa(student_id, sem_id, gpa) " +
//	                           "SELECT ?, sem_id, gpa FROM request_gpa WHERE req_id=?";
//	        pst = con.prepareStatement(insertGPA);
//	        pst.setInt(1, student_id);
//	        pst.setInt(2, req_id);
//	        pst.executeUpdate();
//
//	        pst.close();
//
//	        // Delete request GPA
//	        String deleteReqGPA = "DELETE FROM request_gpa WHERE req_id=?";
//	        pst = con.prepareStatement(deleteReqGPA);
//	        pst.setInt(1, req_id);
//	        pst.executeUpdate();
//
//	        pst.close();
//
//	        // Delete request student
//	        String deleteReqStudent = "DELETE FROM request_student WHERE req_id=?";
//	        pst = con.prepareStatement(deleteReqStudent);
//	        pst.setInt(1, req_id);
//	        pst.executeUpdate();
//	        
//	        pst.close();
//	        
//	        String InsertSub="INSERT INTO student_subjects(student_id,sub_id)";
//	        pst=con.prepareStatement(InsertSub);
//	        pst.
//	        System.out.println("Student Approved Successfully!");
//	    }
//	    catch(SQLException e)
//	    {
//	        e.printStackTrace();
//	    }
//	}
	//--------admin -----this wiill show the student (that  are new ) request to admin ;
	public static void showRequests()
	{
	    PreparedStatement pst = null;
	    ResultSet rs = null;
	    Scanner sc = new Scanner(System.in);

	    try
	    {
	        String query = "SELECT req_id, name, username, dep_id, current_sem FROM request_student";
	        pst = con.prepareStatement(query);
	        rs = pst.executeQuery();

	        System.out.println("===== Pending Student Requests =====");

	        while(rs.next())
	        {
	            int req_id = rs.getInt("req_id");

	            System.out.println(
	                "\nReq ID: " + req_id +
	                " | Name: " + rs.getString("name") +
	                " | Username: " + rs.getString("username") +
	                " | Dept: " + rs.getInt("dep_id") +
	                " | Sem: " + rs.getInt("current_sem")
	            );

	            System.out.print("1) Approve  2) Reject : ");
	            int n = sc.nextInt();
	            

	            if(n == 1)
	            {
	                approveStudent(req_id);
	            }
	            else
	            {
	                rejectStudent(req_id);
	            }
	        }
	    }
	    catch(SQLException e)
	    {
	        e.printStackTrace();
	    }
	    finally
	    {
	        try
	        {
	            if(rs != null) rs.close();
	            if(pst != null) pst.close();
	        }
	        catch(SQLException e)
	        {
	            e.printStackTrace();
	            sc.close();
	        }
	    }
	}
	public static void requestDropSubject(int student_id)
	{
	  

	    // Step 1: show subjects
	    showAssignedSubjects(student_id);

	    System.out.print("Enter subject ID to drop: ");
	    int sub_id = sc.nextInt();
	    sc.nextLine();

	    System.out.print("Enter reason: ");
	    String reason = sc.nextLine();

	    try
	    {
	        String query = "INSERT INTO drop_request(student_id, sub_id, reason) VALUES(?,?,?)";
	        PreparedStatement pst = con.prepareStatement(query);

	        pst.setInt(1, student_id);
	        pst.setInt(2, sub_id);
	        pst.setString(3, reason);

	        pst.executeUpdate();

	        System.out.println("Drop request sent to admin.");
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	}
	public static void handleDropRequests()
	{
	    PreparedStatement pst = null;
	    ResultSet rs = null;
	   

	    try
	    {
	        String query = "SELECT * FROM drop_request WHERE status='pending'";
	        pst = con.prepareStatement(query);
	        rs = pst.executeQuery();

	        while(rs.next())
	        {
	            int drop_id = rs.getInt("drop_id");
	            int student_id = rs.getInt("student_id");
	            int sub_id = rs.getInt("sub_id");

	            System.out.println("--------------------------------");
	            System.out.println("Drop ID: " + drop_id);
	            System.out.println("Student ID: " + student_id);
	            System.out.println("Subject ID: " + sub_id);
	            System.out.println("Reason: " + rs.getString("reason"));

	            System.out.print("1 Approve | 2 Reject: ");
	            int ch = sc.nextInt();

	            if(ch == 1)
	                approveDrop(drop_id);
	            else
	                rejectDrop(drop_id);
	        }
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	}
	public static void approveDrop(int drop_id)
	{
	    try
	    {
	        // Step 1: delete from student_subjects
	        String deleteQuery =
	        "DELETE FROM student_subjects " +
	        "WHERE student_id = (SELECT student_id FROM drop_request WHERE drop_id=?) " +
	        "AND sub_id = (SELECT sub_id FROM drop_request WHERE drop_id=?)";

	        PreparedStatement pst = con.prepareStatement(deleteQuery);
	        pst.setInt(1, drop_id);
	        pst.setInt(2, drop_id);
	        pst.executeUpdate();

	        // Step 2: update status
	        String update = "UPDATE drop_request SET status='approved' WHERE drop_id=?";
	        pst = con.prepareStatement(update);
	        pst.setInt(1, drop_id);
	        pst.executeUpdate();

	        System.out.println("Drop approved.");
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	}
	public static void rejectDrop(int drop_id)
	{
	    try
	    {
	        String query = "UPDATE drop_request SET status='rejected' WHERE drop_id=?";
	        PreparedStatement pst = con.prepareStatement(query);
	        pst.setInt(1, drop_id);
	        pst.executeUpdate();

	        System.out.println("Drop rejected.");
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	}
	public static void showStudentSchedule(int student_id)
	{
	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try
	    {
	        String query =
	        "SELECT ps.day_of_week, ps.start_time, ps.end_time, sub.sub_name, p.prof_name " +
	        "FROM student s " +
	        "JOIN student_subjects ss ON ss.student_id = s.student_id " +
	        "JOIN prof_schedule ps ON ps.sub_id = ss.sub_id " +
	        "    AND ps.dep_id = s.dep_id " +
	        "    AND ps.sem_id = s.current_sem " +
	        "JOIN sub ON sub.sub_id = ss.sub_id " +
	        "JOIN professor p ON p.prof_id = ps.prof_id " +
	        "WHERE s.student_id=? " +
	        "ORDER BY ps.day_of_week, ps.start_time";

	        pst = con.prepareStatement(query);
	        pst.setInt(1, student_id);

	        rs = pst.executeQuery();

	        System.out.println("\n===== YOUR SCHEDULE =====");

	        while(rs.next())
	        {
	            System.out.println(
	                rs.getString("day_of_week") + " | " +
	                rs.getTime("start_time") + "-" +
	                rs.getTime("end_time") + " | " +
	                rs.getString("sub_name") + " | " +
	                rs.getString("prof_name")
	            );
	        }
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	    finally
	    {
	        try { if(rs != null) rs.close(); } catch(Exception e){}
	        try { if(pst != null) pst.close(); } catch(Exception e){}
	    }
	}
	public static void raiseComplaint(int student_id)
	{
	    

	    try
	    {
	        // Show subjects
	        showAssignedSubjects(student_id);

	        System.out.print("Enter subject ID: ");
	        int sub_id = sc.nextInt();
	        sc.nextLine();

	        System.out.print("Enter your complaint: ");
	        String desc = sc.nextLine();

	        // 🔥 Get correct professor
	        String q =
	        "SELECT ps.prof_id FROM prof_schedule ps " +
	        "JOIN student s ON s.student_id=? " +
	        "WHERE ps.sub_id=? " +
	        "AND ps.dep_id = s.dep_id " +
	        "AND ps.sem_id = s.current_sem " +
	        "LIMIT 1";

	        PreparedStatement pst = con.prepareStatement(q);
	        pst.setInt(1, student_id);
	        pst.setInt(2, sub_id);

	        ResultSet rs = pst.executeQuery();

	        int prof_id = 0;

	        if(rs.next())
	        {
	            prof_id = rs.getInt("prof_id");
	        }
	        else
	        {
	            System.out.println("No professor assigned!");
	            return;
	        }

	        // Insert complaint
	        String insert =
	        "INSERT INTO complaints(student_id, prof_id, sub_id, description, status) VALUES(?,?,?,?,?)";

	        pst = con.prepareStatement(insert);
	        pst.setInt(1, student_id);
	        pst.setInt(2, prof_id);
	        pst.setInt(3, sub_id);
	        pst.setString(4, desc);
	        pst.setString(5, "pending");

	        pst.executeUpdate();

	        System.out.println("Complaint submitted successfully.");
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	}
	public static void viewMyComplaints(int student_id)
	{
	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try
	    {
	        String query =
	        "SELECT c.complaint_id, sub.sub_name, c.description, c.status " +
	        "FROM complaints c " +
	        "JOIN sub ON sub.sub_id = c.sub_id " +
	        "WHERE c.student_id=?";

	        pst = con.prepareStatement(query);
	        pst.setInt(1, student_id);

	        rs = pst.executeQuery();

	        System.out.println("\n===== YOUR COMPLAINT STATUS =====");

	        while(rs.next())
	        {
	            String status = rs.getString("status");

	            // 🔥 Make it more readable
	            String message = "";
	            if(status.equalsIgnoreCase("pending"))
	                message = "⏳ Waiting for professor";
	            else if(status.equalsIgnoreCase("viewed"))
	                message = "👀 Seen by professor";
	            else if(status.equalsIgnoreCase("resolved"))
	                message = "✅ Resolved";

	            System.out.println(
	                "\nID: " + rs.getInt("complaint_id") +
	                " | Subject: " + rs.getString("sub_name") +
	                "\nIssue: " + rs.getString("description") +
	                "\nStatus: " + message +
	                "\n--------------------------------"
	            );
	        }
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	    finally
	    {
	        try { if(rs != null) rs.close(); } catch(Exception e){}
	        try { if(pst != null) pst.close(); } catch(Exception e){}
	    }
	}
	//_------------------------------prof log in----------------
	public static int Professor_login(int prof_id, String password)
	{
	    int id = -1;

	    try
	    {
	        String query = "SELECT prof_id FROM professor WHERE prof_id=? AND password=?";
	        PreparedStatement pst = con.prepareStatement(query);

	        pst.setInt(1, prof_id);
	        pst.setString(2, password);

	        ResultSet rs = pst.executeQuery();

	        if(rs.next())
	        {
	            id = rs.getInt("prof_id");
	        }
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }

	    return id;
	}
	public static void showProfessorSubjects(int prof_id)
	{
	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try
	    {
	        String query =
	        "SELECT DISTINCT sub.sub_name " +
	        "FROM course_assignment ca " +
	        "JOIN sub ON sub.sub_id = ca.sub_id " +
	        "WHERE ca.prof_id=?";

	        pst = con.prepareStatement(query);
	        pst.setInt(1, prof_id);

	        rs = pst.executeQuery();

	        System.out.println("===== Subjects You Teach =====");

	        while(rs.next())
	        {
	            System.out.println(rs.getString("sub_name"));
	        }
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	    finally
	    {
	        try { if(rs != null) rs.close(); } catch(Exception e){}
	        try { if(pst != null) pst.close(); } catch(Exception e){}
	    }
	}
	public static void showProfessorSchedule(int prof_id)
	{
	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try
	    {
	        String query =
	        "SELECT ps.day_of_week, ps.start_time, ps.end_time, sub.sub_name, ps.dep_id, ps.sem_id " +
	        "FROM prof_schedule ps " +
	        "JOIN sub ON sub.sub_id = ps.sub_id " +
	        "WHERE ps.prof_id=? " +
	        "ORDER BY ps.day_of_week, ps.start_time";

	        pst = con.prepareStatement(query);
	        pst.setInt(1, prof_id);

	        rs = pst.executeQuery();

	        System.out.println("\n===== YOUR TEACHING SCHEDULE =====");

	        while(rs.next())
	        {
	            System.out.println(
	                rs.getString("day_of_week") + " | " +
	                rs.getTime("start_time") + "-" +
	                rs.getTime("end_time") + " | " +
	                rs.getString("sub_name") +
	                " | Dept: " + rs.getInt("dep_id") +
	                " | Sem: " + rs.getInt("sem_id")
	            );
	        }
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	    finally
	    {
	        try { if(rs != null) rs.close(); } catch(Exception e){}
	        try { if(pst != null) pst.close(); } catch(Exception e){}
	    }
	}
	public static void showComplaints(int prof_id)
	{
	  

	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try
	    {
	        String query =
	        "SELECT c.complaint_id, s.name, sub.sub_name, c.description, c.status " +
	        "FROM complaints c " +
	        "JOIN student s ON s.student_id = c.student_id " +
	        "JOIN sub ON sub.sub_id = c.sub_id " +
	        "JOIN course_assignment ca ON ca.sub_id = c.sub_id " +
	        "WHERE ca.prof_id=?";

	        pst = con.prepareStatement(query);
	        pst.setInt(1, prof_id);

	        rs = pst.executeQuery();

	        System.out.println("\n===== YOUR COMPLAINTS =====");

	        while(rs.next())
	        {
	            int id = rs.getInt("complaint_id");

	            System.out.println(
	                "\nID: " + id +
	                " | Student: " + rs.getString("name") +
	                " | Subject: " + rs.getString("sub_name") +
	                "\nIssue: " + rs.getString("description") +
	                "\nStatus: " + rs.getString("status")
	            );

	            System.out.print("1) Mark Viewed  2) Resolve  3) Skip : ");
	            int ch = sc.nextInt();

	            if(ch == 1)
	                updateComplaintStatus(id, "viewed");
	            else if(ch == 2)
	                updateComplaintStatus(id, "resolved");
	        }
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	    finally
	    {
	        try { if(rs != null) rs.close(); } catch(Exception e){}
	        try { if(pst != null) pst.close(); } catch(Exception e){}
	    }
	}
	public static void updateComplaintStatus(int complaint_id, String status)
	{
	    PreparedStatement pst = null;

	    try
	    {
	        String query = "UPDATE complaints SET status=? WHERE complaint_id=?";
	        pst = con.prepareStatement(query);

	        pst.setString(1, status);   // viewed / resolved
	        pst.setInt(2, complaint_id);

	        int rows = pst.executeUpdate();

	        if(rows > 0)
	        {
	            System.out.println("Status updated successfully.");
	        }
	        else
	        {
	            System.out.println("Invalid complaint ID.");
	        }
	    }
	    catch(Exception e)
	    {
	        e.printStackTrace();
	    }
	    finally
	    {
	        try { if(pst != null) pst.close(); } catch(Exception e){}
	    }
	}
	
}
