using System;
using System.Web;

namespace WebApplication2
{
    public class Global : HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {
            try { DbInit.Run(); }
            catch (Exception ex) { System.Diagnostics.Trace.TraceError("DbInit failed: " + ex); }
        }
    }
}
