using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Drawing.Drawing2D;
using System.Drawing;
using System.Drawing.Imaging;

public partial class Captcha2 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string checkCode = createrandomstring(6);

        Font f = new Font("Comic Sans MS", 12, FontStyle.Regular);
        System.Drawing.Bitmap image = new System.Drawing.Bitmap(Convert.ToInt32(Math.Ceiling((decimal)(checkCode.Length * 14))), 24);
        Graphics g = Graphics.FromImage(image);
        g.Clear(Color.FromArgb(68,68,68));


        string captchastring = createrandomstring(6);
        Session.Add("captcha", captchastring);
        g.DrawString(captchastring, f, new SolidBrush(Color.FromArgb(223,193,108)), 2, 2);
        Response.ContentType = "image/jpeg";
        image.Save(Response.OutputStream, ImageFormat.Jpeg);

        g.Dispose();
        image.Dispose();
        f.Dispose();
    }

    public string createrandomstring(int codeCount)
    {
        string result = "";
        string str = "0,1,2,3,4,5,6,7,8,9,A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z";
        string[] Arr = str.Split(',');
        Random r = new Random();
        for (int i = 0; i < codeCount; i++)
        {

            int num = r.Next(0, Arr.Length);
            result += Arr[num];

        }


        return result;
    }
}