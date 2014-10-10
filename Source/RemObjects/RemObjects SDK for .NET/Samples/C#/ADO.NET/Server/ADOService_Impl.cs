namespace ADOLibrary.Namespace {
    using System;
    using RemObjects.SDK;
    using RemObjects.SDK.Types;
    using RemObjects.SDK.Server;
    using RemObjects.SDK.Server.ClassFactories;
	using System.Collections;
	using System.Data;
	using System.Data.SqlClient;
	using System.Xml;
    
    [Service(Name="ADOService", InvokerClass=typeof(ADOService_Invoker))]
    [StandardClassFactory()]
    public class ADOService_Impl : RemObjects.SDK.Server.Service, IADOService {
	
        public ADOService_Impl() : 
                base() {
        }

		private void InitializeComponent()
		{

		}
	
        public virtual Binary QueryData(string SQL, int MaxRecords) {
			SqlConnection mySqlConnection = new System.Data.SqlClient.SqlConnection();
			mySqlConnection.ConnectionString = "user id=sa;data source=localhost;initial catalog=Northwind;Integrated Security=SSPI";

			SqlDataAdapter myAdapter = new SqlDataAdapter(SQL, mySqlConnection);
			
			DataSet myDataset = new DataSet("RemoteData");
			myDataset.Tables.Add("UserData");

			myAdapter.Fill(myDataset, 0, MaxRecords, "UserData");

			Binary myData = new Binary();
			myDataset.WriteXml(myData, XmlWriteMode.WriteSchema);
			//MyDataset.WriteXml("test.xml", XmlWriteMode.WriteSchema);

			return myData;
        }
    }
}
