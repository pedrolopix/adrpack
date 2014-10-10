Program TimeTrial;

Uses
     Forms,
     Form_Main In 'Form_Main.pas' {frm_MainWindow};

{$R *.RES}

Begin
     Application.Initialize;
     Application.CreateForm( Tfrm_MainWindow, frm_MainWindow );
     Application.Run;
End.

