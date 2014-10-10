unit DelphiForNetPlugin;

interface

uses
  System.Drawing, System.Collections, System.ComponentModel,
  System.Windows.Forms, System.Data,
  RemObjects.Hydra, RemObjects.Hydra.Actions;

type
  [Plugin(Description='Encode/Decode plugin'), VisualPlugin]
  TEncodeDecode = class(RemObjects.Hydra.VisualPlugin)
  {$REGION 'Designer Managed Code'}
  strict private
    /// <summary>
    /// Required designer variable.
    /// </summary>
    Components: System.ComponentModel.Container;
    txtData: System.Windows.Forms.TextBox;
    btnEncryptDecrypt: System.Windows.Forms.Button;
    GroupBox1: System.Windows.Forms.GroupBox;
    btnReverse: System.Windows.Forms.Button;
    /// <summary>
    /// Required method for Designer support - do not modify
    /// the contents of this method with the code editor.
    /// </summary>
    procedure InitializeComponent;
    procedure btnEncryptDecrypt_Click(sender: System.Object; e: System.EventArgs);
    procedure btnReverse_Click(sender: System.Object; e: System.EventArgs);
  {$ENDREGION}
  strict protected
    /// <summary>
    /// Clean up any resources being used.
    /// </summary>
    procedure Dispose(Disposing: Boolean); override;
  private
    { Private Declarations }
  public
    constructor Create;
  end;

// The RuntimeRequired attribute prevents the Delphi linker from
// eliminating the controller class from the emitted assembly
[assembly: RuntimeRequired(typeof(TEncodeDecode))]

implementation

uses
  System.Globalization;

{$AUTOBOX ON}

{$REGION 'Windows Form Designer generated code'}
/// <summary>
/// Required method for Designer support -- do not modify
/// the contents of this method with the code editor.
/// </summary>
procedure TEncodeDecode.InitializeComponent;
begin
  Self.txtData := System.Windows.Forms.TextBox.Create;
  Self.btnEncryptDecrypt := System.Windows.Forms.Button.Create;
  Self.GroupBox1 := System.Windows.Forms.GroupBox.Create;
  Self.btnReverse := System.Windows.Forms.Button.Create;
  Self.GroupBox1.SuspendLayout;
  Self.SuspendLayout;
  // 
  // txtData
  // 
  Self.txtData.Font := System.Drawing.Font.Create('Verdana', 9.75, System.Drawing.FontStyle.Regular, 
      System.Drawing.GraphicsUnit.Point, (Byte(204)));
  Self.txtData.Location := System.Drawing.Point.Create(16, 24);
  Self.txtData.Multiline := True;
  Self.txtData.Name := 'txtData';
  Self.txtData.Size := System.Drawing.Size.Create(232, 80);
  Self.txtData.TabIndex := 0;
  Self.txtData.Text := 'RemObjects Hydra 3.0 is the next generation of the f' +
  'lexible plugin framework.';
  // 
  // btnEncryptDecrypt
  // 
  Self.btnEncryptDecrypt.Location := System.Drawing.Point.Create(256, 24);
  Self.btnEncryptDecrypt.Name := 'btnEncryptDecrypt';
  Self.btnEncryptDecrypt.Size := System.Drawing.Size.Create(104, 23);
  Self.btnEncryptDecrypt.TabIndex := 1;
  Self.btnEncryptDecrypt.Text := 'Encrypt/Decrypt';
  Include(Self.btnEncryptDecrypt.Click, Self.btnEncryptDecrypt_Click);
  // 
  // GroupBox1
  // 
  Self.GroupBox1.Controls.Add(Self.btnReverse);
  Self.GroupBox1.Controls.Add(Self.txtData);
  Self.GroupBox1.Controls.Add(Self.btnEncryptDecrypt);
  Self.GroupBox1.Location := System.Drawing.Point.Create(8, 8);
  Self.GroupBox1.Name := 'GroupBox1';
  Self.GroupBox1.Size := System.Drawing.Size.Create(376, 120);
  Self.GroupBox1.TabIndex := 2;
  Self.GroupBox1.TabStop := False;
  Self.GroupBox1.Text := 'Playing with text';
  // 
  // btnReverse
  // 
  Self.btnReverse.Location := System.Drawing.Point.Create(256, 56);
  Self.btnReverse.Name := 'btnReverse';
  Self.btnReverse.Size := System.Drawing.Size.Create(104, 23);
  Self.btnReverse.TabIndex := 3;
  Self.btnReverse.Text := 'Reverse';
  Include(Self.btnReverse.Click, Self.btnReverse_Click);
  // 
  // TEncodeDecode
  // 
  Self.Actions.Clear;
  Self.Controls.Add(Self.GroupBox1);
  Self.Name := 'TEncodeDecode';
  Self.Size := System.Drawing.Size.Create(400, 136);
  Self.Toolbars.Clear;
  Self.Toolbars.Add(RemObjects.Hydra.Actions.MenuBar.Create('Main Menu', nil));
  Self.GroupBox1.ResumeLayout(False);
  Self.ResumeLayout(False);
end;
{$ENDREGION}

{$REGION 'Construction & Destruction'}
constructor TEncodeDecode.Create;
begin
  inherited Create;
  //
  // Required for Windows Form Designer support
  //
  InitializeComponent;
  //
  // TODO: Add any constructor code after InitializeComponent call
  //
end;

procedure TEncodeDecode.btnReverse_Click(sender: System.Object; e: System.EventArgs);
var
  charArray: array of char;
  len: Integer;
  i: integer;
begin
  len := txtData.Text.Length;
  SetLength(charArray, len);
  for i := 0 to len - 1 do
    charArray[i] := txtData.Text.Chars[len - 1 - i];
  txtData.Text := System.String.Create(charArray);
end;

procedure TEncodeDecode.btnEncryptDecrypt_Click(sender: System.Object; e: System.EventArgs);
var
  charArray: array of char;
  i: integer;
begin
    charArray := txtData.Text.ToCharArray();
    for i := 0 to txtData.Text.Length - 1 do
        charArray[i] := Convert.ToChar(Convert.ToInt32(charArray[i]) xor 3);
    txtData.Text := System.String.Create(charArray);
end;

procedure TEncodeDecode.Dispose(Disposing: Boolean);
begin
  if Disposing then
  begin
    if Components <> nil then
      Components.Dispose();
  end;
  inherited Dispose(Disposing);
end;
{$ENDREGION}

end.
