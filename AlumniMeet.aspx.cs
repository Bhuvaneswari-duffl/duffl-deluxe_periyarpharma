using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;

public partial class AlumniMeet : System.Web.UI.Page
{
    pmualum alum = new pmualum();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindAlumniMeet();
        }
    }

    public void BindAlumniMeet()
    {
        // DataSet ds = alum.ViewActiveAlumniMeet();
        // if (ds.Tables[0] != null && ds.Tables[0].Rows.Count > 0)
        // {
        //     rpr_alumnimeet.Visible = true;
        //     rpr_alumnimeet.DataSource = ds.Tables[0];
        //     rpr_alumnimeet.DataBind();
        // }
        // else
        // {
        //     rpr_alumnimeet.Visible = false;
        // }

        DataSet dsContent = new DataSet();
        dsContent = alum.ViewActiveAlumniMeet();
        rpr_alumnimeet.Visible = false;
        if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
        {
            StringBuilder sb1 = new StringBuilder();
            //lblCheck.Text = "";
            rpr_alumnimeet.Visible = true;
            rpr_alumnimeet.DataSource = dsContent.Tables[0];
            rpr_alumnimeet.DataBind();
            int ID = 0;
            for (int i = 0; i < dsContent.Tables[0].Rows.Count; i++)
            {
                ID = Convert.ToInt32(dsContent.Tables[0].Rows[i]["EventId"]);
                sb1.AppendLine("$('.zoom-gallery" + ID + "').magnificPopup({");
                sb1.AppendLine("delegate: 'a',");
                sb1.AppendLine("type: 'image',");
                sb1.AppendLine("closeOnContentClick: false,");
                sb1.AppendLine("closeBtnInside: false,");
                sb1.AppendLine(" mainClass: 'mfp-with-zoom mfp-img-mobile',");
                sb1.AppendLine("image: {");
                sb1.AppendLine(" verticalFit: true,");
                sb1.AppendLine(" },");
                sb1.AppendLine("gallery: {");
                sb1.AppendLine(" enabled: true,");
                sb1.AppendLine(" },");
                sb1.AppendLine(" zoom: {");
                sb1.AppendLine("enabled: true,");
                sb1.AppendLine(" duration: 300,");
                sb1.AppendLine(" opener: function(element) {");
                sb1.AppendLine("return element.find('img');");
                sb1.AppendLine(" }");
                sb1.AppendLine(" }");
                sb1.AppendLine("});");
            }
            if (sb1.Length > 0)
                Page.ClientScript.RegisterStartupScript(this.GetType(), "PageUp", @"<script src='assets/js/jquery.min.js'></script><script src='assets/js/jquery.magnific-popup.js'></script><script type='text/javascript'> $(document).ready(function () { " + sb1.ToString() + " });</script>");

        }
        else
        {
            rpr_alumnimeet.Visible = false;
        }

    }

    public string bindImage(int EventId, string Title, string ThumbNail)
    {
        string stImage = string.Empty;
        //string filePath = System.Configuration.ConfigurationManager.AppSettings["WebinarFolderPath"];
        stImage = "http://periyarpharma.in/AlumniMeet_Images/" + ThumbNail;
        return "<div class='event-list_img zoom-gallery"+ EventId + "'><a href='"+ stImage + "' title="+ Title + "><img src='"+ stImage + "'></a></div>";
    }
    public string bindDate(string stDate, DateTime dtDate)
    {
        string stOrderDate = string.Empty;
        if (!string.IsNullOrEmpty(stDate))
        {

            stOrderDate += dtDate.Day + "<sup>" + GetSup(dtDate.Day) + "</sup> " + dtDate.ToString("MMM") + " " + dtDate.ToString("yyyy");

        }
        else
        {

            stOrderDate = dtDate.Day + "<sup>" + GetSup(dtDate.Day) + "</sup> " + dtDate.ToString("MMM") + " " + dtDate.ToString("yyyy");

        }
        return stOrderDate;
    }

    public string GetSup(int day)
    {
        if (day == 1 || day == 21 || day == 31)
            return "st";
        else if (day == 2 || day == 22)
            return "nd";
        else if (day == 3 || day == 23)
            return "rd";
        else if (day >= 3 && day <= 20)
            return "th";
        else if (day >= 24 || day <= 30)
            return "th";
        else
            return "";
    }
}