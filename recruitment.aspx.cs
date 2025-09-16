using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class recuritment_list : System.Web.UI.Page
{
    recuritment recur = new recuritment();
    
    protected void Page_Load(object sender, EventArgs e)
    {
        BindRecruitment();
    }

    public void BindRecruitment()
    {
       DataSet dsContent = new DataSet();
    dsContent = recur.ViewActiveRecuritment();
    
    // Hide the "No Records" div by default
    norecord.Visible = false;
    rprRecuritment.Visible = false;

    if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
    {
        rprRecuritment.Visible = true;
        rprRecuritment.DataSource = dsContent.Tables[0];
        rprRecuritment.DataBind();
    }
    else
    {   
        // Show "No Records" message if there is no data
        norecord.Visible = true;
    }
    }
}