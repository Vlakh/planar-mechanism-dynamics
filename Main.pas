unit Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Tabs, Vcl.ComCtrls, Vcl.ExtCtrls,
  Vcl.StdCtrls, Math, Scheme, Scheme1, Scheme2,

  MainOptions, OpenGL, DGLUT, ObjectEdit, OleCtrls,
  GDIPAPI, GDIPOBJ, Mehanism, Crank,Asur1,Asur1_2,Asur2, Asur3, Link,  KinematicPair,
  kinematicObjects, Vcl.TabNotBk, Vcl.Samples.Spin, FloatSpin, Vcl.ImgList,
  VclTee.TeeGDIPlus, VCLTee.TeEngine, VCLTee.TeeFunci, VCLTee.Series,
  VCLTee.TeeProcs, VCLTee.Chart, Vcl.Buttons, Vcl.Grids;

type
  TFormMain = class(TForm)
    Timer: TTimer;
    PlayImages: TImageList;
    Panel1: TPanel;
    TabNoteMain: TTabbedNotebook;
    DrawBox: TPaintBox;
    PSynthesis: TPanel;
    LabelL1: TLabel;
    LabelL2: TLabel;
    LabelL4: TLabel;
    Labelb: TLabel;
    Labelalfa: TLabel;
    LabeDiff: TLabel;
    PanelGraph: TPanel;
    GraphSyn: TChart;
    Series1: TFastLineSeries;
    TeeFunction1: TAddTeeFunction;
    Series2: TFastLineSeries;
    TeeFunction2: TAddTeeFunction;
    BtnNext: TBitBtn;
    BtnBack: TBitBtn;
    PanelParamsClient: TPanel;
    PanelParamsTop: TPanel;
    GroupBox1: TGroupBox;
    CBoxPoints: TComboBox;
    GroupBox3: TGroupBox;
    CBoxParams: TComboBox;
    ChartPoint: TChart;
    Series3: TFastLineSeries;
    TeeFunction3: TAverageTeeFunction;
    Series4: TFastLineSeries;
    TeeFunction4: TAverageTeeFunction;
    SGridPointParams: TStringGrid;
    Panel2: TPanel;
    GroupBox4: TGroupBox;
    CBoxLinks: TComboBox;
    GroupBox5: TGroupBox;
    CBoxlinksParams: TComboBox;
    PanelLinks: TPanel;
    ChartLinks: TChart;
    FastLineSeries1: TFastLineSeries;
    AverageTeeFunction1: TAverageTeeFunction;
    FastLineSeries2: TFastLineSeries;
    AverageTeeFunction2: TAverageTeeFunction;
    SGridlinks: TStringGrid;
    LabelL: TLabel;
    TabControl: TTabControl;
    NotePages: TNotebook;
    GroupBox2: TGroupBox;
    LOrange: TLabel;
    LGreen: TLabel;
    TreeObjects: TTreeView;
    GroupBoxStep: TGroupBox;
    CBoxFi: TComboBox;
    PlayPause: TButton;
    ButtonZG: TButton;
    GroupBoxSpeed: TGroupBox;
    Speed: TTrackBar;
    GroupBox7: TGroupBox;
    LabelScale: TLabel;
    ButtonScale: TButton;
    ButtonONScreen: TButton;
    GroupBoxGraph: TGroupBox;
    CBoxDimensions: TCheckBox;
    GroupBoxFormat: TGroupBox;
    CBoxFormat: TComboBox;
    Button1: TButton;
    GBoxSynthesis: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    EdW: TFloatSpinEdit;
    EdH: TFloatSpinEdit;
    EdS: TFloatSpinEdit;
    EdL: TFloatSpinEdit;
    GroupBox6: TGroupBox;
    Rb4Links: TRadioButton;
    RbСoulisse: TRadioButton;
    GroupBox8: TGroupBox;
    Label8: TLabel;
    Label7: TLabel;
    Label3: TLabel;
    EdLcrank: TFloatSpinEdit;
    EdAsL: TFloatSpinEdit;
    EdLa: TFloatSpinEdit;
    GroupBox9: TGroupBox;
    Label6: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    EdMcrank: TFloatSpinEdit;
    EdMAB: TFloatSpinEdit;
    EdM1: TFloatSpinEdit;
    EdM2: TFloatSpinEdit;
    EdM3: TFloatSpinEdit;
    EdM4: TFloatSpinEdit;
    GroupBox10: TGroupBox;
    EdLsCrank: TFloatSpinEdit;
    Label15: TLabel;
    Label16: TLabel;
    EdLsAB: TFloatSpinEdit;
    Label17: TLabel;
    EdLs1: TFloatSpinEdit;
    Label18: TLabel;
    EdLs2: TFloatSpinEdit;
    Label19: TLabel;
    FloatSpinEdit5: TFloatSpinEdit;
    Label20: TLabel;
    EdLs4: TFloatSpinEdit;
    GroupBox12: TGroupBox;
    Label14: TLabel;
    Edn: TFloatSpinEdit;
    ChartF: TChart;
    EdLs3: TFloatSpinEdit;
    Panel3: TPanel;
    Label21: TLabel;
    EdF: TFloatSpinEdit;
    Series5: TFastLineSeries;
    TeeFunction5: TAddTeeFunction;
    Label22: TLabel;
    EdLCut: TFloatSpinEdit;
    GroupBox11: TGroupBox;
    CBoxCenters: TComboBox;
    CBoxMass: TCheckBox;
    Label23: TLabel;
    Edm5: TFloatSpinEdit;
    ChartReaction: TChart;
    SGridReaction: TStringGrid;
    Panel4: TPanel;
    Series6: TFastLineSeries;
    TeeFunction6: TAddTeeFunction;
    GroupBox13: TGroupBox;
    CBoxReaction: TComboBox;
    Panel5: TPanel;
    Label24: TLabel;
    BTNScheme1: TButton;
    BTNScheme2: TButton;
    procedure TimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure PlayPauseClick(Sender: TObject);
    procedure ButtonZGClick(Sender: TObject);
    procedure CBoxFiChange(Sender: TObject);
    procedure CBoxDimensionsClick(Sender: TObject);
    procedure EdWExit(Sender: TObject);
    procedure EdHExit(Sender: TObject);
    procedure EdSExit(Sender: TObject);
    procedure EdLExit(Sender: TObject);
    procedure DrawBoxMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure DrawBoxMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure DrawBoxMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure FormMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure ButtonONScreenClick(Sender: TObject);
    procedure CBoxFormatChange(Sender: TObject);
    procedure TabNoteMainChange(Sender: TObject; NewTab: Integer;
      var AllowChange: Boolean);
    procedure FormResize(Sender: TObject);
    procedure CBoxPointsChange(Sender: TObject);
    procedure CBoxParamsChange(Sender: TObject);
    procedure BtnNextClick(Sender: TObject);
    procedure BtnBackClick(Sender: TObject);
    procedure TreeObjectsChange(Sender: TObject; Node: TTreeNode);
    procedure CBoxLinksChange(Sender: TObject);
    procedure CBoxlinksParamsChange(Sender: TObject);
    procedure Rb4LinksMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Rb4LinksClick(Sender: TObject);
    procedure RbСoulisseClick(Sender: TObject);
    procedure EdLcrankExit(Sender: TObject);
    procedure EdAsLExit(Sender: TObject);
    procedure EdLaExit(Sender: TObject);
    procedure TabControlChange(Sender: TObject);
    procedure EdLCutExit(Sender: TObject);
    procedure EdFExit(Sender: TObject);
    procedure EdLsCrankExit(Sender: TObject);
    procedure EdLsABExit(Sender: TObject);
    procedure EdLs1Exit(Sender: TObject);
    procedure EdLs2Exit(Sender: TObject);
    procedure EdLs3Exit(Sender: TObject);
    procedure EdLs4Exit(Sender: TObject);
    procedure EdMcrankExit(Sender: TObject);
    procedure EdMABExit(Sender: TObject);
    procedure EdM1Exit(Sender: TObject);
    procedure EdM2Exit(Sender: TObject);
    procedure EdM3Exit(Sender: TObject);
    procedure EdM4Exit(Sender: TObject);
    procedure EdnExit(Sender: TObject);
    procedure CBoxMassClick(Sender: TObject);
    procedure Edm5Exit(Sender: TObject);
    procedure CBoxCentersChange(Sender: TObject);
    procedure CBoxReactionChange(Sender: TObject);
    procedure BTNScheme1Click(Sender: TObject);
    procedure BTNScheme2Click(Sender: TObject);
  private
    { Private declarations }
  public
    procedure GraphPoint;
    procedure GraphCenters;
    procedure GraphPairs;
    procedure Graphlink;
    Procedure GraphS;
    procedure FindCutPoint;
    procedure GraphForces;
    procedure Graphics;
    { Public declarations }
  end;

var
  FormMain: TFormMain;
  bm: TBitmap;
  cv: TCanvas;

implementation

{$R *.dfm}
procedure  TFormMain.GraphCenters;
var i : integer;
begin
  if CBoxParams.ItemIndex = 0 then
  begin
    ChartPoint.Series[0].Clear;
    SgridPointParams.Cells[0,0] := 'поз.';
    SgridPointParams.Cells[1,0] := 'X (м)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    case CBoxPoints.ItemIndex of
      0 : ChartPoint.Title.Caption := 'Графік зміни координати Х центру масс кривошипу';
      1 : ChartPoint.Title.Caption := 'Графік зміни координати Х центру масс шатуна АВ';
      2 : ChartPoint.Title.Caption := 'Графік зміни координати Х центру масс коромисла ВС';
      3 : ChartPoint.Title.Caption := 'Графік зміни координати Х центру масс коромисла СD';
      4 : ChartPoint.Title.Caption := 'Графік зміни координати Х центру масс шатуна BE';
      5 : ChartPoint.Title.Caption := 'Графік зміни координати Х центру масс коромисла EF';
      6 : ChartPoint.Title.Caption := 'Графік зміни координати Х центру масс шатуна DG';
      7 : ChartPoint.Title.Caption := 'Графік зміни координати Х центру масс коромисла GH';
      8 : ChartPoint.Title.Caption := 'Графік зміни координати Х центру масс коромисла GI';
      9 : ChartPoint.Title.Caption := 'Графік зміни координати Х центру масс коромисла EJ';
    end;
    for I := 0 to 359 do
    begin
      ChartPoint.Series[0].AddXY(i, TkinematicPair(CenterPoints.Objects[CBoxPoints.ItemIndex]).X[i]);
      SGridpointParams.Cells[0,i+1] := inttostr(i);
      SGridpointParams.Cells[1,i+1] := floattostr(TkinematicPair(CenterPoints.Objects[CBoxPoints.ItemIndex]).X[i]);
    end;
  end;
  if CBoxParams.ItemIndex = 1 then
  begin
    ChartPoint.Series[0].Clear;
    SgridPointParams.Cells[0,0] := 'поз.';
    SgridPointParams.Cells[1,0] := 'Y (м)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    case CBoxPoints.ItemIndex of
      0 : ChartPoint.Title.Caption := 'Графік зміни координати Y центру масс кривошипу';
      1 : ChartPoint.Title.Caption := 'Графік зміни координати Y центру масс шатуна АВ';
      2 : ChartPoint.Title.Caption := 'Графік зміни координати Y центру масс коромисла ВС';
      3 : ChartPoint.Title.Caption := 'Графік зміни координати Y центру масс коромисла СD';
      4 : ChartPoint.Title.Caption := 'Графік зміни координати Y центру масс шатуна BE';
      5 : ChartPoint.Title.Caption := 'Графік зміни координати Y центру масс коромисла EF';
      6 : ChartPoint.Title.Caption := 'Графік зміни координати Y центру масс шатуна DG';
      7 : ChartPoint.Title.Caption := 'Графік зміни координати Y центру масс коромисла GH';
      8 : ChartPoint.Title.Caption := 'Графік зміни координати Y центру масс коромисла GI';
      9 : ChartPoint.Title.Caption := 'Графік зміни координати Y центру масс коромисла EJ';
    end;
    for I := 0 to 359 do
    begin
      ChartPoint.Series[0].AddXY(i, TkinematicPair(CenterPoints.Objects[CBoxPoints.ItemIndex]).Y[i]);
      SGridpointParams.Cells[0,i+1] := inttostr(i);
      SGridpointParams.Cells[1,i+1] := floattostr(TkinematicPair(CenterPoints.Objects[CBoxPoints.ItemIndex]).Y[i]);
    end;
  end;
  if CBoxParams.ItemIndex = 2 then
  begin
    ChartPoint.Series[0].Clear;
    SgridPointParams.Cells[0,0] := 'поз.';
    SgridPointParams.Cells[1,0] := 'V (м/c)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    case CBoxPoints.ItemIndex of
      0 : ChartPoint.Title.Caption := 'Графік зміни швидкості кінематичної пари А';
      1 : ChartPoint.Title.Caption := 'Графік зміни швидкості кінематичної пари B';
      2 : ChartPoint.Title.Caption := 'Графік зміни швидкості кінематичної пари D';
      3 : ChartPoint.Title.Caption := 'Графік зміни швидкості кінематичної пари E';
      4 : ChartPoint.Title.Caption := 'Графік зміни швидкості кінематичної пари G';
      5 : ChartPoint.Title.Caption := 'Графік зміни швидкості лівого повзуна';
      6 : ChartPoint.Title.Caption := 'Графік зміни швидкості правого повзуна';
    end;
    for I := 0 to 359 do
    begin
      ChartPoint.Series[0].AddXY(i, TkinematicPair(CenterPoints.Objects[CBoxPoints.ItemIndex]).V[i]);
      SGridpointParams.Cells[0,i+1] := inttostr(i);
      SGridpointParams.Cells[1,i+1] := floattostr(TkinematicPair(CenterPoints.Objects[CBoxPoints.ItemIndex]).V[i]);
    end;
  end;
  if CBoxParams.ItemIndex = 3 then
  begin
    ChartPoint.Series[0].Clear;
    SgridPointParams.Cells[0,0] := 'поз.';
    SgridPointParams.Cells[1,0] := 'a (м/c^2)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    case CBoxPoints.ItemIndex of
      0 : ChartPoint.Title.Caption := 'Графік зміни прискорення кінематичної пари А';
      1 : ChartPoint.Title.Caption := 'Графік зміни прискорення кінематичної пари B';
      2 : ChartPoint.Title.Caption := 'Графік зміни прискорення кінематичної пари D';
      3 : ChartPoint.Title.Caption := 'Графік зміни прискорення кінематичної пари E';
      4 : ChartPoint.Title.Caption := 'Графік зміни прискорення кінематичної пари G';
      5 : ChartPoint.Title.Caption := 'Графік зміни прискорення лівого повзуна';
      6 : ChartPoint.Title.Caption := 'Графік зміни прискорення правого повзуна';
    end;
    for I := 0 to 359 do
    begin
      ChartPoint.Series[0].AddXY(i, TkinematicPair(CenterPoints.Objects[CBoxPoints.ItemIndex]).a[i]);
      SGridpointParams.Cells[0,i+1] := inttostr(i);
      SGridpointParams.Cells[1,i+1] := floattostr(TkinematicPair(CenterPoints.Objects[CBoxPoints.ItemIndex]).a[i]);
    end;
  end;
end;


procedure  TFormMain.GraphPairs;
var i : integer;
begin
  if CBoxParams.ItemIndex = 0 then
  begin
    ChartPoint.Series[0].Clear;
    SgridPointParams.Cells[0,0] := 'поз.';
    SgridPointParams.Cells[1,0] := 'X (м)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    case CBoxPoints.ItemIndex of
      0 : ChartPoint.Title.Caption := 'Графік зміни координати Х кінематичної пари А';
      1 : ChartPoint.Title.Caption := 'Графік зміни координати Х кінематичної пари B';
      2 : ChartPoint.Title.Caption := 'Графік зміни координати Х кінематичної пари D';
      3 : ChartPoint.Title.Caption := 'Графік зміни координати Х кінематичної пари E';
      4 : ChartPoint.Title.Caption := 'Графік зміни координати Х кінематичної пари G';
      5 : ChartPoint.Title.Caption := 'Графік зміни координати Х лівого повзуна';
      6 : ChartPoint.Title.Caption := 'Графік зміни координати Х правого повзуна';
    end;
    for I := 0 to 359 do
    begin
      ChartPoint.Series[0].AddXY(i, TkinematicPair(MainPointList.Objects[CBoxPoints.ItemIndex]).X[i]);
      SGridpointParams.Cells[0,i+1] := inttostr(i);
      SGridpointParams.Cells[1,i+1] := floattostr(TkinematicPair(MainPointList.Objects[CBoxPoints.ItemIndex]).X[i]);
    end;
  end;
  if CBoxParams.ItemIndex = 1 then
  begin
    ChartPoint.Series[0].Clear;
    SgridPointParams.Cells[0,0] := 'поз.';
    SgridPointParams.Cells[1,0] := 'Y (м)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    case CBoxPoints.ItemIndex of
      0 : ChartPoint.Title.Caption := 'Графік зміни координати Y кінематичної пари А';
      1 : ChartPoint.Title.Caption := 'Графік зміни координати Y кінематичної пари B';
      2 : ChartPoint.Title.Caption := 'Графік зміни координати Y кінематичної пари D';
      3 : ChartPoint.Title.Caption := 'Графік зміни координати Y кінематичної пари E';
      4 : ChartPoint.Title.Caption := 'Графік зміни координати Y кінематичної пари G';
      5 : ChartPoint.Title.Caption := 'Графік зміни координати Y лівого повзуна';
      6 : ChartPoint.Title.Caption := 'Графік зміни координати Y правого повзуна';
    end;
    for I := 0 to 359 do
    begin
      ChartPoint.Series[0].AddXY(i, TkinematicPair(MainPointList.Objects[CBoxPoints.ItemIndex]).Y[i]);
      SGridpointParams.Cells[0,i+1] := inttostr(i);
      SGridpointParams.Cells[1,i+1] := floattostr(TkinematicPair(MainPointList.Objects[CBoxPoints.ItemIndex]).Y[i]);
    end;
  end;
  if CBoxParams.ItemIndex = 2 then
  begin
    ChartPoint.Series[0].Clear;
    SgridPointParams.Cells[0,0] := 'поз.';
    SgridPointParams.Cells[1,0] := 'V (м/c)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    case CBoxPoints.ItemIndex of
      0 : ChartPoint.Title.Caption := 'Графік зміни швидкості кінематичної пари А';
      1 : ChartPoint.Title.Caption := 'Графік зміни швидкості кінематичної пари B';
      2 : ChartPoint.Title.Caption := 'Графік зміни швидкості кінематичної пари D';
      3 : ChartPoint.Title.Caption := 'Графік зміни швидкості кінематичної пари E';
      4 : ChartPoint.Title.Caption := 'Графік зміни швидкості кінематичної пари G';
      5 : ChartPoint.Title.Caption := 'Графік зміни швидкості лівого повзуна';
      6 : ChartPoint.Title.Caption := 'Графік зміни швидкості правого повзуна';
    end;
    for I := 0 to 359 do
    begin
      ChartPoint.Series[0].AddXY(i, TkinematicPair(MainPointList.Objects[CBoxPoints.ItemIndex]).V[i]);
      SGridpointParams.Cells[0,i+1] := inttostr(i);
      SGridpointParams.Cells[1,i+1] := floattostr(TkinematicPair(MainPointList.Objects[CBoxPoints.ItemIndex]).V[i]);
    end;
  end;
  if CBoxParams.ItemIndex = 3 then
  begin
    ChartPoint.Series[0].Clear;
    SgridPointParams.Cells[0,0] := 'поз.';
    SgridPointParams.Cells[1,0] := 'a (м/c^2)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    case CBoxPoints.ItemIndex of
      0 : ChartPoint.Title.Caption := 'Графік зміни прискорення кінематичної пари А';
      1 : ChartPoint.Title.Caption := 'Графік зміни прискорення кінематичної пари B';
      2 : ChartPoint.Title.Caption := 'Графік зміни прискорення кінематичної пари D';
      3 : ChartPoint.Title.Caption := 'Графік зміни прискорення кінематичної пари E';
      4 : ChartPoint.Title.Caption := 'Графік зміни прискорення кінематичної пари G';
      5 : ChartPoint.Title.Caption := 'Графік зміни прискорення лівого повзуна';
      6 : ChartPoint.Title.Caption := 'Графік зміни прискорення правого повзуна';
    end;
    for I := 0 to 359 do
    begin
      ChartPoint.Series[0].AddXY(i, TkinematicPair(MainPointList.Objects[CBoxPoints.ItemIndex]).a[i]);
      SGridpointParams.Cells[0,i+1] := inttostr(i);
      SGridpointParams.Cells[1,i+1] := floattostr(TkinematicPair(MainPointList.Objects[CBoxPoints.ItemIndex]).a[i]);
    end;
  end;
end;

procedure  TFormMain.Graphics;
begin
  GraphPoint;
  Graphlink;
  GraphS;
  GraphForces;
end;


procedure  TFormMain.GraphForces;
var i, work, notwork, cut : integer;
begin
  FindCutPoint;
  if s.Imin > s.ICutStart then
    work := 360 - s.Imin+s.ICutStart
  else
    work := s.ICutStart - s.Imin;
  if s.ICutStart > s.Imax  then
    cut :=  360 - s.ICutStart + s.Imax
  else
    cut :=  s.Imax - s.ICutStart;
  if s.Imax > s.Imin then
    notwork :=  360 - s.Imax + s.Imin
  else
    notwork := s.Imin - s.Imax;
  // Діаграма опору
  ChartF.Series[0].Clear;
  ChartF.Series[0].AddXY(0, 0);
  ChartF.Series[0].AddXY(work, 0);
  ChartF.Series[0].AddXY(work, s.F);
  ChartF.Series[0].AddXY(work+cut, s.F);
  ChartF.Series[0].AddXY(work+cut, 0);
  ChartF.Series[0].AddXY(359, 0);
end;

procedure  TFormMain.FindCutPoint;
var I : Integer;
    CutStart, CutEnd, temp : double;
begin
  CutStart := s.YMAX - s.Lcut/1000;
  temp := s.s/1000;
  for I := 1 to s.iMax do
      if (temp > abs(CutStart - TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[2]).Y[i]))  then
      begin
         temp := abs(CutStart - TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[2]).Y[i]);
         s.ICutStart := i;
      end;
end;

procedure  TFormMain.GraphS;
var i : Integer;
    m : double;
begin
  synthesis;
  for I := 0 to 5 do
  TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
  GraphSyn.Series[0].Clear;
  GraphSyn.Series[1].Clear;
  m := s.s*0.001+s.b*0.001-s.h*0.001-s.c*0.001;
  if s.graphic = 0 then
    begin
      GraphSyn.Title.Caption := 'Графік різниці зміни переміщення лівого та правого повзунів (м)';
      GraphSyn.Series[0].LegendTitle := 'Переміщення лівого повзуна';
      GraphSyn.Series[1].LegendTitle := 'Переміщення правого повзуна';
      for I := 0 to 359 do
         begin
         if (I< (359-s.imin)) then
           begin
             GraphSyn.Series[0].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[4].Data).Kpoint[2]).Y[i+s.imin]+m);
             GraphSyn.Series[1].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[2]).Y[i+s.imin]+m);
           end else
           begin
             GraphSyn.Series[0].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[4].Data).Kpoint[2]).Y[i-(359-s.imin)]+m);
             GraphSyn.Series[1].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[2]).Y[i-(359-s.imin)]+m);
           end;
         end;
    end;
    if s.graphic = 1 then
    begin
      GraphSyn.Title.Caption := 'Графік різниці зміни швидкості лівого та правого повзунів (м/с)';
      GraphSyn.Series[0].LegendTitle := 'Зміна швидкості лівого повзуна';
      GraphSyn.Series[1].LegendTitle := 'Зміна швидкості правого повзуна ';
      for I := 0 to 359 do
         begin
         if (I< (359-s.imin)) then
           begin
             GraphSyn.Series[0].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[4].Data).Kpoint[2]).V[i+s.imin]);
             GraphSyn.Series[1].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[2]).V[i+s.imin]);
           end else
           begin
             GraphSyn.Series[0].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[4].Data).Kpoint[2]).V[i-(359-s.imin)]);
             GraphSyn.Series[1].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[2]).V[i-(359-s.imin)]);
           end;
         end;
    end;
    if s.graphic = 2 then
      begin
        GraphSyn.Title.Caption := 'Графік різниці зміни прискорення лівого та правого повзунів (м/с^2)';
        GraphSyn.Series[0].LegendTitle := 'Зміна прискорення лівого повзуна';
        GraphSyn.Series[1].LegendTitle := 'Зміна прискорення правого повзуна';
        for I := 0 to 359 do
           begin
           if (I< (359-s.imin)) then
             begin
               GraphSyn.Series[0].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[4].Data).Kpoint[2]).a[i+s.imin]);
               GraphSyn.Series[1].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[2]).a[i+s.imin]);
             end else
             begin
               GraphSyn.Series[0].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[4].Data).Kpoint[2]).a[i-(359-s.imin)]);
               GraphSyn.Series[1].AddXY(i,TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[2]).a[i-(359-s.imin)]);
             end;
           end;
      end;
end;


procedure TFormMain.GraphLink;
var I, n : integer;
begin
  if CBoxlinksParams.ItemIndex = 0 then
  begin
    Chartlinks.Series[0].Clear;
    Sgridlinks.Cells[0,0] := 'поз.';
    Sgridlinks.Cells[1,0] := 'Fi (град.)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    case CBoxlinks.ItemIndex of
      0 : ChartLinks.Title.Caption := 'Графік зміни кута нахилу кривошипу' ;
      1 : ChartLinks.Title.Caption := 'Графік зміни кута нахилу Шатуна АB';
      2 : ChartLinks.Title.Caption := 'Графік зміни кута нахилу Коромисла CB';
      3 : ChartLinks.Title.Caption := 'Графік зміни кута нахилу Коромисла CD';
      4 : ChartLinks.Title.Caption := 'Графік зміни кута нахилу Коромисла BE';
      5 : ChartLinks.Title.Caption := 'Графік зміни кута нахилу Коромисла EF';
      6 : ChartLinks.Title.Caption := 'Графік зміни кута нахилу Шатуна DG';
      7 : ChartLinks.Title.Caption := 'Графік зміни кута нахилу Коромисла GH';
      8 : ChartLinks.Title.Caption := 'Графік зміни кута нахилу Коромисла GI';
      9 : ChartLinks.Title.Caption := 'Графік зміни кута нахилу Коромисла EJ';
    end;
//    if s.zG = 1 then
//    begin
//        n := 0;
//        for I := s.iMin to 359 do
//        begin
//          Chartlinks.Series[0].AddXY(n, RadToDeg(Tlink(MainlinkList.Objects[CBoxlinks.ItemIndex]).Fi[i]));
//          n := n +1;
//        end;
//        for I := 0 to s.iMin do
//        begin
//          Chartlinks.Series[0].AddXY(n, RadToDeg(Tlink(MainlinkList.Objects[CBoxlinks.ItemIndex]).Fi[i]));
//          n := n +1;
//        end;
//    end else
//    begin
//
//    end;
    for I := 0 to 359 do
    begin
      Chartlinks.Series[0].AddXY(i, RadToDeg(Tlink(MainlinkList.Objects[CBoxlinks.ItemIndex]).Fi[i]));
      SGridLinks.Cells[0,i+1] := inttostr(i);
      SGridLinks.Cells[1,i+1] := floattostr(RadToDeg(Tlink(MainlinkList.Objects[CBoxlinks.ItemIndex]).Fi[i]));
    end;
    LabelL.Caption := 'Довжина = ' + floattostr(Tlink(MainlinkList.Objects[CBoxlinks.ItemIndex]).L)+ ' (м) ';
  end;
  if CBoxlinksParams.ItemIndex = 1 then
  begin
    Chartlinks.Series[0].Clear;
    Sgridlinks.Cells[0,0] := 'поз.';
    Sgridlinks.Cells[1,0] := 'Om (c^-1)';
    for I := 0 to 4 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    case CBoxlinks.ItemIndex of
      0 : ChartLinks.Title.Caption := 'Графік зміни кутової швидкості кривошипу' ;
      1 : ChartLinks.Title.Caption := 'Графік зміни кутової швидкості Шатуна АB';
      2 : ChartLinks.Title.Caption := 'Графік зміни кутової швидкості Коромисла CB';
      3 : ChartLinks.Title.Caption := 'Графік зміни кутової швидкості Коромисла CD';
      4 : ChartLinks.Title.Caption := 'Графік зміни кутової швидкості Коромисла BE';
      5 : ChartLinks.Title.Caption := 'Графік зміни кутової швидкості Коромисла EF';
      6 : ChartLinks.Title.Caption := 'Графік зміни кутової швидкості Шатуна DG';
      7 : ChartLinks.Title.Caption := 'Графік зміни кутової швидкості Коромисла GH';
      8 : ChartLinks.Title.Caption := 'Графік зміни кутової швидкості Коромисла GI';
      9 : ChartLinks.Title.Caption := 'Графік зміни кутової швидкості Коромисла EJ';
    end;
    for I := 0 to 359 do
    begin
      Chartlinks.Series[0].AddXY(i, Tlink(MainlinkList.Objects[CBoxlinks.ItemIndex]).Om[i]);
      SGridLinks.Cells[0,i+1] := inttostr(i);
      SGridLinks.Cells[1,i+1] := floattostr(Tlink(MainlinkList.Objects[CBoxlinks.ItemIndex]).Om[i]);
    end;
      LabelL.Caption := 'Довжина = ' + floattostr(Tlink(MainlinkList.Objects[CBoxlinks.ItemIndex]).L)+ ' (м) ' +' (кут між відрізками = ' + floattostr(radtodeg(s.alfa)) + ')';
  end;
  if CBoxlinksParams.ItemIndex = 2 then
  begin
    Chartlinks.Series[0].Clear;
    Sgridlinks.Cells[0,0] := 'поз.';
    Sgridlinks.Cells[1,0] := 'Eps (c^-1)';
    for I := 0 to 4 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    case CBoxlinks.ItemIndex of
      0 : ChartLinks.Title.Caption := 'Графік зміни кутовго прискорення кривошипу' ;
      1 : ChartLinks.Title.Caption := 'Графік зміни кутовго прискорення Шатуна АB';
      2 : ChartLinks.Title.Caption := 'Графік зміни кутовго прискорення Коромисла CB';
      3 : ChartLinks.Title.Caption := 'Графік зміни кутовго прискорення Коромисла CD';
      4 : ChartLinks.Title.Caption := 'Графік зміни кутовго прискорення Коромисла BE';
      5 : ChartLinks.Title.Caption := 'Графік зміни кутовго прискорення Коромисла EF';
      6 : ChartLinks.Title.Caption := 'Графік зміни кутовго прискорення Шатуна DG';
      7 : ChartLinks.Title.Caption := 'Графік зміни кутовго прискорення Коромисла GH';
      8 : ChartLinks.Title.Caption := 'Графік зміни кутовго прискорення Коромисла GI';
      9 : ChartLinks.Title.Caption := 'Графік зміни кутовго прискорення Коромисла EJ';
    end;
    for I := 0 to 359 do
    begin
      Chartlinks.Series[0].AddXY(i, Tlink(MainlinkList.Objects[CBoxlinks.ItemIndex]).Eps[i]);
      SGridLinks.Cells[0,i+1] := inttostr(i);
      SGridLinks.Cells[1,i+1] := floattostr(Tlink(MainlinkList.Objects[CBoxlinks.ItemIndex]).Eps[i]);
    end;
    LabelL.Caption := 'Довжина = ' + floattostr(Tlink(MainlinkList.Objects[CBoxlinks.ItemIndex]).L)+ ' (м) ' + ' (кут між відрізками = ' + floattostr(radtodeg(s.alfa)) + ')';
  end;
end;

procedure TFormMain.GraphPoint;
begin
  if s.ifCenterPoint then
    GraphCenters
    else
    GraphPairs;
end;

procedure TFormMain.BtnBackClick(Sender: TObject);
var i : integer;
begin
  s.graphic := s.graphic -1;
  if  s.graphic < 0 then
    s.graphic := s.graphic + 1
      else
    graphS;
end;

procedure TFormMain.BtnNextClick(Sender: TObject);
var i : integer;
begin
  s.graphic := s.graphic +1;
  if  s.graphic > 2 then
    s.graphic := s.graphic - 1
      else
    graphS;
end;

procedure TFormMain.BTNScheme1Click(Sender: TObject);
begin
  FormScheme1.Show;
end;

procedure TFormMain.BTNScheme2Click(Sender: TObject);
begin
   FormScheme2.Show;
end;

procedure TFormMain.ButtonONScreenClick(Sender: TObject);
begin
  if ((drawbox.Width/(mmtopix(s.W)+100)) < (drawbox.Height/(mmtopix(s.H)+250))) or
     (drawbox.Width/mmtopix(s.AA) < (drawbox.Height/(mmtopix(s.H)+250)))
    then
      begin
      if drawbox.Width/mmtopix(s.AA) < drawbox.Width/(mmtopix(s.H)+250) then
        s.scale := drawbox.Width/(mmtopix(s.AA)+150)
      else
        s.scale := drawbox.Width/(mmtopix(s.W)+150)
      end
    else
      s.scale := drawbox.Height/(mmtopix(s.H)+1150);
  s.X0 := DrawBox.width/2;
  s.Y0 := DrawBox.height - mmtopix(s.b*s.scale)-50;
  labelscale.Caption :='1 : ' + FloatToStr(1/s.scale);
end;

procedure TFormMain.ButtonZGClick(Sender: TObject);
begin
  if s.zG = 1 then
  begin
    s.zG := - 1;
    ButtonZG.ImageIndex := 2
  end else
  begin
    s.zG := 1;
    ButtonZG.ImageIndex := 3
  end;
  s.fi := 360 - s.fi;
  s.reverse := true;
end;

procedure TFormMain.CBoxCentersChange(Sender: TObject);
begin
  s.ifCenterPoint := true;
  GraphCenters;
end;

procedure TFormMain.CBoxDimensionsClick(Sender: TObject);
begin
  if CBoxDimensions.Checked then
  begin
    TCrank(TreeObjects.Items[0].Item[0].Data).dimensions := true;
    TAsur1_2(TreeObjects.Items[0].Item[2].Data).dimensions := true;
    TAsur1(TreeObjects.Items[0].Item[2].Data).dimensions := true;
    TAsur1(TreeObjects.Items[0].Item[3].Data).dimensions := true;
    TAsur2(TreeObjects.Items[0].Item[4].Data).dimensions := true;
    TAsur2(TreeObjects.Items[0].Item[5].Data).dimensions := true;
  end
    else
  begin
    TCrank(TreeObjects.Items[0].Item[0].Data).dimensions := false;
    TAsur1_2(TreeObjects.Items[0].Item[2].Data).dimensions := false;
    TAsur1(TreeObjects.Items[0].Item[2].Data).dimensions := false;
    TAsur1(TreeObjects.Items[0].Item[3].Data).dimensions := false;
    TAsur2(TreeObjects.Items[0].Item[4].Data).dimensions := false;
    TAsur2(TreeObjects.Items[0].Item[5].Data).dimensions := false;
  end;
end;

procedure TFormMain.CBoxFiChange(Sender: TObject);
begin
  if s.zG = -1 then
    s.fi := 360 - cboxfi.ItemIndex
  else
    s.fi := cboxfi.ItemIndex;
end;

procedure TFormMain.CBoxFormatChange(Sender: TObject);
begin
 if CBoxFormat.itemindex=0 then
  begin
    s.AA := 760;
    s.BB := 550;
  end;
  if CBoxFormat.itemindex=1 then
  begin
    s.AA := 1020;
    s.BB := 720;
  end;
  if CBoxFormat.itemindex=2 then
  begin
    s.AA := 1030;
    s.BB := 720;
  end;
  if CBoxFormat.itemindex=3 then
  begin
    s.AA := 1300;
    s.BB := 920;
  end;
  if CBoxFormat.itemindex=4 then
  begin
    s.AA := 1420;
    s.BB := 1020;
  end;
  if CBoxFormat.itemindex=5 then
  begin
    s.AA := 1620;
    s.BB := 1120;
  end;
end;

procedure TFormMain.CBoxLinksChange(Sender: TObject);
begin
  GraphLink;
end;

procedure TFormMain.CBoxlinksParamsChange(Sender: TObject);
begin
  GraphLink;
end;

procedure TFormMain.CBoxMassClick(Sender: TObject);
begin
  if CBoxMass.Checked then
    s.ShowCenter := true
  else
    s.ShowCenter := false;
end;

procedure TFormMain.CBoxParamsChange(Sender: TObject);
begin
  GraphPoint;
end;

procedure TFormMain.CBoxPointsChange(Sender: TObject);
begin
  s.ifCenterPoint := false;
  GraphPoint;
end;

procedure TFormMain.CBoxReactionChange(Sender: TObject);
var I : integer;
begin
  if CBoxReaction.ItemIndex = 0 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'Fzr (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни зрівноваженої сили';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.Fzr[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.Fzr[i]);
    end;
  end;
    if CBoxReaction.ItemIndex = 1 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'Mzr (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни зрівноваженого моменту';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.Mzr[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.Mzr[i]);
    end;
  end;
  if CBoxReaction.ItemIndex = 2 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'R12 (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни реакції опори 1-2';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.R12[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.R12[i]);
    end;
  end;
  if CBoxReaction.ItemIndex = 3 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'R23 (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни реакції опори 2-3';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.R23[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.R23[i]);
    end;
  end;
  if CBoxReaction.ItemIndex = 4 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'R35 (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни реакції опори 2-5';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.R35[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.R35[i]);
    end;
  end;
  if CBoxReaction.ItemIndex = 5 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'R47 (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни реакції опори 4-7';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.R47[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.R47[i]);
    end;
  end;
  if CBoxReaction.ItemIndex = 6 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'R610 (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни реакції опори 6-10';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.R610[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.R610[i]);
    end;
  end;
  if CBoxReaction.ItemIndex = 7 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'R56 (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни реакції опори 5-6';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.R56[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.R56[i]);
    end;
  end;
  if CBoxReaction.ItemIndex = 8 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'R89 (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни реакції опори 8-9';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.R89[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.R89[i]);
    end;
  end;
  if CBoxReaction.ItemIndex = 9 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'R78 (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни реакції опори 7-8';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.R78[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.R78[i]);
    end;
  end;
  if CBoxReaction.ItemIndex = 10 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'R911 (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни реакції опори 9-77';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.R911[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.R911[i]);
    end;
  end;
  if CBoxReaction.ItemIndex = 11 then
  begin
    ChartReaction.Series[0].Clear;
    SgridReaction.Cells[0,0] := 'поз.';
    SgridReaction.Cells[1,0] := 'R1012 (H)';
    for I := 0 to 5 do
      TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
    ChartReaction.Title.Caption := 'Графік зміни реакції опори 10-12';
    for I := 0 to 359 do
    begin
      ChartReaction.Series[0].AddXY(i, s.R1012[i]);
      SGridReaction.Cells[0,i+1] := inttostr(i);
      SGridReaction.Cells[1,i+1] := floattostr(s.R1012[i]);
    end;
  end;
end;

procedure TFormMain.DrawBoxMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbMiddle then
   begin
     S.IsDraggingMode:= true;
     DrawBox.Cursor := crHandPoint;
   end;
  if S.IsDraggingMode then
  begin
    S.IsDragging := true;
    S.X_Drag_Start := X;
    S.Y_Drag_Start := Y;
    S.X_Drag_Start_ := S.X0;
    S.Y_Drag_Start_ := S.Y0;
  end;
end;

procedure TFormMain.DrawBoxMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
  S.X := X;
  S.Y := Y;
  if S.IsDragging then
  begin
    S.X_Drag :=  x - S.X_Drag_Start;
    S.Y_Drag :=  y - S.Y_Drag_Start;
    S.X0 := S.X_Drag_Start_ + s.X_Drag;
    S.Y0 := S.Y_Drag_Start_ + s.Y_Drag;
  end;
end;

procedure TFormMain.DrawBoxMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  s.IsDragging := false;
  S.IsDraggingMode := false;
  DrawBox.Cursor := crCross;
end;

procedure TFormMain.EdAsLExit(Sender: TObject);
begin
  s.LAB := StrToFloat(EdAsL.Text);
  Graphics;
end;

procedure TFormMain.EdFExit(Sender: TObject);
begin
   s.F := StrToFloat(EdF.Text);
  Graphics;
end;

procedure TFormMain.EdHExit(Sender: TObject);
var i : integer;
begin
  s.H := StrToFloat(EdH.Text);
  Graphics;
end;

procedure TFormMain.EdLaExit(Sender: TObject);
begin
  s.c := StrToFloat(EdLA.Text);
  Graphics;
end;

procedure TFormMain.EdLcrankExit(Sender: TObject);
begin
  s.Lcrank := StrToFloat(EdLcrank.Text);
  Graphics;
end;

procedure TFormMain.EdLCutExit(Sender: TObject);
begin
  s.Lcut := StrToFloat(EdLcut.Text);
  Graphics;
end;

procedure TFormMain.EdLExit(Sender: TObject);
var i : integer;
begin
  s.L3 := StrToFloat(EdL.Text);
  Graphics;
end;

procedure TFormMain.EdLs1Exit(Sender: TObject);
begin
  s.Ls1 := StrToFloat(EdLs1.Text);
  Graphics;
end;

procedure TFormMain.EdLs2Exit(Sender: TObject);
begin
  s.Ls2 := StrToFloat(EdLs2.Text);
  Graphics;
end;

procedure TFormMain.EdLs3Exit(Sender: TObject);
begin
  s.Ls3 := StrToFloat(EdLs3.Text);
  Graphics;
end;

procedure TFormMain.EdLs4Exit(Sender: TObject);
begin
  s.Ls4 := StrToFloat(EdLs4.Text);
  Graphics;
end;

procedure TFormMain.EdLsABExit(Sender: TObject);
begin
  s.LsAB := StrToFloat(EdLsAB.Text);
  Graphics;
end;

procedure TFormMain.EdLsCrankExit(Sender: TObject);
begin
  s.LsCrank := StrToFloat(EdLsCrank.Text);
  Graphics;
end;

procedure TFormMain.EdM1Exit(Sender: TObject);
begin
  s.M1 := StrToFloat(EdM1.Text);
  Graphics;
end;

procedure TFormMain.EdM2Exit(Sender: TObject);
begin
  s.M2 := StrToFloat(EdM2.Text);
  Graphics;
end;

procedure TFormMain.EdM3Exit(Sender: TObject);
begin
  s.M3 := StrToFloat(EdM3.Text);
  Graphics;
end;

procedure TFormMain.EdM4Exit(Sender: TObject);
begin
  s.M4 := StrToFloat(EdM4.Text);
  Graphics;
end;

procedure TFormMain.Edm5Exit(Sender: TObject);
begin
  s.M5 := StrToFloat(EdM4.Text);
  Graphics;
end;

procedure TFormMain.EdMABExit(Sender: TObject);
begin
  s.MAB := StrToFloat(EdMAB.Text);
  Graphics;
end;

procedure TFormMain.EdMcrankExit(Sender: TObject);
begin
  s.MCrank := StrToFloat(EdMCrank.Text);
  Graphics;
end;

procedure TFormMain.EdnExit(Sender: TObject);
begin
  s.n := StrToFloat(Edn.Text);
  Graphics;
end;

procedure TFormMain.EdSExit(Sender: TObject);
begin
  s.S := StrToFloat(EdS.Text);
  Graphics;
end;

procedure TFormMain.EdWExit(Sender: TObject);
begin
  s.W := StrToFloat(EdW.Text);
  Graphics;
end;

procedure TFormMain.FormCreate(Sender: TObject);
var i : integer;
begin
  bm := TBitmap.Create;
  cv := bm.Canvas;
    for I := 0 to 359 do
    begin
      cboxfi.Items.Add(inttostr(i));
    end;
  s.fi := 45;
  cboxfi.ItemIndex := 45;
  s.scale := 1;
  s.index := 0;
  s.X0 := DrawBox.width/2;
  s.Y0 := DrawBox.height - 80;
  s.L3 := 400;
  S.W := 700;
  s.H := 600;
  s.S := 80;
  S.AA := 760;
  s.BB := 560;
  s.HP := 50;
  s.Lcrank := 73;
  s.LAB := 75;
  s.c := 67;
  s.n := 90;
  s.F := 5000;
  s.LCut := 5;
  s.LsAB := s.LAB/2;
  s.LsCrank := s.LCrank/2;
  s.mAB := 10;
  s.mCrank := 10;
  s.m1 := 10;
  s.m2 := 10;
  s.m3 := 10;
  s.m4 := 10;
  s.m5 := 10;
  s.graphic := 0;
  s.scale := drawbox.height/(mmtopix(s.H)+200);
  labelscale.Caption :='1 : ' + FloatToStr(1/s.scale);
  edL.Text := FloattoStr(s.L3);
  edH.Text := FloattoStr(s.H);
  edW.Text := FloattoStr(s.W);
  edS.Text := FloattoStr(s.S);
  edAsL.Text := FloattoStr(s.LAB);
  edLcrank.Text := FloattoStr(s.Lcrank);
  edLa.Text := FloattoStr(s.c);
  edn.Text := FloattoStr(s.n);
  edF.Text := FloattoStr(s.F);
  edLcut.Text := FloattoStr(s.Lcut);
  edMCrank.Text := FloattoStr(s.mCrank);
  edMAB.Text := FloattoStr(s.mAB);
  edM1.Text := FloattoStr(s.m1);
  edM2.Text := FloattoStr(s.m2);
  edM3.Text := FloattoStr(s.m3);
  edM4.Text := FloattoStr(s.m4);
  edM5.Text := FloattoStr(s.m5);
  s.ifCoulisa := false;
  synthesis;
  // Кривошип
  TreeObjects.Items.Add(nil,'Mechanism');
  TCrank.Create;
  TreeObjects.Items[0].Expand(False);
  TreeObjects.Items[0].Item[s.index -1].Expand(False);
  TreeObjects.Items.Item[0].Item[0].Item[0].Text := 'Кінематична пара A';
  TreeObjects.Items.Item[0].Item[0].Item[1].Text := 'Центр маси кривошипа';
  // Группа Ассура І виду
  TAsur1_2.Create;
  TkinematicPair(TAsur1_2(TreeObjects.Items.Item[0].Item[1].Data).Kpoint[0]) :=
    TkinematicPair(TreeObjects.Items.Item[0].Item[0].Item[0].Data);
  TreeObjects.Items.Item[0].Item[1].Text := 'Гр. Ассура І виду';
  TreeObjects.Items.Item[0].Item[1].Item[0].Text := 'Кінематична пара B';
  TreeObjects.Items.Item[0].Item[1].Item[1].Text := 'Опора C';
  TreeObjects.Items.Item[0].Item[1].Item[2].Text := 'Кінематична пара D';
  TreeObjects.Items.Item[0].Item[1].Item[3].Text := 'Центр маси АB';
  TreeObjects.Items.Item[0].Item[1].Item[4].Text := 'Центр маси BC';
  TreeObjects.Items.Item[0].Item[1].Item[5].Text := 'Центр маси CD';
  TreeObjects.Items[0].Item[1].Expand(False);
  // Группа Ассура І виду
  TAsur1.Create;
  TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[2].Data).Kpoint[0]) :=
    TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[1].Item[0].Data));
  TreeObjects.Items.Item[0].Item[2].Text := 'Гр. Ассура І виду права';
  TreeObjects.Items.Item[0].Item[2].Item[0].Text := 'Кінематична пара E';
  TreeObjects.Items.Item[0].Item[2].Item[1].Text := 'Опора F';
  TreeObjects.Items.Item[0].Item[2].Item[2].Text := 'Центр маси BE';
  TreeObjects.Items.Item[0].Item[2].Item[3].Text := 'Центр маси EF';
  TAsur1(TreeObjects.Items.Item[0].Item[2].Data).ifleft := false;
  TreeObjects.Items[0].Item[2].Expand(False);
  // Группа Ассура І виду left
  TAsur1.Create;
  TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[3].Data).Kpoint[0]) :=
    TkinematicPair(TreeObjects.Items.Item[0].Item[1].Item[2].Data);
  TreeObjects.Items.Item[0].Item[3].Text := 'Гр. Ассура І виду ліва';
  TreeObjects.Items.Item[0].Item[3].Item[0].Text := 'Кінематична пара G';
  TreeObjects.Items.Item[0].Item[3].Item[1].Text := 'Опора H';
  TreeObjects.Items.Item[0].Item[3].Item[2].Text := 'Центр маси DG';
  TreeObjects.Items.Item[0].Item[3].Item[3].Text := 'Центр маси GH';
  TAsur1(TreeObjects.Items.Item[0].Item[3].Data).ifleft := true;
  TAsur1(TreeObjects.Items.Item[0].Item[3].Data).zg := false;
  TreeObjects.Items[0].Item[3].Expand(False);
  // Группа Ассура 2 виду  left
  TAsur2.Create;
  TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[4].Data).Kpoint[0]) :=
    TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[3].Item[0].Data));
  TreeObjects.Items.Item[0].Item[4].Text := 'Гр. Ассура IІ виду ліва';
  TreeObjects.Items.Item[0].Item[4].Item[0].Text := 'Повзун I';
  TreeObjects.Items.Item[0].Item[4].Item[1].Text := 'Центр маси GI';
  TAsur2(TreeObjects.Items.Item[0].Item[4].Data).ifleft := true;
  TreeObjects.Items[0].Item[4].Expand(False);
  // Группа Ассура 2 виду  right
  TAsur2.Create;
  TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[0]) :=
    TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[2].Item[0].Data));
  TreeObjects.Items.Item[0].Item[5].Text := 'Гр. Ассура IІ виду права';
  TreeObjects.Items.Item[0].Item[5].Item[0].Text := 'Повзун J';
  TreeObjects.Items.Item[0].Item[5].Item[1].Text := 'Центр маси EJ';
  TAsur2(TreeObjects.Items.Item[0].Item[5].Data).ifleft := false;
  TreeObjects.Items[0].Item[5].Expand(False);
  // Графіки точок
  SgridPointParams.Cells[0,0] := 'поз.';
  SgridPointParams.Cells[1,0] := 'X (м.)';
  SgridPointParams.ColWidths[0] := 30;
  SgridPointParams.ColWidths[1] := 90;
  for I := 0 to 5 do
    TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
  ChartPoint.Title.Caption := 'Графік зміни координати Х точки А';
  for I := 0 to 359 do
  begin
    ChartPoint.Series[0].AddXY(i, TkinematicPair(MainPointList.Objects[0]).X[i]);
    SGridpointParams.Cells[0,i+1] := inttostr(i);
    SGridpointParams.Cells[1,i+1] := floattostr(TkinematicPair(MainPointList.Objects[0]).X[i]);
  end;
  // Графіки ланок
  SgridLinks.Cells[0,0] := 'поз.';
  SgridLinks.Cells[1,0] := 'Fi (град.)';
  SgridLinks.ColWidths[0] := 30;
  SgridLinks.ColWidths[1] := 90;
  for I := 0 to 5 do
    TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
  ChartPoint.Title.Caption := 'Графік зміни кута нахилу кривошипа';
  for I := 0 to 359 do
  begin
    Chartlinks.Series[0].AddXY(i, RadToDeg(Tlink(MainlinkList.Objects[0]).Fi[i]));
    SGridLinks.Cells[0,i+1] := inttostr(i);
    SGridLinks.Cells[1,i+1] := floattostr(RadToDeg(Tlink(MainlinkList.Objects[0]).Fi[i]));
  end;
  // Графіки Реакцій
  SgridReaction.Cells[0,0] := 'поз.';
  SgridReaction.Cells[1,0] := 'R12 (H)';
  SgridReaction.ColWidths[0] := 30;
  SgridReaction.ColWidths[1] := 90;
  for I := 0 to 5 do
    TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
  ChartReaction.Title.Caption := 'Графік зміни реакцій 1-2';
  for I := 0 to 359 do
  begin
    ChartReaction.Series[0].AddXY(i, s.R12[i]);
    SGridReaction.Cells[0,i+1] := inttostr(i);
    SGridReaction.Cells[1,i+1] := floattostr(s.R12[i]);
  end;
  GraphForces;
  s.Ls1 := s.L1/2;
  s.Ls2 := s.L2/2;
  s.Ls3 := s.L3/2;
  s.Ls4 := s.L4/2;
  FormMain.edLsCrank.Text := FloattoStr(s.LsCrank);
  FormMain.edLsAB.Text := FloattoStr(s.LsAB);
  FormMain.edLs1.Text := FloattoStr(s.Ls1);
  FormMain.edLs2.Text := FloattoStr(s.Ls2);
  FormMain.edLs3.Text := FloattoStr(s.Ls3);
  FormMain.edLs4.Text := FloattoStr(s.Ls4);
end;

procedure TFormMain.FormMouseWheelDown(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
begin
 if not (CboxFi.Focused) then
  begin
    s.scale := s.scale - 0.01;
    if s.scale <= 0
     then s.scale := 0.001;
    LabelScale.Caption := '1 : ' + FloatToStr(1/s.scale);
  end;
end;

procedure TFormMain.FormMouseWheelUp(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
begin
 if not (CboxFi.Focused)  then
  begin
    s.scale := s.scale + 0.01;
    LabelScale.Caption := '1 : ' + FloatToStr(1/s.scale);
  end;
end;

procedure TFormMain.FormResize(Sender: TObject);
begin
  if ((drawbox.Width/(mmtopix(s.W)+100)) < (drawbox.Height/(mmtopix(s.H)+250))) or
     (drawbox.Width/mmtopix(s.AA) < (drawbox.Height/(mmtopix(s.H)+250)))
    then
      begin
      if drawbox.Width/mmtopix(s.AA) < drawbox.Width/(mmtopix(s.H)+250) then
        s.scale := drawbox.Width/(mmtopix(s.AA)+150)
      else
        s.scale := drawbox.Width/(mmtopix(s.W)+150)
      end
    else
      s.scale := drawbox.Height/(mmtopix(s.H)+1150);
  s.X0 := DrawBox.width/2;
  s.Y0 := DrawBox.height - mmtopix(s.b*s.scale)+50;
  labelscale.Caption :='1 : ' + FloatToStr(1/s.scale);
end;

procedure TFormMain.PlayPauseClick(Sender: TObject);
begin
 if o.animation then
  begin
    o.animation := false;
    PlayPause.ImageIndex := 0;
  end else
  begin
    o.animation := true;
    PlayPause.ImageIndex := 1;
    PlayPause.Tag := 1;
  end;
end;

procedure TFormMain.Rb4LinksClick(Sender: TObject);
begin
  if Rb4Links.Checked then
  begin
    s.ifCoulisa := false;
  end;
  TreeObjects.Items.Clear;
  MainPointList.Clear;
  MainLinkList.Clear;
  CenterPoints.Clear;
  s.index := 0;
    // Кривошип
  TreeObjects.Items.Add(nil,'Mechanism');
  TCrank.Create;
  TreeObjects.Items[0].Expand(False);
  TreeObjects.Items[0].Item[s.index -1].Expand(False);
  TreeObjects.Items.Item[0].Item[0].Item[0].Text := 'Кінематична пара A';
  // Группа Ассура І виду
  TAsur1_2.Create;
  TkinematicPair(TAsur1_2(TreeObjects.Items.Item[0].Item[1].Data).Kpoint[0]) :=
    TkinematicPair(TreeObjects.Items.Item[0].Item[0].Item[0].Data);
  TreeObjects.Items.Item[0].Item[1].Text := 'Гр. Ассура І виду';
  TreeObjects.Items.Item[0].Item[1].Item[0].Text := 'Кінематична пара B';
  TreeObjects.Items.Item[0].Item[1].Item[1].Text := 'Опора C';
  TreeObjects.Items.Item[0].Item[1].Item[2].Text := 'Кінематична пара D';
  TreeObjects.Items.Item[0].Item[1].Item[3].Text := 'Центр маси АB';
  TreeObjects.Items.Item[0].Item[1].Item[4].Text := 'Центр маси BC';
  TreeObjects.Items.Item[0].Item[1].Item[5].Text := 'Центр маси CD';
  TreeObjects.Items[0].Item[1].Expand(False);
  // Группа Ассура І виду
  TAsur1.Create;
  TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[2].Data).Kpoint[0]) :=
    TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[1].Item[0].Data));
  TreeObjects.Items.Item[0].Item[2].Text := 'Гр. Ассура І виду права';
  TreeObjects.Items.Item[0].Item[2].Item[0].Text := 'Кінематична пара E';
  TreeObjects.Items.Item[0].Item[2].Item[1].Text := 'Опора F';
  TreeObjects.Items.Item[0].Item[2].Item[2].Text := 'Центр маси BE';
  TreeObjects.Items.Item[0].Item[2].Item[3].Text := 'Центр маси EF';
  TAsur1(TreeObjects.Items.Item[0].Item[2].Data).ifleft := false;
  TreeObjects.Items[0].Item[2].Expand(False);
  // Группа Ассура І виду left
  TAsur1.Create;
  TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[3].Data).Kpoint[0]) :=
    TkinematicPair(TreeObjects.Items.Item[0].Item[1].Item[2].Data);
  TreeObjects.Items.Item[0].Item[3].Text := 'Гр. Ассура І виду ліва';
  TreeObjects.Items.Item[0].Item[3].Item[0].Text := 'Кінематична пара G';
  TreeObjects.Items.Item[0].Item[3].Item[1].Text := 'Опора H';
  TreeObjects.Items.Item[0].Item[3].Item[2].Text := 'Центр маси DG';
  TreeObjects.Items.Item[0].Item[3].Item[3].Text := 'Центр маси GH';
  TAsur1(TreeObjects.Items.Item[0].Item[3].Data).ifleft := true;
  TAsur1(TreeObjects.Items.Item[0].Item[3].Data).zg := false;
  TreeObjects.Items[0].Item[3].Expand(False);
  // Группа Ассура 2 виду  left
  TAsur2.Create;
  TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[4].Data).Kpoint[0]) :=
    TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[3].Item[0].Data));
  TreeObjects.Items.Item[0].Item[4].Text := 'Гр. Ассура IІ виду ліва';
  TreeObjects.Items.Item[0].Item[4].Item[0].Text := 'Повзун I';
  TreeObjects.Items.Item[0].Item[4].Item[1].Text := 'Центр маси GI';
  TAsur2(TreeObjects.Items.Item[0].Item[4].Data).ifleft := true;
  TreeObjects.Items[0].Item[4].Expand(False);
  // Группа Ассура 2 виду  right
  TAsur2.Create;
  TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[0]) :=
    TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[2].Item[0].Data));
  TreeObjects.Items.Item[0].Item[5].Text := 'Гр. Ассура IІ виду права';
  TreeObjects.Items.Item[0].Item[5].Item[0].Text := 'Повзун J';
  TreeObjects.Items.Item[0].Item[5].Item[1].Text := 'Центр маси EJ';
  TAsur2(TreeObjects.Items.Item[0].Item[5].Data).ifleft := false;
  TreeObjects.Items[0].Item[5].Expand(False);
//  CBoxLinks.Items.Clear;
//  CBoxLinks.Items.Add('Кривошип');
//  CBoxLinks.Items.Add('Шатун АВ');
//  CBoxLinks.Items.Add('Коромисло BC');
//  CBoxLinks.ItemIndex := 0;
end;

procedure TFormMain.Rb4LinksMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
  FormHint.Show;
end;

procedure TFormMain.RbСoulisseClick(Sender: TObject);
begin
    if RbСoulisse.Checked then
    begin
      s.ifCoulisa := true;
    end;
    TreeObjects.Items.Clear;
    MainPointList.Clear;
    MainLinkList.Clear;
    CenterPoints.Clear;
    s.index := 0;
    // Кривошип
    TreeObjects.Items.Add(nil,'Mechanism');
    TCrank.Create;
    TreeObjects.Items[0].Expand(False);
    TreeObjects.Items[0].Item[s.index -1].Expand(False);
    TreeObjects.Items.Item[0].Item[0].Item[0].Text := 'Кінематична пара A';
    // Группа Ассура IIІ виду
    TAsur3.Create;
    TkinematicPair(TAsur3(TreeObjects.Items.Item[0].Item[1].Data).Kpoint[0]) :=
      TkinematicPair(TreeObjects.Items.Item[0].Item[0].Item[0].Data);
    TreeObjects.Items.Item[0].Item[1].Text := 'Гр. Ассура IIІ виду';
    TreeObjects.Items.Item[0].Item[1].Item[0].Text := 'Кінематична пара B';
    TreeObjects.Items.Item[0].Item[1].Item[1].Text := 'Опора C';
    TreeObjects.Items.Item[0].Item[1].Item[2].Text := 'Кінематична пара D';
    TreeObjects.Items.Item[0].Item[1].Item[3].Text := 'Центр маси АB';
    TreeObjects.Items.Item[0].Item[1].Item[4].Text := 'Центр маси BC';
    TreeObjects.Items.Item[0].Item[1].Item[5].Text := 'Центр маси CD';
    TreeObjects.Items[0].Item[1].Expand(False);
    // Группа Ассура І виду
    TAsur1.Create;
    TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[2].Data).Kpoint[0]) :=
      TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[1].Item[0].Data));
    TreeObjects.Items.Item[0].Item[2].Text := 'Гр. Ассура І виду права';
    TreeObjects.Items.Item[0].Item[2].Item[0].Text := 'Кінематична пара E';
    TreeObjects.Items.Item[0].Item[2].Item[1].Text := 'Опора F';
    TreeObjects.Items.Item[0].Item[2].Item[2].Text := 'Центр маси BE';
    TreeObjects.Items.Item[0].Item[2].Item[3].Text := 'Центр маси EF';
    TAsur1(TreeObjects.Items.Item[0].Item[2].Data).ifleft := false;
    TreeObjects.Items[0].Item[2].Expand(False);
    // Группа Ассура І виду left
    TAsur1.Create;
    TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[3].Data).Kpoint[0]) :=
      TkinematicPair(TreeObjects.Items.Item[0].Item[1].Item[2].Data);
    TreeObjects.Items.Item[0].Item[3].Text := 'Гр. Ассура І виду ліва';
    TreeObjects.Items.Item[0].Item[3].Item[0].Text := 'Кінематична пара G';
    TreeObjects.Items.Item[0].Item[3].Item[1].Text := 'Опора H';
    TreeObjects.Items.Item[0].Item[3].Item[2].Text := 'Центр маси DG';
    TreeObjects.Items.Item[0].Item[3].Item[3].Text := 'Центр маси GH';
    TAsur1(TreeObjects.Items.Item[0].Item[3].Data).ifleft := true;
    TAsur1(TreeObjects.Items.Item[0].Item[3].Data).zg := false;
    TreeObjects.Items[0].Item[3].Expand(False);
    // Группа Ассура 2 виду  left
    TAsur2.Create;
    TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[4].Data).Kpoint[0]) :=
      TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[3].Item[0].Data));
    TreeObjects.Items.Item[0].Item[4].Text := 'Гр. Ассура IІ виду ліва';
    TreeObjects.Items.Item[0].Item[4].Item[0].Text := 'Повзун I';
    TreeObjects.Items.Item[0].Item[4].Item[1].Text := 'Центр маси GI';
    TAsur2(TreeObjects.Items.Item[0].Item[4].Data).ifleft := true;
    TreeObjects.Items[0].Item[4].Expand(False);
    // Группа Ассура 2 виду  right
    TAsur2.Create;
    TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[0]) :=
      TkinematicPair(TAsur1(TreeObjects.Items.Item[0].Item[2].Item[0].Data));
    TreeObjects.Items.Item[0].Item[5].Text := 'Гр. Ассура IІ виду права';
    TreeObjects.Items.Item[0].Item[5].Item[0].Text := 'Повзун J';
    TreeObjects.Items.Item[0].Item[5].Item[1].Text := 'Центр маси EJ';
    TAsur2(TreeObjects.Items.Item[0].Item[5].Data).ifleft := false;
    TreeObjects.Items[0].Item[5].Expand(False);
//    CBoxLinks.Items.Clear;
//    CBoxLinks.Items.Add('Кривошип');
//    CBoxLinks.Items.Add('Коромисло АВ');
//    CBoxLinks.ItemIndex := 0;
end;

procedure TFormMain.TabControlChange(Sender: TObject);
begin
  if TabControl.TabIndex = 0 then
     NotePages.ActivePage := 'View';
  if TabControl.TabIndex = 1 then
     NotePages.ActivePage := 'Kinamatic';
  if TabControl.TabIndex = 2 then
     NotePages.ActivePage := 'Kinetostatic';
  if TabControl.TabIndex = 3 then
     NotePages.ActivePage := 'Tree';
end;

procedure TFormMain.TabNoteMainChange(Sender: TObject; NewTab: Integer;
  var AllowChange: Boolean);
var i : integer;
begin
  for I := 0 to 5 do
    TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
  Graphs;
end;

procedure TFormMain.TimerTimer(Sender: TObject);
var
  i, step : integer;
  G : TGPGraphics;
  GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen: TGPPen;
  GrayBrush, WhiteBrush, BlackBrush, BlueBrush : TGPSolidBrush;
  F6, F8 : TGPFont;
  str : string;
begin
  bm.SetSize(DrawBox.Width, DrawBox.Height);
  cv.Pen.Color := clWhite;
  cv.Rectangle(0,0,DrawBox.width, DrawBox.Height);
    if not (S.index = 0) then
      for i := 0 to S.index - 1 do
      begin
        G := TGPGraphics.Create(cv.Handle);
        // Pens
        GrayPen := TGPPen.Create(MakeColor(255, 100, 100, 100), 0.1); //создаем pen
        BlackPen2 :=TGPPen.Create(MakeColor(255, 0, 0, 0), 2); //создаем pen
        BlackPen1 :=TGPPen.Create(MakeColor(255, 0, 0, 0), 0.1);
        PinkPen :=TGPPen.Create(MakeColor(255, 255, 0, 216), 0.1);
        RedPen := TGPPen.Create(MakeColor(255, 255, 0, 0),2);
        BluePen := TGPPen.Create(MakeColor(255, 0, 0, 255),2);
        GreenPen := TGPPen.Create(MakeColor(255, 0, 255, 0), 0.1);
        OrangePen  := TGPPen.Create(MakeColor(255, 255, 210, 0), 0.1);
        // Fonts
        F6 := TGPFont.Create('Arial',6);
        F8 := TGPFont.Create('Arial',8);
        // Brushes
        WhiteBrush := TGPSolidBrush.Create(MakeColor(255, 255, 255, 255));
        BlackBrush := TGPSolidBrush.Create(MakeColor(255, 0, 0, 0));
        BlueBrush := TGPSolidBrush.Create(MakeColor(255, 0, 0, 255));
        GrayBrush := TGPSolidBrush.Create(MakeColor(255, 100, 100, 100));
        if o.animation then
          begin
            timer.Interval := speed.Max - speed.Position + 1;
            if PlayPause.Tag = 1 then
            begin
              if s.zG = -1 then
              begin
                s.fi := 360 - cboxfi.itemindex;
              end
                else
              s.fi := cboxfi.itemindex;
              PlayPause.Tag := 0;
            end;
            s.fi := s.fi + 1;
            if s.fi >= 360 then
               s.fi := 0;
            TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
            TMehanism(TreeObjects.Items.Item[0].Item[5-i].Data).kinetostatik;
            TMehanism(TreeObjects.Items.Item[0].Item[i].Data).KinematicScheme(s.fi, g,
              GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen,
              GrayBrush, WhiteBrush, BlackBrush, BlueBrush, F6, F8);

//            Draw(s.fi, g,
//              GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen,
//              GrayBrush, WhiteBrush, BlackBrush, BlueBrush, F6, F8);
            if s.zG = -1 then
              cboxfi.ItemIndex := 360 - s.fi
                else
              cboxfi.ItemIndex := s.fi;
          end else
          // просто схема
          begin
            if s.fi >= 360 then
               s.fi := 0;
            timer.Interval := 50;
            step := s.fi;
            TMehanism(TreeObjects.Items.Item[0].Item[i].Data).Calculate;
            TMehanism(TreeObjects.Items.Item[0].Item[5-i].Data).kinetostatik;
            TMehanism(TreeObjects.Items.Item[0].Item[i].Data).KinematicScheme(step, g,
                 GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen,
                 GrayBrush, WhiteBrush, BlackBrush, BlueBrush, F6, F8);
//          Draw(step, g,
//             GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen,
//             GrayBrush, WhiteBrush, BlackBrush, BlueBrush, F6, F8);
          end;
//        s.dif := abs(TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[4].Data).Kpoint[2]).y[s.imax] -
//            TkinematicPair(TAsur2(TreeObjects.Items.Item[0].Item[5].Data).Kpoint[2]).y[s.imax]);
        labediff.caption := 'Максимальна різниця між ходами повзунів: '+FloatToStr(s.dif)+ ' м.';
        // Pens
        GrayPen.Free;  //освобождаем память
        BlackPen2.Free;
        BlackPen1.Free;
        PinkPen.Free;
        RedPen.Free;
        BluePen.Free;
        GreenPen.Free;
        OrangePen.Free;

        // Brushes
        WhiteBrush.Free;
        BlackBrush.Free;
        BlueBrush.Free;
        GrayBrush.Free;

        // Fonts
        F6.Free;
        F8.Free;
        G.Free; //освобождаем память
      end;
  DrawBox.Canvas.Draw(0, 0, bm);
  DrawBox.Canvas.Refresh;
end;

procedure TFormMain.TreeObjectsChange(Sender: TObject; Node: TTreeNode);
var i : integer;
begin
  for I := 0 to 5 do
  begin
    TMehanism(TreeObjects.Items.Item[0].Item[i].Data).selected := false;
    TMehanism(TreeObjects.Items.Item[0].Item[i].Item[0].Data).selected := false;
  end;
  TMehanism(TreeObjects.Items.Item[0].Item[0].Item[0].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[0].Item[1].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[1].Item[0].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[1].Item[1].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[1].Item[2].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[1].Item[3].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[1].Item[4].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[1].Item[5].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[2].Item[0].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[2].Item[1].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[2].Item[2].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[2].Item[3].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[3].Item[0].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[3].Item[1].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[3].Item[2].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[3].Item[3].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[4].Item[0].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[4].Item[1].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[5].Item[0].Data).selected := false;
  TMehanism(TreeObjects.Items.Item[0].Item[5].Item[1].Data).selected := false;
  if not TreeObjects.Items[0].Selected then
    TMehanism(TreeObjects.Selected.Data).selected := true;

  if TreeObjects.Items.Item[0].Item[0].Selected or
     TreeObjects.Items.Item[0].Item[1].Selected or
     TreeObjects.Items.Item[0].Item[2].Selected or
     TreeObjects.Items.Item[0].Item[3].Selected or
     TreeObjects.Items.Item[0].Item[4].Selected or
     TreeObjects.Items.Item[0].Item[5].Selected
  then
   begin
     LGreen.Caption := 'Напрямок кутової швидкості';
     LOrange.Caption := 'Напрямок кутового прискорення';
   end else
   begin
     LGreen.Caption := 'Напрямок вектора швидкості';
     LOrange.Caption := 'Напрямок вектора прискорення';
   end;
end;

end.
