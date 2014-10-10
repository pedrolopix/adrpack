using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using RemObjects.SDK.Server;
using RemObjects.SDK.Helpers;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;
using System.IO;

namespace SessionTypes
{
	public class CustomSessionManager : RemObjects.SDK.Server.SessionManager, IDisposable
	{
		const string SESSION_SELECT = "SELECT * FROM Sessions WHERE [SessionID] = @SessionID";
		const string SESSION_INSERT = "INSERT INTO Sessions ([SessionID],[Created], [LastAccessed], [Data])	VALUES(@SessionID, @Created, @LastAccessed, @Data)";
		const string SESSION_UPDATE = "UPDATE Sessions SET [LastAccessed] = @LastAccessed, [Data] = @Data WHERE [SessionID] = @SessionID";
		const string SESSION_DELETE = "DELETE Sessions WHERE [SessionID] = @SessionID";
		const string SESSION_GETCOUNT = "SELECT count(*) FROM Sessions";
		const string SESSION_GETEXPIRED = "SELECT * FROM Sessions WHERE (GetDate() > DateAdd(second, @timeout, [LastAccessed]))";
		const string SESSION_ISTABLEEXISTS = "SELECT 1 as TableExists FROM sysobjects WHERE name = 'sessions'";
		const string SESSION_CREATETABLE = "CREATE TABLE [dbo].[Sessions] (" +
			"[SessionID] [char] (38) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL PRIMARY KEY," +
			"[Created] [datetime] NULL ,[LastAccessed] [datetime] NULL ," +
			"[Data] [IMAGE] NULL )";

		private string connectionString = "Integrated Security=SSPI;Initial Catalog=Northwind;Data Source=localhost;Workstation ID=localhost";			

		private SqlCommand SelectCommand = null;
		private SqlCommand InsertCommand = null;
		private SqlCommand UpdateCommand = null;
		private SqlCommand DeleteCommand = null;
		private SqlCommand GetExpiredCommand = null;
		
		private SqlConnection connection = null;

		private System.ComponentModel.Container components = null;

		public CustomSessionManager(System.ComponentModel.IContainer container)
		{
			container.Add(this);
			InitializeComponent();

		}

		public CustomSessionManager()
		{
			///
			/// Required for Windows.Forms Class Composition Designer support
			///
			InitializeComponent();

			//
			// TODO: Add any constructor code after InitializeComponent call
			//

			connection = new SqlConnection(connectionString);

			SelectCommand = new SqlCommand(SESSION_SELECT, connection);
			SelectCommand.Parameters.Add("@SessionID", SqlDbType.NChar, 38);			

			InsertCommand = new SqlCommand(SESSION_INSERT, connection);
			InsertCommand.Parameters.Add("@SessionID", SqlDbType.NChar, 38);
			InsertCommand.Parameters.Add("@Created", SqlDbType.DateTime);
			InsertCommand.Parameters.Add("@LastAccessed", SqlDbType.DateTime);
			InsertCommand.Parameters.Add("@Data", SqlDbType.Image);


			UpdateCommand = new SqlCommand(SESSION_UPDATE, connection);
			UpdateCommand.Parameters.Add("@SessionID", SqlDbType.NChar, 38);
			UpdateCommand.Parameters.Add("@LastAccessed", SqlDbType.DateTime);
			UpdateCommand.Parameters.Add("@Data", SqlDbType.Image);

			DeleteCommand = new SqlCommand(SESSION_DELETE, connection);
			DeleteCommand.Parameters.Add("@SessionID", SqlDbType.NChar, 38);

			GetExpiredCommand = new SqlCommand(SESSION_GETEXPIRED, connection);
			GetExpiredCommand.Parameters.Add("@timeout", SqlDbType.Int);
			
		}


		protected override void Dispose( bool disposing )
		{
			if( disposing )
			{
				if(components != null)
				{
					components.Dispose();
				}
			}
			base.Dispose( disposing );
		}


		#region Component Designer generated code

		private void InitializeComponent()
		{
			components = new System.ComponentModel.Container();

			
		}
		#endregion

		private int GetSessionCount()
		{
			if (connection.State == ConnectionState.Closed)	connection.Open();
			return Convert.ToInt32(new SqlCommand(SESSION_GETCOUNT, connection).ExecuteScalar());			
		}

		private ArrayList GetExpiredSessions()
		{
			ArrayList result = new ArrayList();


			string sessionID;
			GetExpiredCommand.Parameters["@timeout"].Value = this.Timeout;
			SqlDataReader rdr = GetExpiredCommand.ExecuteReader();
			try
			{
				while (rdr.Read())
				{
					sessionID = rdr["SessionID"].ToString();
					CustomSession session = new CustomSession(new System.Guid(rdr["SessionID"].ToString()));
					session.Created = Convert.ToDateTime(rdr["Created"]);
					session.LastAccessed = Convert.ToDateTime(rdr["LastAccessed"]);

					byte[] MyData= new byte[0];
					MyData = (byte[])rdr["Data"];
				
					MemoryStream stream = new MemoryStream();
					stream.Write(MyData, 0, MyData.GetUpperBound(0) + 1/*!!!*/);
					stream.Position = 0;
					session.LoadFromStream(stream);
					result.Add(session);

				}
			}
			finally
			{
				rdr.Close();
			}

			return result;
		}
		
		
		override protected ISession CreateNewSession(Guid aSessionID)
		{
			if (MaxSessions > 0 && SessionCount >= MaxSessions)
				throw new RemObjects.SDK.Exceptions.TooManySessionsException("A lot of sessions", true);


			CustomSession session = new CustomSession(aSessionID);
			session.Created = DateTime.Now;
			session.LastAccessed = session.Created;
			System.IO.Stream s = new System.IO.MemoryStream();
			session.SaveToStream(s);
			s.Position = 0;
			
			byte[] myData = new byte[s.Length];
			s.Read(myData, 0, Convert.ToInt32(s.Length));

			
			
			InsertCommand.Parameters["@SessionID"].Value = session.SessionID.ToString();
			InsertCommand.Parameters["@Created"].Value = session.Created;
			InsertCommand.Parameters["@LastAccessed"].Value = session.LastAccessed;
			InsertCommand.Parameters["@Data"].Value = myData;
			if (connection.State == ConnectionState.Closed) connection.Open();

			int res = InsertCommand.ExecuteNonQuery();

			TriggerOnSessionCreated(session);
			
			return session;
		}
		
		override public void ReleaseSession(ISession aSession)
		{
			if (aSession.Disposed)
			{
				DestroySession(aSession);
			}
			else
			{
				(aSession as CustomSession).LastAccessed = DateTime.Now;
				UpdateCommand.Parameters["@LastAccessed"].Value = aSession.LastAccessed;
				UpdateCommand.Parameters["@SessionID"].Value = aSession.SessionID.ToString();
				Stream stream = new MemoryStream();
				(aSession as CustomSession).SaveToStream(stream);
				stream.Position = 0;
			
				byte[] myData = new byte[stream.Length];
				stream.Read(myData, 0, Convert.ToInt32(stream.Length));
				UpdateCommand.Parameters["@Data"].Value = myData;
				UpdateCommand.ExecuteNonQuery();

			}
		}

		override protected int SessionCount 
		{ 
			get {return GetSessionCount(); } 
		}
    
		override public void ExpireSessions()
		{
      if (NeedDBUpdate()) return;

			ArrayList expired = GetExpiredSessions();
			if (expired != null)
			{
				for (int i = 0; i <= expired.Count - 1; i++)
				{
					TriggerOnSessionExpired(expired[i] as ISession);
					DestroySession((expired[i] as ISession).SessionID);
				}
			}
			return;
		}

		override public void DestroySession(Guid aSessionID)
		{
			DeleteCommand.Parameters["@SessionID"].Value = aSessionID.ToString();
			if (connection.State == ConnectionState.Closed) connection.Open();
			DeleteCommand.ExecuteNonQuery();

			base.DestroySession(aSessionID);
		}

		override protected ISession LocateExistingSession(Guid aSessionID)
		{
			ISession result = null;
			SelectCommand.Parameters["@SessionID"].Value = aSessionID.ToString();
			if (connection.State == ConnectionState.Closed) connection.Open();
			SqlDataReader rdr = SelectCommand.ExecuteReader();
			try
			{
				while (rdr.Read()) 
				{	
					result = new CustomSession(new System.Guid(rdr["SessionID"].ToString()));
					(result as CustomSession).Created = Convert.ToDateTime(rdr["Created"]);
					(result as CustomSession).LastAccessed = Convert.ToDateTime(rdr["LastAccessed"]);

					byte[] MyData= new byte[0];
					MyData = (byte[])rdr["Data"];
				
					MemoryStream stream = new MemoryStream();
					stream.Write(MyData, 0, MyData.GetUpperBound(0) + 1/*!!!*/);
					stream.Position = 0;
					(result as CustomSession).LoadFromStream(stream);
					break;
				}
			}
			finally
			{
				rdr.Close();
			}
			return result;
		}

		
		#region IDisposable Members

		void System.IDisposable.Dispose()
		{
			
		}

		#endregion

		public bool NeedDBUpdate()
		{
			if (connection.State == ConnectionState.Closed)	connection.Open();
			int res = Convert.ToInt32(new SqlCommand(SESSION_ISTABLEEXISTS, connection).ExecuteScalar());			
			return (res != 1); 
		}

		public void DoUpdate()
		{				
			if (connection.State == ConnectionState.Closed)	connection.Open();
			SqlCommand cmd = new SqlCommand();
			cmd.Connection = connection;
			cmd.CommandType = CommandType.Text;
			cmd.CommandText = SESSION_CREATETABLE;
			cmd.ExecuteNonQuery();
		}
	}


	public class CustomSession: ISession, IStreamableSession
	{
		private Hashtable fValues;
		private DateTime created;
		private DateTime lastAccessed;
		private Guid sessionID;
		private int timeout = 60 * 10;//10 minutes
		private bool disposed;


		public CustomSession(Guid aSessionID)
		{
			sessionID = aSessionID;
			fValues = new Hashtable();
		}
			

		#region ISession Members

		
		public Guid SessionID
		{
			get	{ return sessionID; }
		}
				
		public DateTime Created
		{
			get { return created; }
			set {created = value; }
		}

		public DateTime LastAccessed
		{
			get { return lastAccessed; }
			set	{lastAccessed = value;	}
		}

		public object this[string aName]
		{
			get
			{
				if (fValues == null) fValues = new Hashtable();
				return fValues[aName];
			}
			set
			{
				if (fValues == null) fValues = new Hashtable();
				fValues[aName] = value;
			}

		}

		public int Count
		{
			get
			{
				if (fValues == null) return 0;
				return fValues.Count;
			}
		}

		public int Timeout
		{
			get	{ return timeout; }
			set	{ timeout = value; }
		}
	
		public void Touch()
		{
			lastAccessed = DateTime.Now;
		}

		public bool Expired
		{
			get
			{
				TimeSpan ts = DateTime.Now - this.lastAccessed;
				return (ts.Seconds > timeout);
			}
		}
		
		public bool Disposed
		{
			get	{ return disposed; }
		}

		#endregion

		#region IDisposable Members

		public void Dispose()
		{
			disposed = true;
		}

		#endregion

		#region IStreamableSession Members
		public void LoadFromStream(System.IO.Stream aStream)
		{
			if (aStream.Length > 0)
			{
				object o;
				o = VariantHelpers.ReadVariantFromStream(aStream);
				int count;
				if (o is Int32) 
					count = (int)o; 
				else 
					if (o is Int16) 
					count = (short)o; 
				else 
					if (o is Int64) 
					count = (int)(uint)o; 
				else
					count = 0;
				if (fValues == null)
					fValues = new Hashtable();
				else
					fValues.Clear();
				for (int i = 0; i < count; i++)
				{
					object name = VariantHelpers.ReadVariantFromStream(aStream);
					object data = VariantHelpers.ReadVariantFromStream(aStream);          
					fValues.Add(name, data);
				}
			}
		}

		public void SaveToStream(System.IO.Stream aStream)
		{
			if (this.fValues != null)
			{
				VariantHelpers.WriteVariantToStream(fValues.Count, aStream);
				foreach (DictionaryEntry et in fValues)
				{
					VariantHelpers.WriteVariantToStream(et.Key, aStream);
					VariantHelpers.WriteVariantToStream(et.Value, aStream);
				}
			} 
			else 
			{
				VariantHelpers.WriteVariantToStream(0, aStream);
			}

		}

		#endregion
	}

}
