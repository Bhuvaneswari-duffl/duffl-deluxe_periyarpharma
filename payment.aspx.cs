using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Collections.Specialized;


public partial class payment : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // if (Session["PayApplnNo"] == null && Convert.ToString(Session["PayApplnNo"]) == "")
        // {
        //     //Response.Redirect("registration-login.aspx");
        // }
        // else
        // {
            // hdnmerchantID.Value = System.Configuration.ConfigurationManager.AppSettings["BillDeskMerchantID"];
            // hdnAppln.Value = "DPR24014";
            // hdbdorderid.Value = Session["bdorderid"].ToString();
            // hdauthorization.Value = Session["authorization"].ToString();
        // }

        if(!IsPostBack)
        {
          string url = Request.Url.AbsoluteUri;

          Uri uri = new Uri(url);

          NameValueCollection queryParameters = HttpUtility.ParseQueryString(uri.Query);

          string oid = queryParameters.Get("oid");
        string appln = queryParameters.Get("appln");
        string id = HttpUtility.UrlDecode(queryParameters.Get("id"));

        
            
            hdnmerchantID.Value = System.Configuration.ConfigurationManager.AppSettings["BillDeskMerchantID"];
            hdnAppln.Value = appln;
            hdauthorization.Value = id;
            hdbdorderid.Value = oid;


        }
        
    }
}