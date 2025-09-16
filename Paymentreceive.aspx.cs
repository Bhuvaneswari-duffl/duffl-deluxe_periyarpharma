using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Newtonsoft.Json.Linq;

public partial class Paymentreceive : System.Web.UI.Page
{
    string strPGResponse;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string s = Request.Form["msg"];
            Response.Write("ResponseMsg:" + s);
        }
    }
}