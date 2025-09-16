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

public partial class testpay1 : System.Web.UI.Page
{
    //Payment pay = new Payment();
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

if (HttpContext.Current != null && HttpContext.Current.Request != null)
{
    string clientIp = HttpContext.Current.Request.UserHostAddress ?? "Unknown";

    // Check for the X-Forwarded-For header, often used by proxies
    if (!string.IsNullOrEmpty(HttpContext.Current.Request.Headers["X-Forwarded-For"]))
    {
        clientIp = HttpContext.Current.Request.Headers["X-Forwarded-For"].Split(',')[0];
    }
    
    HttpContext.Current.Response.Write("<br>Client IP: " + clientIp); // Display IP in browser
}

        var payload = new
        {
            mercid = "PRYRMISTEC",
            orderid = "ORD" + DateTime.Now.ToString("yyyyMMddHHmmss"),
            amount = "50.00",
            //order_date = DateTime.Now.ToString("yyyy-MM-ddTHH:mm:sszzz"),
            order_date = orderdate,
            currency = "356",
            ru = "https://periyarpharma.in/Returnurl.aspx",

            additional_info = new
            {
                additional_info1 = "Details1",
                additional_info2 = "Details2",
				additional_info3 = "Details3",
				additional_info4 = "Details4",
				additional_info5 = "NA",
				additional_info6 = "NA",
				additional_info7 = "NA"
            },
            itemcode = "DIRECT",
            device = new
            {
                init_channel = "internet",
                ip = "148.72.90.64",
                user_agent = "Mozilla/5.0 (Windows NT 10.0; WOW64; rv:51.0) Gecko / 20100101 Firefox / 51.0",

                //user_agent = "Mozilla/5.0",
                accept_header = "text/html"
            }
        };

        var headers = new Dictionary<string, object>()
        {
            { "clientid", "pryrmistec" }
        };

        var secretKey = "Cm06gLJo0MdNtEeUeFBwsoCGbyjc1Kqo";

        Jwk key = new Jwk(Encoding.UTF8.GetBytes(secretKey));
        var token = Jose.JWT.Encode(payload, key, JwsAlgorithm.HS256, headers);
        Response.Write("JTW: " + token);

        client.DefaultRequestHeaders.Add("Accept", "application/jose");

        HttpContent _Body = new StringContent(token);
        Response.Write("<br>token: " + token);

        _Body.Headers.ContentType = new MediaTypeHeaderValue("application/jose");

        var traceid = DateTime.Now.ToString("yyyyMMddHHmmssfff");
        var bdTimestamp = DateTime.Now.ToString("yyyyMMddHHmmss");
        Response.Write("<br>BD-Traceid: " + traceid);
        Response.Write("<br>BD-Timestamp: " + bdTimestamp);
        _Body.Headers.Add("BD-Traceid", traceid);
        _Body.Headers.Add("BD-Timestamp", bdTimestamp);

        var url = "https://api.billdesk.com/payments/ve1_2/orders/create" ;
        //var url = "https://pguat.billdesk.io/payments/ve1_2/orders/create?BD-Traceid="+ traceid+"&BD-Timestamp="+bdTimestamp;

        Response.Write("<br>Before client");
        var response = await client.PostAsync(url, _Body);
        Response.Write("<br>After client");
        Response.Write("<br>_Body" + _Body);
        Response.Write("<br>response" + response);

        string result = response.Content.ReadAsStringAsync().Result;

        var pgresponse = Jose.JWT.Decode(result, key, JwsAlgorithm.HS256);
        Response.Write("<br>PG Response encrypted: " + result);
        Response.Write("<br>PG Response: " + pgresponse);
        Console.WriteLine("PG Response encrypted: " + result);
        Console.WriteLine("PG Response: " + pgresponse);
        // if(!string.IsNullOrEmpty(pgresponse))
        // { 
        //     dynamic jsonObject = JsonConvert.DeserializeObject(pgresponse);
        //     var result1 = jsonObject;
        //     Response.Write("<br>PG Response: " + result1);

        //     var bdorderid = result1.bdorderid;
        //     var authorization = jsonObject["links"][1]["headers"].authorization;

        //     Session["bdorderid"] = bdorderid;
        //     Session["authorization"] = authorization;
        //     Response.Write("<br>bdorderid: " + Session["bdorderid"].ToString());
        //     Response.Write("<br>authorization: " + Session["authorization"].ToString());

        //     //Response.Redirect("Paytest.aspx");

        // }
    }
    
    protected async void btnPay_Click(object sender, EventArgs e)
    {
        Pay("BPR24013", "Online");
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