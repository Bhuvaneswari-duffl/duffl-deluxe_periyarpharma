using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;
using System.Data;
using System.Collections.Specialized;

public partial class Paytest : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {
        //Session["PayApplnNo"] = "BPR24007";
        //if (Session["PayApplnNo"] == null && Convert.ToString(Session["PayApplnNo"]) == "") 

        //{
        //    Response.Redirect("registration-login.aspx");
        //}
        //else
        //{
        //    hdnAppln.Value = Session["PayApplnNo"].ToString();
        //    hdbdorderid.Value = Session["bdorderid"].ToString();
        //    hdauthorization.Value = Session["authorization"].ToString();
        //    hdntraceid.Text = Session["Traceid"].ToString();
        //    hdntimestamp.Text = Session["Timestamp"].ToString();
        //    hdnencrypted.Text = Session["encrypted"].ToString();
        //    hdnpgresponse.Text = Session["pgresponse"].ToString();
        //}

        if (!IsPostBack)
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