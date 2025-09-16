using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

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
        DataSet ds = alum.ViewProudAluminiDeptWise();
        if (ds.Tables[0] != null && ds.Tables[0].Rows.Count > 0)
        {
            rpr_alumni.Visible = true;
            rpr_alumni.DataSource = ds.Tables[0];
            rpr_alumni.DataBind();
        }
        else
        {
            rpr_alumni.Visible = false;
        }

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