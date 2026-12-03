using System.Data;
using System.Data.SqlClient;

namespace Accesso_Dati_MVC.Controllers
{
    // abstract davanti a una classe indica che non può essere istanziata direttamente.
    // Può solo essere usata come classe base da cui altre classi ereditano.
    public abstract class BaseController
    {
        private string _connectionstring = System.Configuration.ConfigurationManager.AppSettings["connection"];
        protected SqlConnection _connection;
        protected SqlCommand _command;
        protected SqlDataReader _reader;

        protected void connetti()
        {
            _connection = new SqlConnection(_connectionstring);
            _connection.Open();
            _command = new SqlCommand();
            _command.Connection = _connection;
            _command.CommandType = CommandType.Text;
        }

        protected void disconnetti()
        {
            _command.Dispose();
            _connection.Close();
            _connection.Dispose();
        }
    }
}
