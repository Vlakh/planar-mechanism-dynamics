unit Link;

interface

uses Mehanism, KinematicPair, ObjectEdit, SysUtils, Math, GDIPAPI, GDIPOBJ,
  KinematicObjects, MainOptions;

type
TLink = class(TMehanism)
public
  L, LMass, G : double;
  xMass ,yMass : array [0..359] of double;
  fi : array [0..359] of double;
  om : array [0..359] of double;
  m : double;
  angle : double;
  eps : array [0..359] of double;
  Fs, alfa, Is1 : array [0..359] of double;
  KPoint, STartPoint  : TKinematicPair;
  StartLink : TLink;
  SPoint, EPoint : string;
  mainLINK : Integer;
  GetSpeed : boolean;
  X : array [0..359] of double;
  Y : array [0..359] of double;
  procedure ShowParams; override;
  procedure EnterParams; override;
  procedure Calculate; override;
  procedure Scheme
  ( i : integer;
    G:TGPGraphics;
    P,P1, P2, P3 :TGPPen;
    WB, B :TGPSolidBrush;
    F : TGPFont
  );
  constructor Create (AddTOPoint, KinematikPoint  : TKinematicPair);
end;

implementation

uses Main;

constructor TLink.Create (AddTOPoint, KinematikPoint  : TKinematicPair);
begin
  kind := 'link';
  index := S.index;
  L := 25;
  lMass := L/2;
  m := 1;
  angle := pi/2;
  Startpoint := AddTOPoint;
  KPoint := KinematikPoint;
  StartLink :=  TLink(Startpoint.Link[0]);

end;

procedure TLink.ShowParams;
var i : integer;
begin
 { with   FormMain do
    begin
      PropertyPages.ActivePage := 'Link';
      TabParams.Tabs.Clear;
      TabParams.Tabs.Add('Загальні');
      BtnPropertyOk.Enabled := true;
      linkEditL.Text := FloatToStr(L);
      linkEditLMass.Text :=  FloatToStr(LMass);
      linkEditM.Text := FloatToStr(m);
      linkEditAngle.Text := FloatToStr(RadToDeg(angle));
      linkCboxReverse.Checked := false;
      cboxlink.Items.Clear;
      for i := 0 to startpoint.Links - 1 do
        if Not (TLink(startpoint.Link[i])= self)  then
          cboxlink.Items.AddObject(TLink(startpoint.Link[i]).name,
            TLink(startpoint.Link[i]));
      cboxlink.ItemIndex := cboxlink.Items.IndexOf(StartLink.name);
      if cboxlink.ItemIndex = -1 then
      begin
         cboxlink.ItemIndex  := 0;
         enterparams;
      end;
      if LinkCBoxDimensions.Checked = true then
        Dimensions := true
         else
        Dimensions := false;
      if CentreMass then
        LinkCBoxMass.Checked := true
          else
        LinkCBoxMass.Checked := false;
      if Kinematics then
        LinkCBoxKinematics.Checked := true
          else
        LinkCBoxKinematics.Checked := false;
    end;    }

end;

procedure TLink.EnterParams;
var I : integer;
begin
  {  with   FormMain do
      begin
         L :=  StrToFloat(LinkEditL.Text);
         LMass := StrToFloat(LinkEditLMass.Text);
         m :=  StrToFloat(LinkEditM.Text);
         if LinkCboxReverse.Checked then
           angle :=  -DegToRad(StrToFloat(LinkEditAngle.Text))
         else
           angle :=  DegToRad(StrToFloat(LinkEditAngle.Text));
         startlink := TLink(CBoxLink.Items.Objects[CBoxLink.ItemIndex]);
         if LinkCBoxDimensions.Checked = true then
           Dimensions := true
         else
           Dimensions := false;
         if LinkCBoxMass.Checked then
            CentreMass := true else
            CentreMass := false;
         if LinkCBoxKinematics.Checked then
           Kinematics := true
             else
           Kinematics := false;

      end;     }
end;

procedure TLink.Calculate;
var i : integer;
begin
     StartPoint.Calculate;
  for i:=0 to 359 do
    begin
    angle := s.alfa;
    if StartPoint = StartLink.STartPoint then
      begin
        if s.EditZG then
          fi[i] := StartLink.fi[i] + angle*s.zG else
          fi[i] := StartLink.fi[i] + angle;
      end
        else
      begin
        if s.EditZG then
          fi[i] := StartLink.fi[i] + (pi  - angle*s.zG) else
          fi[i] := StartLink.fi[i] + (pi  - angle);
      end;
      if fi[i] >= 2*pi then
        fi[i] := fi[i] - 2*pi;
      om[i] := StartLink.om[i];
      eps[i] := StartLink.eps[i];
      kpoint.X[i] := L*cos(fi[i]) + StartPoint.x[i];
      if s.EditZG then
        kpoint.Y[i] := L*sin(fi[i])*s.zG + StartPoint.y[i] else
      kpoint.Y[i] := L*sin(fi[i]) + StartPoint.y[i];
      xMass[i] := LMass *cos(fi[i])+ StartPoint.x[i];
      if s.EditZG then
        yMass[i] := LMass *sin(fi[i])*s.zG + StartPoint.y[i];
      yMass[i] := LMass *sin(fi[i]) + StartPoint.y[i];
    end;
end;

procedure TLink.Scheme
  ( i : integer;
    G:TGPGraphics;
    P, P1, P2, P3 :TGPPen;
    WB, B :TGPSolidBrush;
    F : TGPFont
  );

var
   ifRight : boolean;
   ang : double;
begin
    calculate;
    // Початкова точка
    X[0] := mmtopix(Startpoint.X[i]*s.scale);
    Y[0] := -mmtopix(Startpoint.Y[i]*s.scale);
    // Кінематична пара
    X[1] := mmtopix(kpoint.X[i]*s.scale);
    Y[1] := -mmtopix(kpoint.Y[i]*s.scale);
    // Точка для розмірів при приєднянні в початок ланки
    x[2] := mmtopix(L*cos(StartLink.fi[i]*s.zG)*s.scale);
    y[2] := -mmtopix(L*sin(StartLink.fi[i]*s.zG)*s.scale);
    // Точка для розмірів при приєднянні в кінець ланки
    x[3] := mmtopix(L*cos(-StartLink.fi[i]*s.zG)*s.scale);
    y[3] := -mmtopix(L*sin(-StartLink.fi[i]*s.zG)*s.scale);
    // Центр масс
    X[4] := mmtopix(xMass[i]*s.scale);
    Y[4] := -mmtopix(yMass[i]*s.scale);
    G.DrawLine(p, x[0], y[0], x[1], y[1]);
    g.FillEllipse(WB, x[0]-5, y[0]-5 ,10 ,10);
    g.DrawEllipse(p, x[0]-5, y[0]-5 ,10 ,10);
    if s.EditZG then
    begin
       if StartPoint = StartLink.STartPoint then
       begin
         g.DrawArc(P, -10+x[0], -10+y[0], 20, 20, 360 - radtodeg(StartLink.fi[i])*s.zG- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -8+x[0], -8+y[0], 16, 16, 360 - radtodeg(StartLink.fi[i])*s.zG- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -6+x[0], -6+y[0], 12, 12, 360 - radtodeg(StartLink.fi[i])*s.zG- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -4+x[0], -4+y[0], 8, 8, 360 - radtodeg(StartLink.fi[i])*s.zG- radtodeg(angle), radtodeg(angle));
       end else
       begin
         g.DrawArc(P, -10+x[0], -10+y[0], 20, 20, 360 - radtodeg(fi[i])*s.zG- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -8+x[0], -8+y[0], 16, 16, 360 - radtodeg(fi[i])*s.zG- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -6+x[0], -6+y[0], 12, 12, 360 - radtodeg(fi[i])*s.zG- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -4+x[0], -4+y[0], 8, 8, 360 - radtodeg(fi[i])*s.zG- radtodeg(angle), radtodeg(angle));
       end;
    end else
    begin
       if StartPoint = StartLink.STartPoint then
       begin
         g.DrawArc(P, -10+x[0], -10+y[0], 20, 20, 360 - radtodeg(StartLink.fi[i])- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -8+x[0], -8+y[0], 16, 16, 360 - radtodeg(StartLink.fi[i])- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -6+x[0], -6+y[0], 12, 12, 360 - radtodeg(StartLink.fi[i])- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -4+x[0], -4+y[0], 8, 8, 360 - radtodeg(StartLink.fi[i])- radtodeg(angle), radtodeg(angle));
       end else
       begin
         g.DrawArc(P, -10+x[0], -10+y[0], 20, 20, 360 - radtodeg(fi[i])- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -8+x[0], -8+y[0], 16, 16, 360 - radtodeg(fi[i])- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -6+x[0], -6+y[0], 12, 12, 360 - radtodeg(fi[i])- radtodeg(angle), radtodeg(angle));
         g.DrawArc(P, -4+x[0], -4+y[0], 8, 8, 360 - radtodeg(fi[i])- radtodeg(angle), radtodeg(angle));
       end;
    end;
    // ++++++++ OFF
    s.EditZG := false;
    //++++++++++++++++++++
    if dimensions then
      begin
        if s.zG = -1 then
          ang := 2*pi - fi[i] else
        ang := fi[i] ;
        if StartPoint = StartLink.STartPoint then
         begin
             dimangleLinks(P1, F, B, G, x[0], y[0], x[2], y[2],
               X[1]-x[0], Y[1]-y[0], -angle, ang, MMToPix(L*s.scale)) ;
//           if not (angle + fi[i] >= 2*pi) then
//             dimangle(P1,F,B, G, x[0], y[0], MMToPix(L*s.scale), 0, X[1]-x[0],
//               Y[1]-y[0], fi[i], MMToPix(L*s.scale));
         end
           else
         begin
             dimangleLinks(P1,F,B, G, x[0], y[0], -x[3], y[3],
               X[1]-x[0], Y[1]-y[0], angle, ang, MMToPix(L*s.scale));
//            if not (angle + fi[i] >= 2*pi) then
//             dimangle(P1, F, B, G, x[0], y[0], MMToPix(L*s.scale), 0, X[1]-x[0],
//              Y[1]-y[0], fi[i], MMToPix(L*s.scale));
         end;

//         if (Fi[i] > pi/2) and (Fi[i] < pi*3/2) then ifRight := true else ifRight := false;
//
//         dimline(P1, F,B,G,x[0], y[0],x[1],y[1], MMToPix(L*s.scale),fi[i], ifRight);
       end;
    //Кінематика
    if Kinematics then
    begin
      KinemArc(P2,P3, g, x[0], y[0], MMtoPix(0.66*L),fi[i], om[i], eps[i]);
    end;
    if CentreMass then
      g.FillEllipse(B, x[4]-3.5, y[4]-3.5 ,7 ,7);
end;


end.
