using System;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;

namespace WebApplication2
{
    public static class Auth
    {
        public static bool IsLoggedIn
        {
            get { return HttpContext.Current.Session["UserId"] != null; }
        }

        public static bool IsAdmin
        {
            get { return IsLoggedIn && Convert.ToString(HttpContext.Current.Session["Role"]) == "Admin"; }
        }

        public static int UserId
        {
            get { return Convert.ToInt32(HttpContext.Current.Session["UserId"]); }
        }

        public static void RequireLogin(Page p)
        {
            if (!IsLoggedIn) p.Response.Redirect("~/Pages/Login.aspx");
        }

        public static void RequireAdmin(Page p)
        {
            if (!IsAdmin) p.Response.Redirect("~/Pages/Login.aspx");
        }

        public static string Hash(string password)
        {
            byte[] salt = new byte[16];
            using (var rng = new RNGCryptoServiceProvider()) rng.GetBytes(salt);
            using (var kdf = new Rfc2898DeriveBytes(password, salt, 10000))
                return Convert.ToBase64String(salt) + "." + Convert.ToBase64String(kdf.GetBytes(32));
        }

        public static bool Verify(string password, string stored)
        {
            if (string.IsNullOrEmpty(stored)) return false;
            string[] parts = stored.Split('.');
            if (parts.Length != 2) return false;
            byte[] salt = Convert.FromBase64String(parts[0]);
            using (var kdf = new Rfc2898DeriveBytes(password, salt, 10000))
                return Convert.ToBase64String(kdf.GetBytes(32)) == parts[1];
        }
    }
}
