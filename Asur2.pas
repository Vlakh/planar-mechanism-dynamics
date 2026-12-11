unit Asur2;

interface

uses
    Mehanism, kinematicPair, Link, Math, System.SysUtils, Dialogs, Classes,
    GDIPAPI, GDIPOBJ, KinematicObjects, ObjectEdit, StdCtrls, MainOptions;

type

TAsur2 = class(TMehanism) //Група Ассура І вид
public
  L1, Ls1, m1, Is1 : double;
  imax, imin : INTEGER;
  X : array [0..359] of double;
  Y : array [0..359] of double;
  Fiq, fi1, fi2, om1, om2, eps1, eps2, Fs1, Fs2, als1, als2, alO : array [0..359] of double;
  L1mass, L2mass : double;
  link : array [0..100] of TLink;
  KPoint : array [0..100] of TKinematicPair;
  CentreMass1, CentreMass2, Link2, ifleft : boolean;
  zXe, ZyE : integer;
  Ksi, ze, eks  : double;
  Vhq, Vlm : array [0..360] of double;
  ahq : array [0..360] of double;
  Lm :array [0..360] of double;
  Fim :array [0..360] of double;
  Leh :array [0..360] of double;
  procedure calibration;
  procedure Calculate; override;
  procedure Kinetostatik; override;
  procedure Delete; override;
  procedure ShowParams; override;
  procedure EnterParams; override;
  procedure Addpoint; override;
  procedure AddLink; override;
  procedure SearchLink(G:TGPGraphics;P :TGPPen; B :TGPSolidBrush); override;
  procedure Searchpoint(G:TGPGraphics;P :TGPPen; B :TGPSolidBrush); override;
  procedure KinematicScheme (i : integer;G : TGPGraphics;
      GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen : TGPPen;
      GrayBrush, WhiteBrush, BlackBrush, BlueBrush : TGPSolidBrush;
      F6, F8 : TGPFont); override;
  constructor Create; overload;
end;

implementation

uses Main;

constructor TAsur2.Create;
var i : integer;
begin
  kind := 'Asur2_1';
  name := 'Група Ассура 2';
  L1 := 50;
  link2 := false;
  eks := 25;
  ksi := 0;
  m1 := 1;
  S.index := S.index +1;
  index := S.index;
  links := 2;
  points := 4;
  objects := 1;
  // Кінематична пара 1
  kpoint[0] :=  TKinematicPair.Create;
  kpoint[0].Links := kpoint[0].Links + 1;
  kpoint[0].mainLINK := 0;
  // Кінематична пара 2
  kpoint[1] := TKinematicPair.Create;
  kpoint[1].Links := kpoint[1].Links + 2;
  //MainPointList.AddObject(kpoint[1].name + IntToStr(MainPointList.Count+1),kpoint[1]);
  kpoint[1].mainLINK := 1;
  kpoint[1].name := 'Точка' + IntToStr(MainPointList.Count);
  // Кінематитчна пара 3
  kpoint[2] := TKinematicPair.Create;
  kpoint[2].Links := kpoint[2].Links + 1;
  MainPointList.AddObject(kpoint[2].name + IntToStr(MainPointList.Count+1),kpoint[2]);
  kpoint[2].mainLINK := 1;
  kpoint[2].name := 'Точка' + IntToStr(MainPointList.Count);
  // Center of Mass
  kpoint[3] := TKinematicPair.Create;
  kpoint[3].Links := kpoint[3].Links + 1;
  CenterPoints.AddObject(kpoint[3].name + IntToStr(CenterPoints.Count+1),kpoint[3]);
  kpoint[3].mainLINK := 1;
  kpoint[3].name := 'Точка' + IntToStr(MainPointList.Count);
  // Ланка 1
  link[0] :=  TLink.Create(kpoint[0],kpoint[1]);
  link[0].name := 'Ланка' + IntToStr(MainPointList.Count+1);
  MainLinklist.AddObject(IntToStr(MainPointList.Count+1), Link[0]);

  kpoint[1].Link[0] := link[1];
  kpoint[1].Link[1] := link[0];
  kpoint[1].Startpoint := kpoint[2];
  kpoint[1].mainLINK := 1;
  kpoint[2].Link[0] := link[1];
  kpoint[2].Startpoint := kpoint[2];
  kpoint[2].mainLINK := 1;
  With FormMain.TreeObjects do
  begin
    Items.AddChildObject(Items[0],'Група Ассура 2', Self);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[2]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[3]);
  end;
end;

procedure TAsur2.Delete;
Var I : integer;
begin
  s.index := s.index - 1;
  for I := 0 to points - 2 do
    MainPointList.Delete(MainPointList.Count - 1);
  FormMain.TreeObjects.Items.Item[0].Item[index - 1].Delete;
end;

procedure TAsur2.Calibration;
var
  I : integer;
  LmhMin, LmhMax : double;
  Lm, L4 : double;
begin
  with   FormMain do
    begin

    end;
end;

procedure TAsur2.ShowParams;
var i : integer;
begin
  {with   FormMain do
    begin
      PropertyPages.ActivePage := 'Asur2';
      TabParams.Tabs.Clear;
      BtnPropertyOk.Enabled := true;
      Asur2EditL1.Text := FloatToStr(RoundTo(L1,-2));
      Asur2Editm1.Text := FloatToStr(m1);
      Asur2Editm2.Text := FloatToStr(m2);
      Asur2EditEks.Enabled := true;
      Asur2EditKsi.Enabled := true;
      Asur2EditEks.Text := FloatToStr(RoundTo(Eks,-2));
      Asur2EditKsi.Text := FloatToStr(RadToDeg(Ksi));
      if Link2 then
      begin
        Asur2EditL2.Text := FloatToStr(RoundTo(L2, -2));
        Asur2GroupBoxL2.Enabled := true;
        Asur2CBoxL2.Checked := true;
      end else
      begin
        Asur2CBoxL2.Checked := false;
        Asur2GroupBoxL2.Enabled := false;
      end;
      if Dimensions then
        Asur2CBoxDimensions.Checked := true
        else
        Asur2CBoxDimensions.Checked := false;
      if Kinematics then
        Asur2CBoxKinematics.Checked := true
          else
        Asur2CBoxKinematics.Checked := false;
    end;           }
end;

procedure TAsur2.EnterParams;
var i : integer;
begin
  {with   FormMain do
    begin
      L1 :=  StrToFloat(Asur2EditL1.Text);
      m1 :=  StrToFloat(Asur2Editm1.Text);
      m2 :=  StrToFloat(Asur2Editm2.Text);
      Ksi := DegtoRad(StrToFloat(Asur2EditKsi.Text));
      Eks := StrToFloat(Asur2EditEks.Text);
      if Asur2CBoxL2.Checked then
      begin
        Link2 := true;
        L2 :=  StrToFloat(Asur2EditL2.Text);
      end else
      begin
        Link2 := false;
        L2 :=  0;
      end;
      if Asur2CBoxDimensions.Checked = true then
         Dimensions := true
         else
         Dimensions := false;
       if Asur2CBoxKinematics.Checked then
        Kinematics := true
          else
        Kinematics := false;
    end;  }
end;


procedure TAsur2.Calculate;
var i, ii : integer;
X3max, Y3max, X3min, Y3min : double;
x1, y1, x2, y2, x3, y3, v1, a1, gama1, psi1, v2, a2, gama2, psi2,
v3, a3, gama3, psi3 : array [0..359] of double;
begin
  for i := 0 to 359 do
  begin
    l1 := s.l4/1000;
    Ls1 := s.Ls4/1000;
    m1 := s.m4;
    if ifleft then
      begin
        eks := s.a/1000;
        ksi := pi/2;
        zXe := -1;
      end
      else
      begin
        eks := s.a/1000;
        ksi := pi/2;
        zXe := 1;
      end;
    if not building then
      calibration;
    V1[i]:=Kpoint[0].V[i];
    a1[i]:=Kpoint[0].a[i];
    gama1[i] := Kpoint[0].gama[i];
    psi1[i] := Kpoint[0].psi[i];
    X1[i] := Kpoint[0].X[i];
    Y1[i] := Kpoint[0].Y[i];
    Lm[i] := sqrt(sqr(X1[i])+sqr(Y1[i]));
    zye := 0;
    ze := sign(sign(zyE*cos(ksi))-sign(zxE*sin(ksi)));
    Fim[i] := arctan2(Y1[i],X1[i]);
    try
      Fi1[i] := (arcsin((eks*ze-Lm[i]*sin(Fim[i]-Ksi))/L1))+ksi;
    except
      exit;
    end;
    Leh[i] := sqrt(sqr(Lm[i]*cos(Fim[i])+L1*cos(Fi1[i]))+sqr(Lm[i]*sin(fim[i])+L1*sin(Fi1[i])));
    om1[i]:=(V1[i]*sin(Ksi-gama1[i]))/(L1*cos(Fi1[i]-ksi));
    eps1[i]:=(-a1[i]*sin(psi1[i]-ksi)+sqr(om1[i])*L1*sin(Fi1[i]-ksi))/(L1*cos(Fi1[i]-Ksi));
    Vhq[i]:=(V1[i]*cos(Fi1[i]-gama1[i]))/(cos(Fi1[i]-Ksi));
    ahq[i]:=(a1[i]*cos(psi1[i]-Fi1[i])-sqr(om1[i])*L1)/cos(Fi1[i]-Ksi);
    Vlm[i]:= om1[i]*L1;
    gama3[i]:=ksi+pi*(1-sign(Vhq[i]))/2;
    psi3[i]:=ksi+pi*(1-sign(ahq[i]))/2  ;
    X3[i]:=(sign(X1[i])*s.W/2)/1000;
    Y3[i]:=Y1[i]+L1*sin(fi1[i]);
    Link[0].fi[i] := Fi1[i];
    Link[0].L := L1;
    Link[0].om[i] := om1[i];
    Link[0].Eps[i] := eps1[i];
    Link[0].STartPoint := Kpoint[0];
    Kpoint[2].v[i]:=Vhq[i];
    Kpoint[2].a[i]:=ahq[i];
    Kpoint[2].gama[i]:=gama3[i];
    Kpoint[2].psi[i]:=psi3[i];
    Kpoint[2].X[i]:=X3[i];
    Kpoint[2].Y[i]:=Y3[i];
    Kpoint[2].GetSpeed := true;
    // Центр масс
    Kpoint[3].gama[i]:=arctan2(v1[i]*sin(gama1[i])+om1[i]*Ls1*cos(fi1[i]),v1[i]*cos(gama1[i])-om1[i]*Ls1*sin(fi1[i]));
    Kpoint[3].v[i]:=(v1[i]*sin(gama1[i])+om1[i]*Ls1*cos(fi1[i]))/sin(Kpoint[3].gama[i]);
    Kpoint[3].psi[i]:=arctan2(a1[i]*sin(psi1[i])-sqr(om1[i])*LS1*sin(fi1[i])+eps1[i]*Ls1*cos(fi1[i]), a1[i]*cos(psi1[i])-abs(om1[i])*Ls1*cos(fi1[i])-eps1[i]*Ls1*sin(fi1[i]));
    Kpoint[3].a[i]:=(a1[i]*sin(psi1[i])-sqr(om1[i])*Ls1*sin(fi1[i])+eps1[i]*Ls1*cos(fi1[i]))/sin(Kpoint[3].psi[i]);
    Kpoint[3].X[i]:=X1[i]+Ls1*cos(fi1[i]);
    Kpoint[3].Y[i]:=Y1[i]+Ls1*sin(fi1[i]);

    X3min := X3[i];
    X3max := X3[i];
    Y3min := Y3[i];
    Y3max := Y3[i];
    for II := 0 to 359 do
    begin
        if Y3[ii] > Y3max then
        begin
           Y3max := Y3[ii];
           iMax := ii;
        end;
        if Y3[ii] < Y3min then
        begin
           Y3min := Y3[ii];
           iMin := ii;
        end;
    end;
    s.YMAX :=Y3max;
    s.iMax := iMax;
    s.Ymin  := Y3min;
    s.iMin := iMin;
    if index = 4 then
    begin
      s.Y3[i] :=  Y3[i];
      s.X3[i] :=  X3[i];
    end;
    s.Xmin := X3min;
    if abs(X3max) > s.Xmax then
      s.Xmax := X3max;
  end;
end;

procedure TAsur2.Kinetostatik;
var I : integer;
   SMBv, R50, al50, SFxv, SFyv, x43, y43, R43, al43,
   SF5xv, SF5yv, x54, y54, R54, al54 : array [0..359] of double;
begin
  for I := 0 to 359 do
    begin
      Fs1[i] := s.m4 *  abs(Kpoint[3].a[i]);
      Fs2[i] := s.m5 *  abs(Kpoint[2].a[i]);
      als1[i] := Kpoint[3].psi[i] - pi;
      als2[i] := Kpoint[2].psi[i] - pi;
      if ifleft then
        ksi := pi/2
      else
        ksi := pi/2;
      //alO[i] := ksi+pi*(1+sign(Kpoint[2].a[i]))/2;
      alO[i] := -ksi;
      Is1 := s.m4*l1*l1/12;
      SMBv[i]:=-s.G4*ls1*cos(fi1[i])+FS1[i]*ls1*sin(als1[i]-fi1[i])-eps1[i]*Is1-s.G5*l1*cos(fi1[i])+FS2[i]*l1*sin(als2[i]-fi1[i])+s.F*L1*sin(alO[i]-fi1[i]);
      R50[i]:=-SMBv[i]/l1/cos(fi1[i]-ksi);
      al50[i]:=ksi+sign(R50[i])*pi/2;
      SFxv[i]:=FS1[i]*cos(alS1[i])+FS2[i]*cos(alS2[i])+s.F*cos(alo[i]);
      SFyv[i]:=FS1[i]*sin(alS1[i])-s.G4-s.G5+FS2[i]*sin(alS2[i])+s.F*sin(alo[i]);
      x43[i]:=-SFxv[i]-abs(R50[i])*cos(al50[i]);
      y43[i]:=-SFyv[i]-abs(R50[i])*sin(al50[i]);
      R43[i]:=sqrt(sqr(x43[i])+sqr(y43[i]));
      al43[i]:=arctan2(y43[i],x43[i]);
      SF5xv[i]:=FS2[i]*cos(alS2[i])+s.F*cos(alo[i]);
      SF5yv[i]:=-s.G5+FS2[i]*sin(alS2[i])+s.F*sin(alo[i]);
      x54[i]:=-SF5xv[i]-abs(R50[i])*cos(al50[i]);
      y54[i]:=-SF5yv[i]-abs(R50[i])*sin(al50[i]);
      R54[i]:=sqrt(sqr(x54[i])+sqr(y54[i]));
      al54[i]:=arctan2(y54[i],x54[i]);
      // Link
      Link[0].g := s.G4;
      Link[0].fs[i] := Fs1[i];
      Link[0].alfa[i] := als1[i];
      Link[0].Is1[i] := Is1;
      // POINT
      Kpoint[2].Rji[i] := R50[i];
      Kpoint[2].Rij[i] := R54[i];
      Kpoint[2].alfaji[i] := al50[i];
      Kpoint[2].alfaij[i] := al54[i];
      // POINT 0
      Kpoint[0].Rji[i] := R43[i];
      Kpoint[0].alfaji[i] := al43[i];

      if index=5 then
      begin
        s.R110[i] :=  R50[i];
        s.R911[i] :=  R54[i];
        s.R98[i] :=  R43[i];
        s.Fs9[i] :=  Fs1[i];
        s.alS9[i] :=  alS1[i];
        s.Fs11[i] :=  Fs2[i];
        s.alS11[i] :=  alS2[i];
      end else
      begin
        s.R120[i] :=  R50[i];
        s.R1012[i] :=  R54[i];
        s.R106[i] :=  R43[i];
        s.Fs10[i] :=  Fs1[i];
        s.alS10[i] :=  alS1[i];
        s.Fs12[i] :=  Fs2[i];
        s.alS12[i] :=  alS2[i];
      end;
    end;
end;

//=============================================================================
// ПРОРИСОВка
//=============================================================================
procedure TAsur2.KinematicScheme(i: Integer;
      G : TGPGraphics;
      GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen : TGPPen;
      GrayBrush, WhiteBrush, BlackBrush, BlueBrush : TGPSolidBrush;
      F6, F8 : TGPFont);
var
  ii : Integer;
  P, GP, P2, P3 : TGPPen;
  angle : double;
  ifRight : boolean;
begin
//  calculate;
  g := TGPGraphics.Create(cv.Handle);
  if selected then
    begin
     P := BluePen;
     GP := RedPen;
    end
       else
    begin
     P := BlackPen2;
     GP := BlackPen2;
    end;
  P2 := BlackPen1;
  P3 := BlackPen2;
  g.TranslateTransform(s.X0, s.y0);

  X[0] := mmtopix(kpoint[0].X[i]*s.scale*1000);
  Y[0] := -mmtopix(kpoint[0].Y[i]*s.scale*1000);

  X[1] := mmtopix(kpoint[1].X[i]*s.scale*1000);
  Y[1] := -mmtopix(kpoint[1].Y[i]*s.scale*1000);

  X[2] := mmtopix(kpoint[2].X[i]*s.scale*1000);
  Y[2] := -mmtopix(kpoint[2].Y[i]*s.scale*1000);

  // Для розмірів
  X[3] := mmtopix(l1/3*cos(fi1[i])*s.scale*1000);
  Y[3] := -mmtopix(l1/3*sin(fi1[i])*s.scale*1000);
  //
//  X[4] := mmtopix(l2/3*cos(fi2[i])*s.scale);
//  Y[4] := -mmtopix(l2/3*sin(fi2[i])*s.scale);
  // Для розмірів кута тиску
  X[5] := mmtopix(l1/3*cos(fi1[i])*s.scale*1000);
  Y[5] := -mmtopix(l1/3*sin(fi1[i])*s.scale*1000);
  //
  X[6] := mmtopix(l1/3*cos(fi2[i])*s.scale*1000);
  Y[6] := -mmtopix(l1/3*sin(fi2[i])*s.scale*1000);
  //Напрямна
  X[7] := mmtopix(kpoint[2].X[imax]*s.scale*1000);
  Y[7] := -mmtopix(kpoint[2].Y[imax]*s.scale*1000);

  X[8] := mmtopix(kpoint[2].X[imin]*s.scale*1000);
  Y[8] := -mmtopix(kpoint[2].Y[imin]*s.scale*1000);

  // Center of mass
  X[9] := mmtopix(kpoint[3].X[i]*s.scale*1000);
  Y[9] := -mmtopix(kpoint[3].Y[i]*s.scale*1000);

  // Ланка 1
  G.DrawLine(p, x[0], y[0], x[2], y[2]);
  // Напрямна
  // Шарнір 1
  if not (kpoint[0].links >1) then
  begin
    g.FillEllipse(whitebrush, x[0]-5, y[0]-5 ,10 ,10);
    g.DrawEllipse(P, x[0]-5, y[0]-5 ,10 ,10);
  end else
    g.FillEllipse(whitebrush, x[0]-3, y[0]-3 ,6 ,6);
  // Ланка 2
//  G.DrawLine(p, x[1], y[1], x[2], y[2]);

//  if building then
//  begin
//    // Шарнір 2
//    g.FillEllipse(whitebrush, x[2]-5, y[2]-5 ,10 ,10);
//    g.DrawEllipse(P, x[2]-5, y[2]-5 ,10 ,10);
//  end;
  // Шарнір 2
    g.FillEllipse(whitebrush, x[2]-5, y[2]-5 ,10 ,10);
    g.DrawEllipse(P, x[2]-5, y[2]-5 ,10 ,10);
  // Повзун
  GroundUP(WhiteBrush, P,G ,x[2], y[2]);

  // Прорисовка ланок
  for ii := 2 to links-1 do
  begin
   if link[ii].selected then
     link[ii].Scheme(i,G,BluePen,BlackPen1,GreenPen, OrangePen,WhiteBrush,  BlueBrush,F8)
   else
    link[ii].Scheme(i,G,GP,BlackPen1,GreenPen, OrangePen,WhiteBrush,  BlackBrush,F8);
  end;
  // Прорисовка точок
  for ii := 1 to points - 1 do
  begin
    if (kpoint[ii].selected)  then
       kpoint[ii].Scheme(i,G,BluePen,BlackPen1,PinkPen, GreenPen, OrangePen, WhiteBrush, BlueBrush,F8)
     else
       if (kpoint[ii].Links >= 2) or (kpoint[ii].add)  then
         kpoint[ii].Scheme(i,G,GP,BlackPen1,PinkPen,GreenPen, OrangePen,WhiteBrush, BlackBrush,F8);
  end;
  // Розміри
  if dimensions then
  begin
    // Ланка 1
    if fi1[i] < 0 then
      angle := 2*pi + fi1[i] else
      angle := fi1[i];
    if (angle > pi/2) and (angle < pi*3/2)
    then
      ifRight := true
        else
      ifRight := false;
    dimangle(BlackPen1,F8,BlackBrush, G, x[0],y[0], MMToPix(L1/3*s.scale*1000), 0, X[3], Y[3],
        angle, MMToPix(L1/3*s.scale*1000));
    dimline(BlackPen1, F8,BlackBrush,G,x[0],y[0],x[2],y[2],
        MMToPix(L1*s.scale*1000),angle, ifRight, 'L4 = ',20);
    if index = 4 then
    begin
//      dimline(BlackPen1, F8, BlackBrush, G, mmtopix(-s.AA/2*s.scale), y[2]-mmtopix(s.HP*s.scale)-18,
//        mmtopix(-s.AA/2*s.scale), y[2]-18, MMToPix(s.HP*s.scale), 3*pi/2, true, 'HP= ', + 20);
      dimline(BlackPen1, F8, BlackBrush, G, mmtopix(-s.AA/2*s.scale), y[2]-18,
        mmtopix(s.AA/2*s.scale), y[2]-18, MMToPix(s.AA*s.scale), 0, false, 'A= ',  - 40);
    end;

  end;
  //Кінематика
  if Kinematics then
  begin
    KinemArc(GreenPen, OrangePen, g,x[0],y[0], MMtoPix(0.66*L1),link[0].fi[i], om1[i], Eps1[i]);
//    KinemArc(GreenPen, OrangePen, g,x[2],y[2], MMtoPix(0.66*L2),link[1].fi[i], om2[i], Eps2[i]);
  end;
  // Press
  if index=5 then
  begin
    press(P3,G, Y[2]);
    P3.SetColor(MakeColor(205,92,92));
    form(P3,G);
    p3.SetWidth(3);
    p3.SetColor(MakeColor(0,100,0));
    if (kpoint[2].Y[i]*1000) > (s.H - s.b+s.C - s.S/2) then
      g.DrawLine(p3, mmtopix(-s.AA/2*s.scale), y[2]-mmtopix(s.HP*s.scale)-18,
        mmtopix(s.AA/2*s.scale), y[2]-mmtopix(s.HP*s.scale)-18)
    else
      g.DrawLine(p3, mmtopix(-s.AA/2*s.scale), -mmtopix((s.H+s.C - s.b)*s.scale)-mmtopix(s.HP*s.scale)+mmtopix(s.S/2*s.scale)-18,
        mmtopix(s.AA/2*s.scale), -mmtopix((s.H+s.C - s.b)*s.scale)-mmtopix(s.HP*s.scale)+mmtopix(s.S/2*s.scale)-18);
  end;

  if s.ShowCenter then
  begin
    g.FillEllipse(BlueBrush, x[9]-3.5, y[9]-3.5 ,7 ,7);
  end;

  g.free;
end;

//=============================================================================
//=============================================================================

procedure TAsur2.AddPoint;
var i : integer;
begin
//  points := points + 1;
//  objects := objects + 1;
//  With FormMain.TreeObjects do
//  begin
//    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count+1),TKinematicPair.Create);
//    kpoint[points-1] :=  TKinematicPair(Items.Item[0].Item[index -1].Item[objects - 1].Data);
//    kpoint[points-1].name := 'Точка' + IntToStr(MainPointList.Count+1);
//    kpoint[points-1].Startpoint := link[addtolink].STartPoint;
//    kpoint[points-1].links := kpoint[points-1].links + 1;
//    kpoint[points-1].link[kpoint[points-1].links - 1] := link[addtolink];
//    if addtolink <= 1 then
//        kpoint[points-1].mainLINK := addtolink
//      else
//        kpoint[points-1].mainLINK := link[addtolink].mainLINK;
//    Items.Item[0].item[index-1].Expand(False);
//  end;
//  kpoint[points-1].l := s.AddPointL;
//  kpoint[points-1].add := true;
//
//  ifaddpoint := false;
//  s.linkdetect := false;
//  s.points := s.points + 1;
//
//  MainPointList.AddObject(kpoint[points-1].name + ' (' + name + ')',kpoint[points-1]);
end;

procedure TAsur2.SearchLink(G:TGPGraphics;P :TGPPen; B :TGPSolidBrush);
var i, n : integer;
  Sx, Sy : double;
begin
//  for n := 0 to Links-1 do
//  begin
//    for i := 0 to round(MMToPix(Link[n].L)) do
//    begin
//      sx := i*cos(Link[n].fi[s.fi]) + MMToPix(Link[n].STartPoint.X[s.fi]);
//      sy := i*sin(Link[n].fi[s.fi])*s.zG + MMToPix(Link[n].STartPoint.Y[s.fi]);
//      if (abs(sx*s.scale - s.X+s.X0 ) <=3) and (abs(-sy*s.scale - s.y + s.y0) <=3)  then
//      begin
//        g.FillEllipse(B, sx*s.scale-7.5, -sy*s.scale-7.5 , 15 ,15);
//        g.DrawEllipse(P, sx*s.scale-7.5, -sy*s.scale-7.5, 15 ,15);
//        s.linkdetect := true;
//        s.AddPointL := PixToMM(i);
//        addTOlink := n;
//        break;
//      end;
//    end;
//  end;
end;

procedure TAsur2.Searchpoint(G:TGPGraphics;P :TGPPen; B :TGPSolidBrush);
var i : integer;
sx, sy : double;
begin
//  sx := MMtoPIX(25*cos(degtorad(s.fi+135)));
//  sy := MMtoPIX(25*sin(degtorad(s.fi+135))*s.zG);
//  for I := 1 to Points-1 do
//    begin
//      if (abs(s.x - MMtoPIX(KPoint[i].X[s.fi])*s.scale - s.X0) <= 3)
//        and
//         (abs(s.y + MMtoPIX(KPoint[i].y[s.fi])*s.scale - s.y0) <= 3)
//       then
//       begin
//         addTOPoint := i;
//         g.DrawLine(P,  MMtoPIX(KPoint[i].X[s.fi])*s.scale, -MMtoPIX(KPoint[i].Y[s.fi])*s.scale,sx+MMtoPIX(KPoint[i].X[s.fi])*s.scale , -sy-MMtoPIX(KPoint[i].Y[s.fi])*s.scale);
//         g.FillEllipse(B, MMtoPIX(KPoint[i].X[s.fi])*s.scale-7.5, -MMtoPIX(KPoint[i].Y[s.fi])*s.scale-7.5 , 15 ,15);
//         g.DrawEllipse(P, MMtoPIX(KPoint[i].X[s.fi])*s.scale-7.5, -MMtoPIX(KPoint[i].Y[s.fi])*s.scale-7.5, 15 ,15);
//         s.pointdetect := true;
//       end;
//    end;
end;

procedure TAsur2.AddLink;
var i : integer;
begin
//  links := links + 1;
//  points := points + 1;
//  objects := objects + 2;
//  With FormMain.TreeObjects do
//  begin
//    /// Додаємо ланку
//    Items.AddChildObject(Items.Item[0].Item[index -1],'Відрізок' + IntToStr(MainLinkList.Count+1),TLink.Create(Kpoint[addtopoint],TKinematicPair.Create ));
//    /// Об'являємо ланку
//    link[links-1] :=  TLink(Items.Item[0].Item[index -1].Item[objects - 2].Data);
//    /// Об'являємо точку
//    kpoint[points-1] :=  TKinematicPair(link[links-1].KPoint);
//    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count+1),kpoint[points-1]);
//    Items.Item[0].item[index-1].Expand(False);
//    // Ланка
//    link[links-1].name := 'Відрізок' +  IntToStr(MainLinkList.Count+1);
//    link[links-1].mainLINK := kpoint[addtopoint].mainLINK;
//    /// Точка на створеній ланці
//    kpoint[points-1].name := 'Точка' +  IntToStr(MainPointList.Count+1);
//    kpoint[points-1].Startpoint := kpoint[2];
//    kpoint[points-1].mainLINK := kpoint[points-1].mainLINK;
//    kpoint[points-1].links := kpoint[points-1].links + 1;
//    kpoint[points-1].link[kpoint[points-1].links - 1] := link[links-1];
//    /// К-сть ланок у точці до якої додали ланку
//    kpoint[addtopoint].links := kpoint[addtopoint].links + 1;
//    kpoint[addtopoint].link[kpoint[addtopoint].links - 1] := link[links-1];
//  end;
//  ifaddlink := false;
//  s.pointdetect := false;
//  MainPointList.AddObject(KPoint[points-1].name + ' (' + name + ')',KPoint[points-1]);
//  MainLinkList.AddObject(Link[links-1].name + ' (' + name + ')',Link[links-1]);
end;

end.
