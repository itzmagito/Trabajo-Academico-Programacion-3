using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClinicaWeb.patient
{
    public partial class perfilPaciente : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["NombrePaciente"] == null)
            {
                //Response.Redirect("../../login.aspx");
            }
        }

        protected void IrInicio(object sender, EventArgs e)
        {
            Response.Redirect("dashboard.aspx");
        }
        protected void IrCitas(object sender, EventArgs e)
        {
            Response.Redirect("citas.aspx");
        }
        protected void IrHistorial(object sender, EventArgs e)
        {
            Response.Redirect("historial.aspx");
        }
        protected void IrMedicos(object sender, EventArgs e)
        {
            Response.Redirect("medicos.aspx");
        }
        protected void IrNotificaciones(object sender, EventArgs e)
        {
            Response.Redirect("notificaciones.aspx");
        }
    }
}