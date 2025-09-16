using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using System.IO;

public partial class ProudAlumni : System.Web.UI.Page
{
    alumini alum = new alumini();
    string strDept = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindProudAlumni();

        }
    }

    public void BindProudAlumni()
    {
        DataSet dsContent = new DataSet();
        DataSet dsContent1 = new DataSet();
        dsContent = alum.ViewProudAluminiDepts();
        StringBuilder sb = new StringBuilder();
        
        string alumniname = string.Empty;
        string alumnibatch = string.Empty;
        string alumnidepartment = string.Empty;
        string alumniimage = string.Empty;
        string gtemppath = string.Empty;
        string filePath = System.Configuration.ConfigurationManager.AppSettings["ProudAlumniFolderPath"];

        if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i < dsContent.Tables[0].Rows.Count; i++)
            {
   
                alumnidepartment = Convert.ToString(dsContent.Tables[0].Rows[i]["Department"]);
                
                sb.AppendLine("<div class='executiveSection'>");
                sb.AppendLine("<div class='team-member-title'>");
                sb.AppendLine("<h1 data-aos='fade-up' data-aos-duration='2000' data-aos-once='true'>" + alumnidepartment + "</h1>");
                sb.AppendLine(" </div> <div class='row'>");
                
                dsContent1 = alum.ViewProudAluminiDepartmentWise(alumnidepartment);

                for (int j = 0; j < dsContent1.Tables[0].Rows.Count; j++ )
                {
                   sb.AppendLine("<div class='col-sm-6 col-lg-3 aos-init aos-animate' data-aos='fade-up' data-aos-duration='2000' data-aos-once='true'>");
                   sb.AppendLine("<div class='about-box'> <div class='aboutUsCard'> <div class='aboutUsPerson'>");
                    
                    alumniimage = Convert.ToString(dsContent1.Tables[0].Rows[j]["Photo"]);
                    string imgpath = "ProudAlumini/" + alumniimage;
                    sb.AppendLine("<img src='" + imgpath + "'>");
                    sb.AppendLine("</div> </div>");
                    sb.AppendLine("<div class='aboutInfo text-center'>");
                    alumniname = Convert.ToString(dsContent1.Tables[0].Rows[j]["Name"]);
                    alumnibatch = Convert.ToString(dsContent1.Tables[0].Rows[j]["Batch"]);
                    sb.AppendLine("<div class='aboutInfoOne'>" + alumniname + "</div>");
                    sb.AppendLine("<div class='aboutInfoTwo'>" + alumnibatch + "</div>");
                    sb.AppendLine("</div> </div> </div>");


                }
                sb.AppendLine("</div></div>");
            }

        }
        phProudAlumni.Controls.Add(new LiteralControl(sb.ToString()));
    }



    protected void rpr_alumni_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Control divHeader = e.Item.FindControl("dvDept"); if (divHeader != null)
            {
                Label lblDept = (Label)divHeader.FindControl("lblDept");

                if (lblDept != null)
                {
                    if (strDept == lblDept.Text)
                    {

                        divHeader.Visible = false;
                    }
                    else
                    {
                        strDept = lblDept.Text;
                    }
                }
            }
        }
    }
    
}