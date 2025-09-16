using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class share_recruitment : System.Web.UI.Page
{
    recuritment recurit = new recuritment();
    protected void Page_Load(object sender, EventArgs e)
    {
       
    }
    protected void btnSend_Click(object sender, EventArgs e)
    {
      
        InsertContent();
        clear();
    }
    public void clear()
    {
        txtName.Text = "";
        txtEmailId.Text = "";
        txtMobileNo.Text = "";
        txtCompanyContactNo.Text = "";
        txtCompanyName.Text = "";
        txtCompanyEmailId.Text = "";
        txtDesignation.Text = "";
        txtJobDetails.Text = "";
        txtMonthly.Text = "";
        
    }
    public void InsertContent()
    {
        try
        {
            string stfile = string.Empty;

            if (flJD.HasFile)
                stfile = flJD.FileName.Trim();

            string stError = string.Empty;
            if (string.IsNullOrEmpty(txtName.Text))
                stError = "Enter your name";
            else if (string.IsNullOrEmpty(txtEmailId.Text))
                stError = "Enter your Email Id";
            else if (string.IsNullOrEmpty(txtMobileNo.Text))
                stError = "Enter your mobile number";
            else if (string.IsNullOrEmpty(txtCompanyContactNo.Text))
                stError = "Enter your Company Contact No";
            else if (string.IsNullOrEmpty(txtCompanyName.Text))
                stError = "Enter your company name";
            else if (string.IsNullOrEmpty(txtCompanyEmailId.Text))
                stError = "Enter your company Email Id";
            else if (string.IsNullOrEmpty(txtDesignation.Text))
                stError = "Enter your designation";

            if (string.IsNullOrEmpty(stError))
            {
                List<recuritment> lstContent = new List<recuritment> {
            new recuritment{
                Name=(!string.IsNullOrEmpty(txtName.Text.Trim()))?txtName.Text.Trim():string.Empty,
                EmailId=(!string.IsNullOrEmpty(txtEmailId.Text.Trim()))?txtEmailId.Text.Trim():string.Empty,
                MobileNo=(!string.IsNullOrEmpty(txtMobileNo.Text.Trim()))?txtMobileNo.Text.Trim():string.Empty,
                CompanyContactNo=(!string.IsNullOrEmpty(txtCompanyContactNo.Text.Trim()))?txtCompanyContactNo.Text.Trim():string.Empty,
                CompanyName=(!string.IsNullOrEmpty(txtCompanyName.Text.Trim()))?txtCompanyName.Text.Trim():string.Empty,
                CompanyEmailId=(!string.IsNullOrEmpty(txtCompanyEmailId.Text.Trim()))?txtCompanyEmailId.Text.Trim():string.Empty,
                Designation=(!string.IsNullOrEmpty(txtDesignation.Text.Trim()))?txtDesignation.Text.Trim():string.Empty,
                JobDetails=(!string.IsNullOrEmpty(txtJobDetails.Text.Trim()))?txtJobDetails.Text.Trim():string.Empty,
                MonthlyEnumeration=(!string.IsNullOrEmpty(txtMonthly.Text.Trim()))?txtMonthly.Text.Trim():string.Empty,

                JDUrl=stfile,
                Active=false,
                PostedDate=Utility.IndianTime,
                PostedBy="user",
                UpdatedDate=Utility.IndianTime,
                UpdatedBy="NONE"

              }
        };
                int save = 0;
                if (!string.IsNullOrEmpty(stfile))
                    save = SaveFile();
                else
                    save = 1;
                if (save == 1)
                {
                    int InsContent = recurit.AddRecuritment(lstContent);
                    if (InsContent == -1)
                    {

                        confirmpopupModal.Attributes.Add("class", "");
                        confirmpopupModal.Attributes.Add("class", "modal fade show overlay-popup-bg");
                        confirmpopupModal.Attributes.Remove("aria-hidden");
                        confirmpopupModal.Attributes.Add("aria-modal", "true");
                        confirmpopupModal.Attributes.Add("style", "display: block;");

                    }
                }
            }

        }

        catch (Exception ex)
        {
            Response.Write(ex.ToString());
        }

    }
    public int SaveFile()
    {
        int savefile = 0;
        try
        {
            string filePath = string.Empty;
            filePath = System.Configuration.ConfigurationManager.AppSettings["Recurit"];
            string temppath = filePath.Trim() + @"\" + flJD.FileName;
            string savepath = Server.MapPath(temppath);
            flJD.SaveAs(savepath);
            string strPath = flJD.FileName;
            savefile = 1;
        }
        catch (Exception ex)
        {
            savefile = 0;
            Response.Write(ex.ToString());
        }
        return savefile;
    }

    
}