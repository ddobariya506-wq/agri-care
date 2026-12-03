using System;
using System.Data;
using System.IO;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class GalleryManagement : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || !string.Equals(Convert.ToString(Session["UserRole"]), "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("../Pages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                DbInit.Run();
                LoadGallery();
            }
        }

        private void LoadGallery()
        {
            DataTable dt = Db.Table("SELECT Id, Title, ImageUrl, Category, Status, CreatedAt FROM Gallery ORDER BY Id DESC");
            rptGallery.DataSource = dt;
            rptGallery.DataBind();
            lblEmpty.Visible = dt.Rows.Count == 0;
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            string title = txtTitle.Text.Trim();
            if (string.IsNullOrEmpty(title))
            {
                ShowMsg("Photo title is required.", false);
                return;
            }

            string imageUrl = txtImageUrl.Text.Trim();
            if (fuImage.HasFile)
            {
                string ext = Path.GetExtension(fuImage.FileName).ToLowerInvariant();
                if (ext != ".jpg" && ext != ".jpeg" && ext != ".png" && ext != ".webp" && ext != ".gif")
                {
                    ShowMsg("Only JPG, PNG, WEBP, or GIF images are allowed.", false);
                    return;
                }
                string folder = Server.MapPath("~/Uploads/gallery/");
                if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);
                string fileName = Guid.NewGuid().ToString("N") + ext;
                fuImage.SaveAs(Path.Combine(folder, fileName));
                imageUrl = "~/Uploads/gallery/" + fileName;
            }

            if (string.IsNullOrEmpty(imageUrl))
            {
                ShowMsg("Please upload an image file or paste an Image URL.", false);
                return;
            }

            Db.Exec("INSERT INTO Gallery(Title, ImageUrl, Category, Status) VALUES(@t,@u,@c,'Published')",
                Db.P("@t", title), Db.P("@u", imageUrl), Db.P("@c", ddlCategory.SelectedValue));

            txtTitle.Text = "";
            txtImageUrl.Text = "";
            ShowMsg("Photo added to gallery.", true);
            LoadGallery();
        }

        protected void rptGallery_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteItem")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                Db.Exec("DELETE FROM Gallery WHERE Id=@id", Db.P("@id", id));
                ShowMsg("Photo deleted.", true);
                LoadGallery();
            }
        }

        private void ShowMsg(string msg, bool ok)
        {
            lblMsg.Visible = true;
            lblMsg.Text = Server.HtmlEncode(msg);
            lblMsg.CssClass = ok ? "msg-ok" : "msg-err";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../Pages/Login.aspx");
        }
    }
}
