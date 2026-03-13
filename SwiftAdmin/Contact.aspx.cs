using System;
using System.Web.UI;

namespace SwiftAdmin
{
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            pnlSuccess.Visible = true;
            txtContactName.Text  = string.Empty;
            txtContactEmail.Text = string.Empty;
            txtMessage.Text      = string.Empty;
        }
    }
}
