using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class index_Event_integration : System.Web.UI.Page
{

    MediaAlbum MA = new MediaAlbum();
    protected void Page_Load(object sender, EventArgs e)
    {

        try
        {
            if (!IsPostBack)
            {
                DateTime TodayDate = Utility.IndianTime;
                DataTable dt = MA.ViewAllEventImageDetByCurrentDate(TodayDate.ToString("yyyy-MM-dd"));
                DataView dv = dt.DefaultView;

                //dv.Sort = "AlbumDate DESC";
                rptAlbums.DataSource = dt;
                rptAlbums.DataBind();
            }
        }
        catch (Exception ex)
        {

        }
    }


    public string BindURL(string image, string id)
    {
        string url = string.Empty;
        string baseVirtualPath = System.Configuration.ConfigurationManager.AppSettings["EventImage"];
        url = baseVirtualPath + "/" + id + "/" + image;


        return url;
    }


    protected string GetFancyCaption(object mediaName)
    {
        string media = mediaName != null ? mediaName.ToString() : "";
        //string pub = (publicationTitle == DBNull.Value || publicationTitle == null) ? "" : publicationTitle.ToString();
        string pub = "";
        if (!string.IsNullOrEmpty(pub))
            return string.Format("{0}<br>----------------<br>{1}", "", media);
        else
            return media; // Only album title if no publication
    }



    protected void rptAlbums_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            string albumId = DataBinder.Eval(e.Item.DataItem, "Sno").ToString();
            DataTable allImages = MA.ViewEventDetByID(Convert.ToInt32(albumId));
            if (allImages != null && allImages.Rows.Count > 0)
            {
                // ✅ Get main image row (AlbumThumbnail = true)
                var mainImageRow = allImages.AsEnumerable()
                    .FirstOrDefault(row => row.Field<bool>("AlbumThumnailImageStatus") == true);

                // Get the ID of the main image to skip
                int mainImageId = mainImageRow != null ? mainImageRow.Field<int>("ImageID") : -1;

                // ✅ Filter: exclude the main image by ID
                var filtered = allImages.AsEnumerable()
                    .Where(row => row.Field<int>("ImageID") != mainImageId);

                Repeater rptNested = (Repeater)e.Item.FindControl("rptLightboxImages");
                rptNested.DataSource = filtered.Any() ? filtered.CopyToDataTable() : null;
                rptNested.DataBind();
            }
        }
    }


}