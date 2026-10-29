using System;

public partial class createTestData : System.Web.UI.Page
{
    protected void btnSeed_Click(object sender, EventArgs e)
    {
        try
        {
            statusLabel.Text = Server.HtmlEncode(TestDataSeeder.Seed());
        }
        catch (Exception ex)
        {
            statusLabel.Text = "Failed: " + Server.HtmlEncode(ex.Message);
        }
    }
}
