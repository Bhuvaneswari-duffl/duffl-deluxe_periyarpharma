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
        Font f = new Font("Lucida Fax", 16, FontStyle.Bold);
        Bitmap b = new Bitmap(135, 36);
        Graphics g = Graphics.FromImage(b);
        g.Clear(Color.FromArgb(68,68,68));


        string captchastring = createrandomstring();
        Session.Add("captcha", captchastring);
        g.DrawString(captchastring, f,
new SolidBrush(Color.FromArgb(223, 193, 108)), 20, 10);
        Response.ContentType = "image/jpeg";
        b.Save(Response.OutputStream, ImageFormat.Jpeg);

        g.Dispose();
        b.Dispose();
        f.Dispose();
    }

    public string createrandomstring()
    {
        string result = "";
        string str = "1,2,3,4,5,6,7,8,9,0,A,B,C,D,E,F,G,H,b,c,d,e,f,g,h,i,j,k,I,J,K,L,M,N,O,P,Q,R,S,T,W,X,Y,Z,a,l,m,n,o,p,q,r,s,t,u,v,w,x,y,z";
        string[] Arr = str.Split(',');
        Random r = new Random();
        for (int i = 0; i < 6; i++)
        {

            int num = r.Next(0, Arr.Length);
            result += Arr[num];

        }


        return result;
    }
}