using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;


/// <summary>
/// Summary description for Registration
/// </summary>
public class Registration
{
    public string UserName { get; set; }
    public string Password { get; set; }
    public string ApplicationNo { get; set; }
    public string NameOfApplicant { get; set; }
    public string CandidateMobileNo { get; set; }
    public string CandidateWhatsAppNo { get; set; }
    public string EmailID { get; set; }
    public DateTime DateOfBirth { get; set; }
    public string Coursemode { get; set; }
    public string Gender { get; set; }
    public string ApplicationFor { get; set; }
    public string TextApplicationFor { get; set; }
    public string CourseType { get; set; }
    public string Subject { get; set; }
    public string Source { get; set; }
    
    public string Choice { get; set; }
    public string ChoiceTwo { get; set; }
    public string ChoiceThree { get; set; }
    public string AddressForCommunication { get; set; }
    public string Village { get; set; }
    public string District { get; set; }
    public string City { get; set; }
    public string Village1 { get; set; }
    public string District1 { get; set; }
    public string City1 { get; set; }
    public string DifferentAblePerson { get; set; }
    public string PercentageOfDisability { get; set; }
    public string State { get; set; }
    public string Country { get; set; }
    public string Pincode { get; set; }
    public string State1 { get; set; }
    public string Pincode1 { get; set; }
    public string ParentMobileNo { get; set; }
    public string ParentTelephoneNo { get; set; }
    public string PermanentAddress { get; set; }
    public string SslcSchoolName { get; set; }
    public string SslcYearOfPassing { get; set; }
    public string MediumOfInstruction { get; set; }
    public string SslcNoOFAttempt { get; set; }
    public string SslcPercentage { get; set; }
    public string SslcRegistrationNo { get; set; }
    public string SslcBoardOFExamination { get; set; }
    public string SslcMediumOfInstruction { get; set; }
    public string HscSchoolName { get; set; }
    public string HscYearOfPassing { get; set; }
    public string HscPercentage { get; set; }
    public string HscRegistrationNo { get; set; }
    public string HscMediumOfInstruction { get; set; }
    public string HscNoOfAttempt { get; set; }
    public string HscBoardOFExamination { get; set; }
    public string HscBoardOthers { get; set; }
    public string SubjectName { get; set; }
    public string SubjectMark { get; set; }
    public string Board { get; set; }
    public string RegistrationNo1 { get; set; }
    public string ScoredMarks { get; set; }
    public string MaximumMarks { get; set; }
    public string TotalMarks { get; set; }
    public string CollageName { get; set; }
    public string YearOfPassing { get; set; }
    public string Degree { get; set; }
    public string RegistrationNo { get; set; }
    public string University { get; set; }
    public string DegreeYearOfPassing { get; set; }
    public string Percentage { get; set; }
    public string CutOffMarks { get; set; }
    public string Eligibility { get; set; }
    public string ModeOfPayment { get; set; }
    public string TelephoneNo { get; set; }
    public string BloodGroup { get; set; }
    public string Caste { get; set; }
    public string Religion { get; set; }
    public string Community { get; set; }
    public string Nationality { get; set; }
    public string Othersnationality { get; set; }
    public string FatherName { get; set; }
    public string MotherName { get; set; }
    public string MaritalStatus { get; set; }
    public string Level { get; set; }
    public string Game { get; set; }
    public string Medal { get; set; }
    public string ParentsOccupation { get; set; }
    public string AnnualIncome { get; set; }
    public string MotherTongue { get; set; }
    public string HostelRequired { get; set; }
    public string AchivementInSports { get; set; }
    public string UniGaugeScore { get; set; }
    public string NATAScore { get; set; }
    public DateTime PostedDate { get; set; }
    public string Fees { get; set; }
    public string FromDate { get; set; }
    public DateTime BillDate { get; set; }
    public string BillNo { get; set; }
    public string ToDate { get; set; }
    public string NameOftheApplicant { get; set; }
    public string HscTotalMarks { get; set; }
    public string FatherOccupation { get; set; }
    public string MotherOccupation { get; set; }
    public string DegreeMedium { get; set; }
    public string AadharNumber { get; set; }
    public string CommCertificate { get; set; }
    public string NativCertificate { get; set; }

    public string SslcTotalMarks { get; set; }
    public string SSLCCertificate { get; set; }
    public string EleventhCertificate { get; set; }
    public string HSCCertificate { get; set; }
    public string StudiedState { get; set; }
    public string DegreeQualified { get; set; }
    public string DegreeSerialNo { get; set; }
    public string DegreeScore { get; set; }
    public string DegreeCertificate { get; set; }
    public string Photo { get; set; }
    public List<HSCMarks> HscMarks { get; set; }
    public Registration()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public string GetSqlConnection()
    {
        string connetionString = null;
        try
        {

            connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["dbPeriyarpharma"].ConnectionString;

        }
        catch (Exception ex)
        {
        }
        return connetionString;
    }

    public DataSet ViewCourseNameByModeType(string coursetype, string coursemode)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand command = new SqlCommand("ViewCourseNameByModeType", cnn))
            {
                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(new SqlParameter("@coursetype", coursetype));
                command.Parameters.Add(new SqlParameter("@coursemode", coursemode));

                SqlDataAdapter da = new SqlDataAdapter(command);
                da.Fill(dsNews);

            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }
    public DataSet ViewRegByEmailId23(string stEmailId)
    {

        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString); DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand command = new SqlCommand("ViewRegByEmailId23", cnn))
            {
                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(
                                      new SqlParameter("@EmailId", stEmailId));

                SqlDataAdapter da = new SqlDataAdapter(command);
                da.Fill(dsNews);

            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }
    public DataSet ViewRegByMobileNo23(string stMobileNo)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand command = new SqlCommand("ViewRegByMobileNo23", cnn))
            {
                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(
                                      new SqlParameter("@MobileNo", stMobileNo));
                SqlDataAdapter da = new SqlDataAdapter(command);
                da.Fill(dsNews);

            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }
    public DataSet ViewBranchByCNameModeType(string course, string coursetype, string coursemode)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand command = new SqlCommand("ViewBranchByCNameModeType", cnn))
            {
                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(new SqlParameter("@coursename", course));
                command.Parameters.Add(new SqlParameter("@coursetype", coursetype));
                command.Parameters.Add(new SqlParameter("@coursemode", coursemode));

                SqlDataAdapter da = new SqlDataAdapter(command);
                da.Fill(dsNews);

            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public string AddRegistrationForm(Registration reg)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        string ApplnNo = string.Empty;
        try
        {
            using (SqlCommand cmd = new SqlCommand("AddRegistrationForm", cnn))
            {
                cnn.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add(new SqlParameter("@Name", reg.NameOfApplicant));
                cmd.Parameters.Add(new SqlParameter("@MobileNo", reg.CandidateMobileNo));
                cmd.Parameters.Add(new SqlParameter("@EmailId", reg.EmailID));
                cmd.Parameters.Add(new SqlParameter("@Coursemode", reg.Coursemode));
                cmd.Parameters.Add(new SqlParameter("@DateOfBirth", reg.DateOfBirth));
                cmd.Parameters.Add(new SqlParameter("@ApplicationFor", reg.ApplicationFor));
                cmd.Parameters.Add(new SqlParameter("@Choice", reg.Choice));
                cmd.Parameters.Add(new SqlParameter("@CourseType", reg.CourseType));
                cmd.Parameters.Add(new SqlParameter("@Subjecttaken", reg.Subject));
                cmd.Parameters.Add(new SqlParameter("@PostedDate", reg.PostedDate));


                cmd.Parameters.Add("@ID", SqlDbType.Int);
                cmd.Parameters["@ID"].Direction = ParameterDirection.Output;
                int createForm = int.Parse(cmd.ExecuteNonQuery().ToString());

                int ID = Convert.ToInt32(cmd.Parameters["@ID"].Value);

                ApplnNo = GenerateApplicationNo(reg.Coursemode, reg.TextApplicationFor, ID);
                UpdateApplicationNo23(ApplnNo, ID);
            }
            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return ApplnNo;
    }

    public string AddRegistrationForm2024(Registration reg)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        string ApplnNo = string.Empty;
        try
        {
            using (SqlCommand cmd = new SqlCommand("AddRegistrationForm2024", cnn))
            {
                cnn.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add(new SqlParameter("@Name", reg.NameOfApplicant));
                cmd.Parameters.Add(new SqlParameter("@MobileNo", reg.CandidateMobileNo));
                cmd.Parameters.Add(new SqlParameter("@EmailId", reg.EmailID));
                cmd.Parameters.Add(new SqlParameter("@Coursemode", reg.Coursemode));
                cmd.Parameters.Add(new SqlParameter("@DateOfBirth", reg.DateOfBirth));
                cmd.Parameters.Add(new SqlParameter("@ApplicationFor", reg.ApplicationFor));
                cmd.Parameters.Add(new SqlParameter("@Choice", reg.Choice));
                cmd.Parameters.Add(new SqlParameter("@CourseType", reg.CourseType));
                cmd.Parameters.Add(new SqlParameter("@Subjecttaken", reg.Subject));
                cmd.Parameters.Add(new SqlParameter("@PostedDate", reg.PostedDate));
                cmd.Parameters.Add(new SqlParameter("@Source", reg.Source));


                cmd.Parameters.Add("@ID", SqlDbType.Int);
                cmd.Parameters["@ID"].Direction = ParameterDirection.Output;
                int createForm = int.Parse(cmd.ExecuteNonQuery().ToString());

                int ID = Convert.ToInt32(cmd.Parameters["@ID"].Value);

                ApplnNo = GenerateApplicationNo(reg.Coursemode, reg.TextApplicationFor, ID);
                UpdateApplicationNo23(ApplnNo, ID);
            }
            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return ApplnNo;
    }

    public string GenerateApplicationNo(string Coursemode, string ApplicationFor, int ID)
    {
        string _CourseType = "";
        string _ApplicationFor = "";

        if (Coursemode.Equals("Regular"))
        {
            _CourseType = "R";
        }
        else if (Coursemode.Equals("Lateral"))
        {
            _CourseType = "L";
        }
        
        if (ApplicationFor.Equals("B.Pharm"))
        {
              _ApplicationFor = "BP";
            
        }
        else if (ApplicationFor.Equals("D.Pharmacy"))
        {
            
            _ApplicationFor = "DP";
            
        }
        else if (ApplicationFor.Equals("DMLT"))
        {

            _ApplicationFor = "DMLT";

        }
        if (ApplicationFor.Equals("M.Pharm"))
        {
           
            _ApplicationFor = "MP";
            
        }
        if (ApplicationFor.Equals("THT"))
        {
            _ApplicationFor = "PH";
        }

        return _ApplicationFor + _CourseType + "25" + string.Format("{0:D3}", ID);

    }

    public int UpdateApplicationNo23(string ApplnNo, int ID)
    {
        int rowsAffected = 0;
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        try
        {
            using (SqlCommand cmd = new SqlCommand("UpdateApplicationNo23", cnn))
            {
                cnn.Open();
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.Add(new SqlParameter("@ApplNo", ApplnNo));
                cmd.Parameters.Add(new SqlParameter("@Id", ID));
                rowsAffected = int.Parse(cmd.ExecuteNonQuery().ToString());
            }
            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return rowsAffected;
    }

    public DataSet ViewRegLogin(string ApplnNo,string MobileNo)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand cmd = new SqlCommand("ViewRegLogin", cnn))
            {
                cnn.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                cmd.Parameters.Add(new SqlParameter("@ApplicationNo", ApplnNo));
                cmd.Parameters.Add(new SqlParameter("@MobileNo", MobileNo));
                da.Fill(dsNews);
            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public DataSet ViewRegDetailsByApplnNo(string ApplnNo)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand cmd = new SqlCommand("ViewRegDetailsByApplnNo", cnn))
            {
                cnn.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                cmd.Parameters.Add(new SqlParameter("@ApplicationNo", ApplnNo));
                da.Fill(dsNews);
            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public int AddRegistrationDetails()
    {
        string connetionString = null;
        SqlConnection con;
        connetionString = GetSqlConnection();
        con = new SqlConnection(connetionString);
        int rows = 0;
        try
        {

            con.Open();
            SqlCommand cmd = new SqlCommand("AddRegistrationDetails", con);
            cmd.CommandType = System.Data.CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@ApplicationNo", this.ApplicationNo);
            cmd.Parameters.AddWithValue("@NameOfApplicant", this.NameOfApplicant);
            cmd.Parameters.AddWithValue("@EmailId", this.EmailID);
            cmd.Parameters.AddWithValue("@CandidateMobileNo", this.CandidateMobileNo);
            cmd.Parameters.AddWithValue("@CandidateWhatsAppNo", this.CandidateWhatsAppNo);
            cmd.Parameters.AddWithValue("@DateOfBirth", this.DateOfBirth);
            cmd.Parameters.AddWithValue("@Gender", this.Gender);
            cmd.Parameters.AddWithValue("@ApplicationFor", this.ApplicationFor);
            cmd.Parameters.AddWithValue("@BloodGroup", this.BloodGroup);
            cmd.Parameters.AddWithValue("@Caste", this.Caste);
            cmd.Parameters.AddWithValue("@Religion", this.Religion);
            cmd.Parameters.AddWithValue("@Community", this.Community);
            cmd.Parameters.AddWithValue("@CommCertificate", this.CommCertificate);
            cmd.Parameters.AddWithValue("@AadharNumber", this.AadharNumber);
            cmd.Parameters.AddWithValue("@Nationality", this.Nationality);
            cmd.Parameters.AddWithValue("@Othersnationality", this.Othersnationality);
            cmd.Parameters.AddWithValue("@DifferentAblePerson", this.DifferentAblePerson);
            cmd.Parameters.AddWithValue("@PercentageOfDisability", this.PercentageOfDisability);
            cmd.Parameters.AddWithValue("@FatherName", this.FatherName);
            cmd.Parameters.AddWithValue("@MotherName", this.MotherName);
            cmd.Parameters.AddWithValue("@FatherOccupation", this.FatherOccupation);
            cmd.Parameters.AddWithValue("@MotherOccupation", this.MotherOccupation);
            cmd.Parameters.AddWithValue("@AnnualIncome", this.AnnualIncome);

            cmd.Parameters.AddWithValue("@AddressForCommunication", this.AddressForCommunication);
            cmd.Parameters.AddWithValue("@Village", this.Village);
            cmd.Parameters.AddWithValue("@District", this.District);
            cmd.Parameters.AddWithValue("@City", this.City);
            cmd.Parameters.AddWithValue("@state", this.State);
            cmd.Parameters.AddWithValue("@Pincode", this.Pincode);
            cmd.Parameters.AddWithValue("@ParentMobileNo", this.ParentMobileNo);
            cmd.Parameters.AddWithValue("@ParentTelephoneNo", this.ParentTelephoneNo);
            cmd.Parameters.AddWithValue("@PermanentAddress", this.PermanentAddress);
            cmd.Parameters.AddWithValue("@Village1", this.Village1);
            cmd.Parameters.AddWithValue("@District1", this.District1);
            cmd.Parameters.AddWithValue("@City1", this.City1);
            cmd.Parameters.AddWithValue("@state1", this.State1);
            cmd.Parameters.AddWithValue("@Pincode1", this.Pincode1);
            cmd.Parameters.AddWithValue("@NativCertificate", this.NativCertificate);

            cmd.Parameters.AddWithValue("@SslcSchoolName", this.SslcSchoolName);
            cmd.Parameters.AddWithValue("@SslcMediumOfInstruction", this.SslcMediumOfInstruction);
            cmd.Parameters.AddWithValue("@SslcYearOfPassing", this.SslcYearOfPassing);
            cmd.Parameters.AddWithValue("@SslcNoOFAttempt", this.SslcNoOFAttempt);
            cmd.Parameters.AddWithValue("@SslcRegistrationNo", this.SslcRegistrationNo);
            cmd.Parameters.AddWithValue("@SslcPercentage", this.SslcPercentage);
            cmd.Parameters.AddWithValue("@SslcBoardOfExamination", this.SslcBoardOFExamination);
            cmd.Parameters.AddWithValue("@SslcTotalMarks", this.SslcTotalMarks);
            cmd.Parameters.AddWithValue("@SSLCCertificate", this.SSLCCertificate);
            cmd.Parameters.AddWithValue("@EleventhCertificate", this.EleventhCertificate);

            cmd.Parameters.AddWithValue("@HscSchoolName", this.HscSchoolName);
            cmd.Parameters.AddWithValue("@HscMediumOfInstruction", this.HscMediumOfInstruction);
            cmd.Parameters.AddWithValue("@HscNoOfAttempt", this.HscNoOfAttempt);
            cmd.Parameters.AddWithValue("@HscRegistrationNo", this.HscRegistrationNo);
            cmd.Parameters.AddWithValue("@HscYearOfPassing", this.HscYearOfPassing);
            cmd.Parameters.AddWithValue("@HscPercentage", this.HscPercentage);
            cmd.Parameters.AddWithValue("@HscBoardOfExamination", this.HscBoardOFExamination);
            cmd.Parameters.AddWithValue("@HscBoardOthers", this.HscBoardOthers);
            cmd.Parameters.AddWithValue("@HSCCertificate", this.HSCCertificate);
            cmd.Parameters.AddWithValue("@HscTotalMarks", this.HscTotalMarks);
            cmd.Parameters.AddWithValue("@CutOffMarks", this.CutOffMarks);
            cmd.Parameters.AddWithValue("@Eligibility", this.Eligibility);
            cmd.Parameters.AddWithValue("@StudiedState", this.StudiedState);
           
            cmd.Parameters.AddWithValue("@CollegeName", this.CollageName);
            cmd.Parameters.AddWithValue("@YearOfPassing", this.YearOfPassing);
            cmd.Parameters.AddWithValue("@Degree", this.Degree);
            cmd.Parameters.AddWithValue("@BoardOfExamination", this.University);
            cmd.Parameters.AddWithValue("@RegistrationNo", this.RegistrationNo);
            cmd.Parameters.AddWithValue("@Medium", this.DegreeMedium);
            cmd.Parameters.AddWithValue("@Percentage", this.Percentage);
            cmd.Parameters.AddWithValue("@DegreeQualified", this.DegreeQualified);
            cmd.Parameters.AddWithValue("@DegreeSerialNo", this.DegreeSerialNo);
            cmd.Parameters.AddWithValue("@DegreeScore", this.DegreeScore);
            cmd.Parameters.AddWithValue("@DegreeCertificate", this.DegreeCertificate);

            cmd.Parameters.AddWithValue("@HostelRequired", this.HostelRequired);
            cmd.Parameters.AddWithValue("@AchivementInSports", this.AchivementInSports);
            cmd.Parameters.AddWithValue("@Level", this.Level);
            cmd.Parameters.AddWithValue("@Game", this.Game);
            cmd.Parameters.AddWithValue("Medal", this.Medal);
            cmd.Parameters.AddWithValue("@PostedDate", this.PostedDate);

            cmd.Parameters.AddWithValue("@ModeOfPayment", this.ModeOfPayment);
            cmd.Parameters.AddWithValue("@Fees", this.Fees);
            cmd.Parameters.AddWithValue("@Photo", this.Photo);

             rows = int.Parse(cmd.ExecuteNonQuery().ToString());
            cmd = new SqlCommand("spHscMarkDetailsDelete23", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@ApplicationNo", this.ApplicationNo);

            cmd.ExecuteNonQuery();
            cmd = new SqlCommand("spHSCMarksCreateTest23", con);
            cmd.CommandType = CommandType.StoredProcedure;

            foreach (HSCMarks _mark in this.HscMarks)
            {
                cmd.Parameters.Clear();

                cmd.Parameters.AddWithValue("@ApplicationNo", _mark.ApplicationNo);
                cmd.Parameters.AddWithValue("@SubjectName", _mark.SubjectName);
                cmd.Parameters.AddWithValue("@SubjectMark", _mark.SubjectMark);
                cmd.Parameters.AddWithValue("@Board", _mark.Board);
                cmd.Parameters.AddWithValue("@RegistrationNo", _mark.RegistrationNo);

                cmd.ExecuteNonQuery();
            }
            con.Close();
        }
        catch (Exception ex)
        {
        }
        return rows;
    }

    public DataSet ViewRegDetailsListByApplnNo(string ApplnNo)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand cmd = new SqlCommand("ViewRegDetailsListByApplnNo", cnn))
            {
                cnn.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                cmd.Parameters.Add(new SqlParameter("@ApplicationNo", ApplnNo));
                da.Fill(dsNews);
            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }
    public DataSet ViewRegDetailsListByApplnNoAdmin(string ApplnNo)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand cmd = new SqlCommand("ViewRegDetailsListByApplnNoAdmin", cnn))
            {
                cnn.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                cmd.Parameters.Add(new SqlParameter("@ApplicationNo", ApplnNo));
                da.Fill(dsNews);
            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public DataSet ViewHSCMark(string ApplnNo)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand cmd = new SqlCommand("ViewHSCMark", cnn))
            {
                cnn.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                cmd.Parameters.Add(new SqlParameter("@ApplicationNo", ApplnNo));
                da.Fill(dsNews);
            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }
	
    public int UpdateRegistrationDetails()
    {
        string connetionString = null;
        SqlConnection con;
        connetionString = GetSqlConnection();
        con = new SqlConnection(connetionString);
        int rows = 0;
        try
        {

            con.Open();
            SqlCommand cmd = new SqlCommand("UpdateRegistrationDetailsNew", con);
            cmd.CommandType = System.Data.CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@ApplicationNo", this.ApplicationNo);
            cmd.Parameters.AddWithValue("@CandidateWhatsAppNo", this.CandidateWhatsAppNo);
            cmd.Parameters.AddWithValue("@Gender", this.Gender);
            cmd.Parameters.AddWithValue("@BloodGroup", this.BloodGroup);
            cmd.Parameters.AddWithValue("@Caste", this.Caste);
            cmd.Parameters.AddWithValue("@Religion", this.Religion);
            cmd.Parameters.AddWithValue("@Community", this.Community);
            cmd.Parameters.AddWithValue("@CommCertificate", this.CommCertificate);
            cmd.Parameters.AddWithValue("@AadharNumber", this.AadharNumber);
            cmd.Parameters.AddWithValue("@Nationality", this.Nationality);
            cmd.Parameters.AddWithValue("@Othersnationality", this.Othersnationality);
            cmd.Parameters.AddWithValue("@DifferentAblePerson", this.DifferentAblePerson);
            cmd.Parameters.AddWithValue("@PercentageOfDisability", this.PercentageOfDisability);
            cmd.Parameters.AddWithValue("@FatherName", this.FatherName);
            cmd.Parameters.AddWithValue("@MotherName", this.MotherName);
            cmd.Parameters.AddWithValue("@FatherOccupation", this.FatherOccupation);
            cmd.Parameters.AddWithValue("@MotherOccupation", this.MotherOccupation);
            cmd.Parameters.AddWithValue("@AnnualIncome", this.AnnualIncome);

            cmd.Parameters.AddWithValue("@AddressForCommunication", this.AddressForCommunication);
            cmd.Parameters.AddWithValue("@Village", this.Village);
            cmd.Parameters.AddWithValue("@District", this.District);
            cmd.Parameters.AddWithValue("@City", this.City);
            cmd.Parameters.AddWithValue("@state", this.State);
            cmd.Parameters.AddWithValue("@Pincode", this.Pincode);
            cmd.Parameters.AddWithValue("@ParentMobileNo", this.ParentMobileNo);
            cmd.Parameters.AddWithValue("@ParentTelephoneNo", this.ParentTelephoneNo);
            cmd.Parameters.AddWithValue("@PermanentAddress", this.PermanentAddress);
            cmd.Parameters.AddWithValue("@Village1", this.Village1);
            cmd.Parameters.AddWithValue("@District1", this.District1);
            cmd.Parameters.AddWithValue("@City1", this.City1);
            cmd.Parameters.AddWithValue("@state1", this.State1);
            cmd.Parameters.AddWithValue("@Pincode1", this.Pincode1);
            cmd.Parameters.AddWithValue("@NativCertificate", this.NativCertificate);

            cmd.Parameters.AddWithValue("@SslcSchoolName", this.SslcSchoolName);
            cmd.Parameters.AddWithValue("@SslcMediumOfInstruction", this.SslcMediumOfInstruction);
            cmd.Parameters.AddWithValue("@SslcYearOfPassing", this.SslcYearOfPassing);
            cmd.Parameters.AddWithValue("@SslcNoOFAttempt", this.SslcNoOFAttempt);
            cmd.Parameters.AddWithValue("@SslcRegistrationNo", this.SslcRegistrationNo);
            cmd.Parameters.AddWithValue("@SslcPercentage", this.SslcPercentage);
            cmd.Parameters.AddWithValue("@SslcBoardOfExamination", this.SslcBoardOFExamination);
            cmd.Parameters.AddWithValue("@SslcTotalMarks", this.SslcTotalMarks);
            cmd.Parameters.AddWithValue("@SSLCCertificate", this.SSLCCertificate);
            cmd.Parameters.AddWithValue("@EleventhCertificate", this.EleventhCertificate);

            cmd.Parameters.AddWithValue("@HscSchoolName", this.HscSchoolName);
            cmd.Parameters.AddWithValue("@HscMediumOfInstruction", this.HscMediumOfInstruction);
            cmd.Parameters.AddWithValue("@HscNoOfAttempt", this.HscNoOfAttempt);
            cmd.Parameters.AddWithValue("@HscRegistrationNo", this.HscRegistrationNo);
            cmd.Parameters.AddWithValue("@HscYearOfPassing", this.HscYearOfPassing);
            cmd.Parameters.AddWithValue("@HscPercentage", this.HscPercentage);
            cmd.Parameters.AddWithValue("@HscBoardOfExamination", this.HscBoardOFExamination);
            cmd.Parameters.AddWithValue("@HSCCertificate", this.HSCCertificate);
            cmd.Parameters.AddWithValue("@HscTotalMarks", this.HscTotalMarks);
            cmd.Parameters.AddWithValue("@CutOffMarks", this.CutOffMarks);
            cmd.Parameters.AddWithValue("@Eligibility", this.Eligibility);
            cmd.Parameters.AddWithValue("@StudiedState", this.StudiedState);

            cmd.Parameters.AddWithValue("@CollegeName", this.CollageName);
            cmd.Parameters.AddWithValue("@YearOfPassing", this.YearOfPassing);
            cmd.Parameters.AddWithValue("@Degree", this.Degree);
            cmd.Parameters.AddWithValue("@BoardOfExamination", this.University);
            cmd.Parameters.AddWithValue("@RegistrationNo", this.RegistrationNo);
            cmd.Parameters.AddWithValue("@Medium", this.DegreeMedium);
            cmd.Parameters.AddWithValue("@Percentage", this.Percentage);
            cmd.Parameters.AddWithValue("@DegreeQualified", this.DegreeQualified);
            cmd.Parameters.AddWithValue("@DegreeSerialNo", this.DegreeSerialNo);
            cmd.Parameters.AddWithValue("@DegreeScore", this.DegreeScore);
            cmd.Parameters.AddWithValue("@DegreeCertificate", this.DegreeCertificate);

            cmd.Parameters.AddWithValue("@HostelRequired", this.HostelRequired);
            cmd.Parameters.AddWithValue("@AchivementInSports", this.AchivementInSports);
            cmd.Parameters.AddWithValue("@Level", this.Level);
            cmd.Parameters.AddWithValue("@Game", this.Game);
            cmd.Parameters.AddWithValue("Medal", this.Medal);
            cmd.Parameters.AddWithValue("@ModeOfPayment", this.ModeOfPayment);

            cmd.Parameters.AddWithValue("@Photo", this.Photo);

            rows = int.Parse(cmd.ExecuteNonQuery().ToString());

            cmd = new SqlCommand("spHscMarkDetailsDelete23", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@ApplicationNo", this.ApplicationNo);

            cmd.ExecuteNonQuery();
            cmd = new SqlCommand("spHSCMarksCreateTest23", con);
            cmd.CommandType = CommandType.StoredProcedure;

            foreach (HSCMarks _mark in this.HscMarks)
            {
                cmd.Parameters.Clear();

                cmd.Parameters.AddWithValue("@ApplicationNo", _mark.ApplicationNo);
                cmd.Parameters.AddWithValue("@SubjectName", _mark.SubjectName);
                cmd.Parameters.AddWithValue("@SubjectMark", _mark.SubjectMark);
                cmd.Parameters.AddWithValue("@Board", _mark.Board);
                cmd.Parameters.AddWithValue("@RegistrationNo", _mark.RegistrationNo);

                cmd.ExecuteNonQuery();
            }
            con.Close();
        }
        catch (Exception ex)
        {
        }
        return rows;
    }
    public DataSet ViewPrintPage2023(string ApplnNo)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand cmd = new SqlCommand("ViewPrintPage2023", cnn))
            {
                cnn.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                cmd.Parameters.Add(new SqlParameter("@ApplicationNo", ApplnNo));
                da.Fill(dsNews);
            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public DataSet ViewApplicationRegistrationList23(string Course, string CourseMode, string CourseType, string Branch, string FromDate, string ToDate, string Scholarship, string srchval)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();

        try
        {
            using (SqlCommand command = new SqlCommand("ViewApplicationRegistrationList23", cnn))
            {
                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(new SqlParameter("@Course", Course));
                command.Parameters.Add(new SqlParameter("@CourseMode", CourseMode));
                command.Parameters.Add(new SqlParameter("@CourseType", CourseType));
                command.Parameters.Add(new SqlParameter("@Branch", Branch));
                command.Parameters.Add(new SqlParameter("@FromDate", FromDate));
                command.Parameters.Add(new SqlParameter("@ToDate", ToDate));
                command.Parameters.Add(new SqlParameter("@Scholarship", Scholarship));
                command.Parameters.Add(new SqlParameter("@srchval", srchval));
                SqlDataAdapter da = new SqlDataAdapter(command);
                da.Fill(dsNews);

            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }
    public DataSet ViewSubjectByID(string SID)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand command = new SqlCommand("ViewSubjectByID", cnn))
            {
                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(new SqlParameter("@ID", SID));

                SqlDataAdapter da = new SqlDataAdapter(command);
                da.Fill(dsNews);

            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public bool IsPaymentDone(string ApplicationNo)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);

        int count = 0;
        try
        {
            cnn.Open();
            using (SqlCommand command = new SqlCommand("ViewCountPaymentDetails2023", cnn))
            {
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(new SqlParameter("@ApplicationNo", ApplicationNo));
                count = Convert.ToInt32(command.ExecuteScalar());
            }
            cnn.Close();

        }
        catch (Exception ex)
        {
        }
        return count > 0 ? true : false;

    }
    public DataSet ViewCashPaidList23(string Course, string CourseMode, string CourseType, string Branch, string FromDate, string ToDate, string State, string srchval)
    {
        string connetionString = null;
        SqlConnection con;
        connetionString = GetSqlConnection();
        con = new SqlConnection(connetionString); DataSet dsNews = new DataSet();

        try
        {
            using (SqlCommand command = new SqlCommand("ViewCashPaidList23", con))
            {
                con.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(new SqlParameter("@Course", Course));
                command.Parameters.Add(new SqlParameter("@CourseMode", CourseMode));
                command.Parameters.Add(new SqlParameter("@CourseType", CourseType));
                command.Parameters.Add(new SqlParameter("@Branch", Branch));
                command.Parameters.Add(new SqlParameter("@FromDate", FromDate));
                command.Parameters.Add(new SqlParameter("@ToDate", ToDate));
                command.Parameters.Add(new SqlParameter("@State", State));
                command.Parameters.Add(new SqlParameter("@srchval", srchval));
                SqlDataAdapter da = new SqlDataAdapter(command);
                da.Fill(dsNews);

            }

            con.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public DataSet ViewCashUnPaidList23(string Course, string CourseMode, string CourseType, string Branch, string FromDate, string ToDate, string State, string srchval)
    {
        string connetionString = null;
        SqlConnection con;
        connetionString = GetSqlConnection();
        con = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand command = new SqlCommand("ViewCashUnPaidList23", con))
            {
                con.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(new SqlParameter("@Course", Course));
                command.Parameters.Add(new SqlParameter("@CourseMode", CourseMode));
                command.Parameters.Add(new SqlParameter("@CourseType", CourseType));
                command.Parameters.Add(new SqlParameter("@Branch", Branch));
                command.Parameters.Add(new SqlParameter("@FromDate", FromDate));
                command.Parameters.Add(new SqlParameter("@ToDate", ToDate));
                command.Parameters.Add(new SqlParameter("@State", State));
                command.Parameters.Add(new SqlParameter("@srchval", srchval));
                SqlDataAdapter da = new SqlDataAdapter(command);
                da.Fill(dsNews);

            }

            con.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public DataSet GetCashPaymentDetails23(string ApplnNo)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand cmd = new SqlCommand("spGetCashPaymentDetails23", cnn))
            {
                cnn.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                cmd.Parameters.Add(new SqlParameter("@ApplicationNo", ApplnNo));
                da.Fill(dsNews);
            }

            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public int UpdateBillNo2023()//By cash
    {
        string connetionString = null;
        SqlConnection con;
        connetionString = GetSqlConnection();
        con = new SqlConnection(connetionString);
        int rows = 0;
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("spUpdateBillNo2023", con);
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            

            cmd.Parameters.AddWithValue("@ApplicationNo", this.ApplicationNo);
            cmd.Parameters.AddWithValue("@Fees", this.Fees);
            cmd.Parameters.AddWithValue("@TransactionStatus", "Success");
            cmd.Parameters.AddWithValue("@PaymentMode", "Cash");
            cmd.Parameters.AddWithValue("@BillNo", this.BillNo);
            cmd.Parameters.AddWithValue("@BillDate", this.BillDate);

            rows = int.Parse(cmd.ExecuteNonQuery().ToString());
            con.Close();
        }
        catch (Exception ex)
        {
        }
        return rows;
    }

    public int InsertBillNo2023()///By cash
    {
        string connetionString = null;
        SqlConnection con;
        connetionString = GetSqlConnection();
        con = new SqlConnection(connetionString);
        int rows = 0;
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("spInsertBillNo2023", con);
            cmd.CommandType = System.Data.CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@ApplicationNo", this.ApplicationNo);
            cmd.Parameters.AddWithValue("@Fees", this.Fees);
            cmd.Parameters.AddWithValue("@TransactionStatus", "Success");

            cmd.Parameters.AddWithValue("@PaymentMode", this.ModeOfPayment);
            cmd.Parameters.AddWithValue("@BillNo", this.BillNo);
            cmd.Parameters.AddWithValue("@BillDate", this.BillDate);

            rows = int.Parse(cmd.ExecuteNonQuery().ToString());
            con.Close();
        }
        catch (Exception ex)
        {
        }
        return rows;
    }

    public void BindReligion(DropDownList ddl)
    {
        ddl.Items.Clear();
        ddl.Items.Insert(0, new ListItem("Select", ""));
        ddl.Items.Add(new ListItem("Hinduism", "1"));
        ddl.Items.Add(new ListItem("Islam", "2"));
        ddl.Items.Add(new ListItem("Christianity", "3"));
        ddl.Items.Add(new ListItem("Sikhism", "4"));
        ddl.Items.Add(new ListItem("Buddhism", "5"));
        ddl.Items.Add(new ListItem("Jainism", "6"));
        ddl.DataBind();
    }
    public string DisplayReligion(string ID)
    {
        string strname = string.Empty;

        if(!string.IsNullOrEmpty(ID))
        { 
            switch (ID)
            { 
                case "1":
                    strname = "Hinduism";
                    break;
                case "2":
                    strname = "Islam";
                    break;
                case "3":
                    strname = "Christianity";
                    break;
                case "4":
                    strname = "Sikhism";
                    break;
                case "5":
                    strname = "Buddhism";
                    break;
                case "6":
                    strname = "Jainism";
                    break;
            }
        }
        return strname;
    }

    public DataSet ViewState()
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet ds = new DataSet();
        using (SqlCommand command = new SqlCommand("ViewState", cnn))
        {
            cnn.Open();
            command.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(command);
            da.Fill(ds);
        }

        cnn.Close();
        return ds;
    }
    public DataSet ViewStateByID(string stateID)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        DataSet ds = new DataSet();
        using (SqlCommand command = new SqlCommand("ViewStateByID", cnn))
        {
            cnn.Open();
            command.CommandType = CommandType.StoredProcedure;
            command.Parameters.Add(new SqlParameter("@StateID", stateID));
            SqlDataAdapter da = new SqlDataAdapter(command);
            da.Fill(ds);
        }

        cnn.Close();
        return ds;
    }

    public DataSet ViewOnlinePaidList23(string Course, string CourseMode, string CourseType, string Branch, string FromDate, string ToDate, string State, string srchval)
    {
        string connetionString = null;
        SqlConnection con;
        connetionString = GetSqlConnection();
        con = new SqlConnection(connetionString); DataSet dsNews = new DataSet();

        try
        {
            using (SqlCommand command = new SqlCommand("ViewOnlinePaidList23", con))
            {
                con.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(new SqlParameter("@Course", Course));
                command.Parameters.Add(new SqlParameter("@CourseMode", CourseMode));
                command.Parameters.Add(new SqlParameter("@CourseType", CourseType));
                command.Parameters.Add(new SqlParameter("@Branch", Branch));
                command.Parameters.Add(new SqlParameter("@FromDate", FromDate));
                command.Parameters.Add(new SqlParameter("@ToDate", ToDate));
                command.Parameters.Add(new SqlParameter("@State", State));
                command.Parameters.Add(new SqlParameter("@srchval", srchval));
                SqlDataAdapter da = new SqlDataAdapter(command);
                da.Fill(dsNews);

            }

            con.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public DataSet ViewOnlineUnPaidList23(string Course, string CourseMode, string CourseType, string Branch, string FromDate, string ToDate, string State, string srchval)
    {
        string connetionString = null;
        SqlConnection con;
        connetionString = GetSqlConnection();
        con = new SqlConnection(connetionString);
        DataSet dsNews = new DataSet();
        try
        {
            using (SqlCommand command = new SqlCommand("ViewOnlineUnPaidList23", con))
            {
                con.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(new SqlParameter("@Course", Course));
                command.Parameters.Add(new SqlParameter("@CourseMode", CourseMode));
                command.Parameters.Add(new SqlParameter("@CourseType", CourseType));
                command.Parameters.Add(new SqlParameter("@Branch", Branch));
                command.Parameters.Add(new SqlParameter("@FromDate", FromDate));
                command.Parameters.Add(new SqlParameter("@ToDate", ToDate));
                command.Parameters.Add(new SqlParameter("@State", State));
                command.Parameters.Add(new SqlParameter("@srchval", srchval));
                SqlDataAdapter da = new SqlDataAdapter(command);
                da.Fill(dsNews);

            }

            con.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public DataTable ViewPaymentMode23(string stApplicationNo)
    {
        string connetionString = null;
        SqlConnection con;
        connetionString = GetSqlConnection();
        con = new SqlConnection(connetionString);
        DataTable dsNews = new DataTable();
        try
        {
            using (SqlCommand cmd = new SqlCommand("ViewPaymentMode23", con))
            {
                con.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@ApplicationNo", stApplicationNo);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dsNews);
            }
            con.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    public DataTable ViewPaymentIsSuccess23(string stApplicationNo)
    {
        string connetionString = null;
        SqlConnection con;
        connetionString = GetSqlConnection();
        con = new SqlConnection(connetionString);
        DataTable dsNews = new DataTable();
        try
        {
            using (SqlCommand cmd = new SqlCommand("ViewPaymentIsSuccess23", con))
            {
                con.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@ApplicationNo", stApplicationNo);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dsNews);
            }
            con.Close();
        }
        catch (Exception ex)
        {
        }
        return dsNews;
    }

    //Payment by online
    public int InsertPaymentOnline2023(string BillNo, string ApplicationNo, string Fees, string paymentmode, 
        string transStatuscode, string transerrmsg,string orderID, string tpslbankcd, string tpsltxnid)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        int rowsAffected = 0;
        try
        {
            using (SqlCommand command = new SqlCommand("InsertPaymentOnline2023", cnn))
            {
                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(new SqlParameter("@BillNo", BillNo));
                command.Parameters.Add(new SqlParameter("@ApplicationNo", ApplicationNo));
                command.Parameters.Add(new SqlParameter("@Fees", Fees));
                command.Parameters.Add(new SqlParameter("@PaymentMode", paymentmode));
                command.Parameters.Add(new SqlParameter("@PaymentDateTime", Utility.IndianTime));
                command.Parameters.Add(new SqlParameter("@TransStatuscode", transStatuscode));
                command.Parameters.Add(new SqlParameter("@TransactionStatus", transerrmsg));
                command.Parameters.Add(new SqlParameter("@TransErrorMessage", transerrmsg));
                command.Parameters.Add(new SqlParameter("@orderID", orderID));
                command.Parameters.Add(new SqlParameter("@TpslBankCd", tpslbankcd));
                command.Parameters.Add(new SqlParameter("@TpsltxnId", tpsltxnid));
                rowsAffected = command.ExecuteNonQuery();

            }
            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return rowsAffected;
    }
}