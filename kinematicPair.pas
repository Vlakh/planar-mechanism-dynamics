unit kinematicPair;

interface

uses Mehanism, ObjectEdit, SysUtils, Math, GDIPAPI, GDIPOBJ,
  KinematicObjects, MainOptions;


type
TKinematicPair = class(TMehanism)
  public
    X : array [0..359] of double;
    Y : array [0..359] of double;
    a : array [0..359] of double;
    v : array [0..359] of double;
    gama : array [0..359] of double;
    psi :  array [0..359] of double;
    fi : array [0..359] of double;
    Rij, Rji, alfaIJ, alfaJI : array [0..359] of double;
    Link : array [0..359] of TObject;
    add : boolean;
    ground : boolean;
    GetSpeed : boolean;
    L : double;
    Lk : double;
    mainLINK : integer;
    Startpoint : TObject;
    procedure ShowParams; override;
    procedure EnterParams; override;
    procedure Calculate; override;
    procedure Scheme ( i : integer; G:TGPGraphics;
        P, P1, P2, P3, P4 :TGPPen;
        WB, B :TGPSolidBrush;
        F : TGPFont
      );
    constructor Create;
end;

implementation

uses Main, link;

constructor TKinematicPair.Create;
begin
  kind := 'point';
  index := S.index;
  add := false;
end;

procedure TKinematicPair.ShowParams;
begin
 { with   FormMain do
    begin
      FormMain.PropertyPages.ActivePage := 'Point';
      TabParams.Tabs.Clear;
      BtnPropertyOk.Enabled := true;
      PointEditL.Text := FloatToStr(L);
      if add then
      begin
           PointEditL.Enabled := true;
           PointSButtonL.Enabled := true;
      end
         else
      begin
           PointEditL.Enabled := false;
           PointSButtonL.Enabled := false;
      end;
      if Dimensions then
        PointCBoxDimensions.Checked := true
      else
        PointCBoxDimensions.Checked := false;
      if Trajectory then
        PointCBoxTrajectory.Checked := true
      else
        PointCBoxTrajectory.Checked := false;
      if Kinematics then
        PointCBoxKinematic.Checked := true
      else
        PointCBoxKinematic.Checked := false;
    end;            }
end;

procedure TKinematicPair.EnterParams;

begin
  {  with   FormMain do
      begin
         L :=  StrToFloat(PointEditL.Text);
         if PointCBoxDimensions.Checked then
           Dimensions := true
             else
           Dimensions := false;
         if PointCBoxTrajectory.Checked then
           Trajectory := true
             else
           Trajectory := false;
        if PointCBoxKinematic.Checked then
          Kinematics := true
        else
          Kinematics := false;
        end;   }
end;

procedure TKinematicPair.Calculate;
var i : integer;
X0, Y0 : double;
begin
  for I := 0 to 359 do
    begin
      if add then
      begin
        x[i] := l * cos(TLINK(Link[0]).Fi[i]) + TLINK(Link[0]).Startpoint.x[i];
        if s.EditZG  then
        y[i] := -l * sin(TLINK(Link[0]).Fi[i]) + TLINK(Link[0]).Startpoint.y[i]
          else
          y[i] := l * sin(TLINK(Link[0]).Fi[i]) + TLINK(Link[0]).Startpoint.y[i];
      end;
//      X0 := TkinematicPair(Startpoint).X[i];
//      Y0 := TkinematicPair(Startpoint).Y[i];
//      lk := sqrt(sqr(x[i]-X0)+sqrt(y[i]-y[i]));
//      fi[i] := arctan2((y[i]-y0),(x[i]-X0));
//      if not GetSpeed then
//      begin
//        V[i] := lk * TLINK(Link[0]).om[i];
//        a[i] := lk *sqr(TLINK(Link[0]).om[i]);
//        gama[i] :=  fi[i] + sign(TLINK(Link[0]).om[i])*Pi/2;
//        psi[i] := fi[i] + pi;
//      end;
   end;

end;

procedure TKinematicPair.Scheme
  ( i : integer;
    G:TGPGraphics;
    P, P1, P2, P3, P4 :TGPPen;
    WB, B :TGPSolidBrush;
    F : TGPFont
  );
var
 ii : integer;
 xv, yv, xa, yA, angle : double;
begin
  calculate;
  // Початкова точка
    g.FillEllipse(WB, mmtopix(x[i]*s.scale*1000)-5, -mmtopix(y[i]*s.scale*1000)-5 ,10 ,10);
    g.DrawEllipse(p, mmtopix(x[i]*s.scale*1000)-5, -mmtopix(y[i]*s.scale*1000)-5 ,10 ,10);
    if selected and not ground then
    begin
      dimlinepoint(P1,F,B, G, mmtopix(x[i]*s.scale*1000), -mmtopix(y[i]*s.scale*1000));
      for ii := 1 to 359 do
        g.DrawLine(p2, mmtopix(x[ii-1]*s.scale*1000), -mmtopix(y[ii-1]*s.scale*1000),
        mmtopix(x[ii]*s.scale*1000), -mmtopix(y[ii]*s.scale*1000));
    // Кінематика
      if s.zg = -1  then
         angle := 2*pi + gama[i]
          else
         angle := gama[i];
      xV := 30 * cos(angle);
      yV := 30 * sin(angle);
      g.DrawLine(P3, mmtopix(x[i]*s.scale*1000), -mmtopix(y[i]*s.scale*1000),
         mmtopix(x[i]*s.scale*1000) + xV, -mmtopix(y[i]*s.scale*1000) - yV);
      arrow(P3, g, mmtopix(x[i]*s.scale*1000), -mmtopix(y[i]*s.scale*1000),
         mmtopix(x[i]*s.scale*1000) + xV, -mmtopix(y[i]*s.scale*1000) - yV);
//      if s.zg = -1  then
//         angle := 2*pi - psi[i]
//         else
         angle := psi[i];
      xa := 30 * cos(angle);
      ya := 30 * sin(angle);
      g.DrawLine(P4, mmtopix(x[i]*s.scale*1000), -mmtopix(y[i]*s.scale*1000),
         mmtopix(x[i]*s.scale*1000) + xA, -mmtopix(y[i]*s.scale*1000) - ya);
      arrow(P4, g, mmtopix(x[i]*s.scale*1000), -mmtopix(y[i]*s.scale*1000),
         mmtopix(x[i]*s.scale*1000) + xa, -mmtopix(y[i]*s.scale*1000) - ya);
    end;
end;
end.
