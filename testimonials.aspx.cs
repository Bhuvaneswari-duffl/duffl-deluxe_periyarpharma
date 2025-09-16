using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class testimonials : System.Web.UI.Page
{
    alumini alum = new alumini();
    
    protected void Page_Load(object sender, EventArgs e)
    {
        BindAlumniTestimonial();
    }

    public void BindAlumniTestimonial()
    {
        DataSet dsContent = new DataSet();
        dsContent = alum.ViewActiveAlumniTestimonials();
        rprTestimonial.Visible = false;
        if (dsContent.Tables.Count > 0 && dsContent.Tables[0].Rows.Count > 0)
        {
            rprTestimonial.Visible = true;
            rprTestimonial.DataSource = dsContent.Tables[0];
            rprTestimonial.DataBind();
          
        }
        else
        {
            // lblCheck.Text = "No Orders have been placed yet";
        }
    }
}