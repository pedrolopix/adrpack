namespace TicTacToePluginModule;

interface

uses
  System.Drawing,
  System.Collections,
  System.Windows.Forms,
  System.ComponentModel,
  RemObjects.Hydra;

type
  /// <summary>
  /// Summary description for TicTacToe.
  /// </summary>
  [Plugin, VisualPlugin]
  TicTacToe = public class(RemObjects.Hydra.VisualPlugin)
  {$REGION Plugin Designer generated fields}
  private
    groupBox1: System.Windows.Forms.GroupBox;
    button1: System.Windows.Forms.Button;
    button2: System.Windows.Forms.Button;
    button3: System.Windows.Forms.Button;
    button4: System.Windows.Forms.Button;
    button5: System.Windows.Forms.Button;
    button6: System.Windows.Forms.Button;
    button7: System.Windows.Forms.Button;
    button8: System.Windows.Forms.Button;
    button9: System.Windows.Forms.Button;
    components: System.ComponentModel.Container;
    method InitializeComponent;
  {$ENDREGION}
  private
    bFlag: Boolean;
		count: Integer;
    player1: String := ' X ';		  
    player2: String := ' O ';    
    method DoClick(sender: System.Object; e: System.EventArgs);
    method Check();    
    method DoCheck(player: String): Boolean; 
    method ClearGame();           
  protected
    method Dispose(aDisposing: boolean); override;
  public
    constructor;
  end;

implementation

{$REGION Construction and Disposition}
constructor TicTacToe;
begin
  //
  // Required for Windows Form Designer support
  //
  InitializeComponent();

  //
  // TODO: Add any constructor code after InitializeComponent call
  //
end;

method TicTacToe.Dispose(aDisposing: boolean);
begin
  if aDisposing then begin
    if assigned(components) then
      components.Dispose();

    //
    // TODO: Add custom disposition code here
    //
  end;
  inherited Dispose(aDisposing);
end;
{$ENDREGION}

{$REGION Plugin Designer generated code}
method TicTacToe.InitializeComponent;
begin
  self.button9 := new System.Windows.Forms.Button();
  self.button8 := new System.Windows.Forms.Button();
  self.button7 := new System.Windows.Forms.Button();
  self.button6 := new System.Windows.Forms.Button();
  self.button5 := new System.Windows.Forms.Button();
  self.button4 := new System.Windows.Forms.Button();
  self.button3 := new System.Windows.Forms.Button();
  self.button2 := new System.Windows.Forms.Button();
  self.button1 := new System.Windows.Forms.Button();
  self.groupBox1 := new System.Windows.Forms.GroupBox();
  self.groupBox1.SuspendLayout();
  self.SuspendLayout();
  // 
  // button9
  // 
  self.button9.Font := new System.Drawing.Font('Verdana', 8.25, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, (204 as System.Byte));
  self.button9.Location := new System.Drawing.Point(98, 111);
  self.button9.Name := 'button9';
  self.button9.Size := new System.Drawing.Size(40, 40);
  self.button9.TabIndex := 17;
  self.button9.Click += new System.EventHandler(@self.DoClick);
  // 
  // button8
  // 
  self.button8.Font := new System.Drawing.Font('Verdana', 8.25, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, (204 as System.Byte));
  self.button8.Location := new System.Drawing.Point(52, 111);
  self.button8.Name := 'button8';
  self.button8.Size := new System.Drawing.Size(40, 40);
  self.button8.TabIndex := 16;
  self.button8.Click += new System.EventHandler(@self.DoClick);
  // 
  // button7
  // 
  self.button7.Font := new System.Drawing.Font('Verdana', 8.25, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, (204 as System.Byte));
  self.button7.Location := new System.Drawing.Point(6, 111);
  self.button7.Name := 'button7';
  self.button7.Size := new System.Drawing.Size(40, 40);
  self.button7.TabIndex := 15;
  self.button7.Click += new System.EventHandler(@self.DoClick);
  // 
  // button6
  // 
  self.button6.Font := new System.Drawing.Font('Verdana', 8.25, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, (204 as System.Byte));
  self.button6.Location := new System.Drawing.Point(98, 65);
  self.button6.Name := 'button6';
  self.button6.Size := new System.Drawing.Size(40, 40);
  self.button6.TabIndex := 14;
  self.button6.Click += new System.EventHandler(@self.DoClick);
  // 
  // button5
  // 
  self.button5.Font := new System.Drawing.Font('Verdana', 8.25, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, (204 as System.Byte));
  self.button5.Location := new System.Drawing.Point(52, 65);
  self.button5.Name := 'button5';
  self.button5.Size := new System.Drawing.Size(40, 40);
  self.button5.TabIndex := 13;
  self.button5.Click += new System.EventHandler(@self.DoClick);
  // 
  // button4
  // 
  self.button4.Font := new System.Drawing.Font('Verdana', 8.25, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, (204 as System.Byte));
  self.button4.Location := new System.Drawing.Point(6, 65);
  self.button4.Name := 'button4';
  self.button4.Size := new System.Drawing.Size(40, 40);
  self.button4.TabIndex := 12;
  self.button4.Click += new System.EventHandler(@self.DoClick);
  // 
  // button3
  // 
  self.button3.Font := new System.Drawing.Font('Verdana', 8.25, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, (204 as System.Byte));
  self.button3.Location := new System.Drawing.Point(98, 19);
  self.button3.Name := 'button3';
  self.button3.Size := new System.Drawing.Size(40, 40);
  self.button3.TabIndex := 11;
  self.button3.Click += new System.EventHandler(@self.DoClick);
  // 
  // button2
  // 
  self.button2.Font := new System.Drawing.Font('Verdana', 8.25, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, (204 as System.Byte));
  self.button2.Location := new System.Drawing.Point(52, 19);
  self.button2.Name := 'button2';
  self.button2.Size := new System.Drawing.Size(40, 40);
  self.button2.TabIndex := 10;
  self.button2.Click += new System.EventHandler(@self.DoClick);
  // 
  // button1
  // 
  self.button1.Font := new System.Drawing.Font('Verdana', 8.25, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, (204 as System.Byte));
  self.button1.Location := new System.Drawing.Point(6, 19);
  self.button1.Name := 'button1';
  self.button1.Size := new System.Drawing.Size(40, 40);
  self.button1.TabIndex := 9;
  self.button1.Click += new System.EventHandler(@self.DoClick);
  // 
  // groupBox1
  // 
  self.groupBox1.Controls.Add(self.button2);
  self.groupBox1.Controls.Add(self.button1);
  self.groupBox1.Controls.Add(self.button3);
  self.groupBox1.Controls.Add(self.button4);
  self.groupBox1.Controls.Add(self.button5);
  self.groupBox1.Controls.Add(self.button9);
  self.groupBox1.Controls.Add(self.button6);
  self.groupBox1.Controls.Add(self.button8);
  self.groupBox1.Controls.Add(self.button7);
  self.groupBox1.Location := new System.Drawing.Point(3, 3);
  self.groupBox1.Name := 'groupBox1';
  self.groupBox1.Size := new System.Drawing.Size(145, 157);
  self.groupBox1.TabIndex := 22;
  self.groupBox1.TabStop := false;
  self.groupBox1.Text := 'Tic Tac Toe';
  // 
  // TicTacToe
  // 
  self.Actions.Clear();
  self.Controls.Add(self.groupBox1);
  self.Name := 'TicTacToe';
  self.Size := new System.Drawing.Size(151, 163);
  self.Toolbars.Clear();
  self.Toolbars.Add(new RemObjects.Hydra.Actions.MenuBar('Main Menu', nil));
  self.groupBox1.ResumeLayout(false);
  self.ResumeLayout(false);
end;
{$ENDREGION}

method TicTacToe.DoClick(sender: System.Object; e: System.EventArgs);
begin
    if(not bFlag) then begin
        (sender as Button).Text := player1;				
		(sender as Button).ForeColor := Color.Red;
    end else begin
		(sender as Button).Text := player2;				
		(sender as Button).ForeColor := Color.Blue;
    end;
   			
    bFlag := not bFlag;
	count := count + 1;
	check();
end;

method TicTacToe.Check();
begin
    if(not DoCheck(player1)) then begin
	    if(not DoCheck(player2)) then begin
		    if(count = 9) then begin
     		  MessageBox.Show('Match is draw!');
              ClearGame;
            end;         					
        end;     					
    end;     					
end;

method TicTacToe.DoCheck(player: String): Boolean; 
var res: Boolean;       
begin
    res := (
				(button1.Text = player) AND (button1.Text = button2.Text) AND (button3.Text = player) OR 
				(button1.Text = player) AND (button4.Text = player) AND (button7.Text = player) OR
				(button1.Text = player) AND (button5.Text = player) AND (button9.Text = player) OR
				(button2.Text = player) AND (button5.Text = player) AND (button8.Text = player) OR
				(button3.Text = player) AND (button6.Text = player) AND (button9.Text = player) OR
				(button4.Text = player) AND (button5.Text = player) AND (button6.Text = player) OR
				(button7.Text = player) AND (button8.Text = player) AND (button9.Text = player) OR
				(button3.Text = player) AND (button5.Text = player) AND (button7.Text = player)
			);
    if (res) then begin 
	    MessageBox.Show( player + ' is winner!');
		ClearGame;
    end;
    Exit(res);	    			
end;

method TicTacToe.ClearGame;
begin
    button1.Text := '';
	button2.Text := '';
	button3.Text := '';
	button4.Text := '';
	button5.Text := '';
	button6.Text := '';
	button7.Text := '';
	button8.Text := '';
	button9.Text := '';
	count := 0;
end;
end.