
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using Newtonsoft.Json;
using Jose;
using System.Net;
using System.IO;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading.Tasks;

public partial class testpay : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    public async void Pay(string ApplnNo,string paymode)
    {
        var handler = GetProxySetting("");

        HttpClient client = new HttpClient(handler);

        System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12;
        TimeZoneInfo southPole = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
        // an UTC DateTime    
        var now = TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, southPole);
        // DateTime with offset
        DateTimeOffset dateAndOffset = new DateTimeOffset(now, southPole.GetUtcOffset(now));
        var orderdate = dateAndOffset.ToString("yyyy-MM-ddTHH:mm:sszzz");

        var payload = new
        {

            mercid = System.Configuration.ConfigurationManager.AppSettings["BillDeskMerchantID"],

            orderid = "ORD" + now.ToString("yyyyMMddHHmmss"),
            amount = "50.00",
            order_date = orderdate,
            currency = "356",
            ru = "https://periyarpharma.in/Returnurl.aspx",
            additional_info = new
            {
                additional_info1 = "Details1",
                additional_info2 = "Details2",
                additional_info3 = "Details3",
                additional_info4 = "NA",
                additional_info5 = "NA",
                additional_info6 = "NA",
                additional_info7 = "NA"
            },
            itemcode = "DIRECT",
            device = new
            {
                init_channel = "internet",
                ip = "148.72.90.64",
                user_agent = "Mozilla/5.0",
                accept_header = "text/html"

            }
        };

        var headers = new Dictionary<string, object>()
      {
            { "clientid", System.Configuration.ConfigurationManager.AppSettings["BillDeskClientID"] }
      };

        var secretKey = System.Configuration.ConfigurationManager.AppSettings["BillDeskSecretKey"];

        Jwk key = new Jwk(Encoding.UTF8.GetBytes(secretKey));
        var token = Jose.JWT.Encode(payload, key, JwsAlgorithm.HS256, headers);
        //return token;
        Response.Write("JTW: " + token);

  
        client.DefaultRequestHeaders.Add("Accept", "application/jose");

        HttpContent _Body = new StringContent(token);
        Response.Write("<br>token: " + token);
        _Body.Headers.ContentType = new MediaTypeHeaderValue("application/jose");

        var traceid = DateTime.Now.ToString("yyyyMMddHHmmssfff");
        var bdTimestamp = DateTime.Now.ToString("yyyyMMddHHmmss");
        Response.Write("<br>BD-Traceid: " + traceid);
        Response.Write("<br>BD-Timestamp: " + bdTimestamp);
        Session["Traceid"] = traceid;
        Session["Timestamp"] = bdTimestamp;

        _Body.Headers.Add("BD-Traceid", traceid);
        _Body.Headers.Add("BD-Timestamp", bdTimestamp);

        //var url = "https://pguat.billdesk.io/payments/ve1_2/orders/create";
        var url = "https://api.billdesk.com/payments/ve1_2/orders/create";

        Response.Write("<br>Before client");
        var response = await client.PostAsync(url, _Body);
        Response.Write("<br>After client");
        Response.Write("<br>_Body" + _Body);
        Response.Write("<br>response" + response);
        

	    string result = response.Content.ReadAsStringAsync().Result;

	    var pgresponse = Jose.JWT.Decode(result, key, JwsAlgorithm.HS256);
        Response.Write("<br>PG Response encrypted: " + result);
        Session["encrypted"] = result;
        Response.Write("<br>PG Response: " + pgresponse);
        Session["pgresponse"] = pgresponse;
        if (!string.IsNullOrEmpty(pgresponse))
        { 
            dynamic jsonObject = JsonConvert.DeserializeObject(pgresponse);
            var result1 = jsonObject;
            var bdorderid = result1.bdorderid;
            var authorization = jsonObject["links"][1]["headers"].authorization;

            Session["bdorderid"] = bdorderid;
            Session["authorization"] = authorization;
            Response.Write("<br>bdorderid: " + Session["bdorderid"].ToString());
            Response.Write("<br>authorization: " + Session["authorization"].ToString());
            Session["PayApplnNo"] = "DPR24014";

            string stauthorisation = authorization;
            string stbdorderid = bdorderid;
            string stApplnNon = "DPR24014";

            Response.Redirect("Payment.aspx?id="+ stauthorisation + "&oid=" + stbdorderid+ "&appln=" + stApplnNon);
         }
    }
    
    protected async void btnPay_Click(object sender, EventArgs e)
    {
        Pay("DPR24014", "Online");
        //Pay();
    }


    public static HttpClientHandler GetProxySetting(string proxyUrl)
    {
        if (proxyUrl != "")
        {
            WebProxy proxy = new WebProxy
            {
                Address = new Uri(proxyUrl)
            };

            HttpClientHandler handler = new HttpClientHandler()
            {
                Proxy = proxy
            };

            return handler;
        }
        else
        {

            HttpClientHandler handler = new HttpClientHandler();

            return handler;
        }
    }

}