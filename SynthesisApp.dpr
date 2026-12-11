program SynthesisApp;

uses
  Vcl.Forms,
  Main in 'Main.pas' {FormMain},
  Asur1 in 'Asur1.pas',
  Crank in 'Crank.pas',
  kinematicPair in 'kinematicPair.pas',
  MainOptions in 'MainOptions.pas',
  Mehanism in 'Mehanism.pas',
  ObjectEdit in 'ObjectEdit.pas',
  Asur2 in 'Asur2.pas',
  DGLUT in 'DGLUT.pas',
  GDIPAPI in 'GDIPAPI.pas',
  GDIPOBJ in 'GDIPOBJ.pas',
  GDIPUTIL in 'GDIPUTIL.pas',
  KinematicObjects in 'KinematicObjects.pas',
  Link in 'Link.pas',
  FloatSpin in 'FloatSpin.pas',
  Asur1_2 in 'Asur1_2.pas',
  Asur3 in 'Asur3.pas',
  Scheme1 in 'Scheme1.pas' {FormScheme1},
  Scheme2 in 'Scheme2.pas' {FormScheme2};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormMain, FormMain);
  Application.CreateForm(TFormScheme1, FormScheme1);
  Application.CreateForm(TFormScheme2, FormScheme2);
  Application.Run;
end.
