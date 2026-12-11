unit Asur3;

interface
uses Mehanism, kinematicPair, Link, Math, System.SysUtils, Dialogs, Classes,
    GDIPAPI, GDIPOBJ, KinematicObjects, ObjectEdit, StdCtrls, MainOptions;
type
TAsur3=class(TMehanism)
  L1, Lmax, LAC, Ls1, Ls2, L3, m1, m2, m3, Is1, Is2 : double;
  imax, imin : INTEGER;
  X : array [0..359] of double;
  Y : array [0..359] of double;
  Fi, fi1, fi2, fi3, om1, om2, eps1, eps2,
  Fs1, Fs2, Fs3, als1, als2, als3, Li : array [0..359] of double;
  L1mass, L2mass : double;
  link : array [0..100] of TLink;
  KPoint : array [0..100] of TKinematicPair;
  CentreMass1, CentreMass2, Link2, ifleft : boolean;
  procedure Calculate; override;
  procedure Kinetostatik; override;
  procedure KinematicScheme (i : integer;G : TGPGraphics;
      GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen : TGPPen;
      GrayBrush, WhiteBrush, BlackBrush, BlueBrush : TGPSolidBrush;
      F6, F8 : TGPFont); override;
  constructor Create; overload;
end;

implementation

uses Main;

constructor TAsur3.Create;
var i : integer;
begin
  kind := 'Asur3';
  name := 'Група Ассура 3';
  L1 := 50;
  m1 := 1;
  m2 := 1;
  S.index := S.index +1;
  index := S.index;
  links := 1;
  points := 3;
  objects := 1;
  // Кінематична пара 1
  kpoint[0] :=  TKinematicPair.Create;
  kpoint[0].Links := kpoint[0].Links + 1;
  kpoint[0].mainLINK := 0;
  // Кінематична пара 2
  kpoint[1] := TKinematicPair.Create;
  kpoint[1].Links := kpoint[1].Links + 2;
//  MainPointList.AddObject(kpoint[1].name + IntToStr(MainPointList.Count+1),kpoint[1]);
  kpoint[1].mainLINK := 1;
  kpoint[1].name := 'Точка' + IntToStr(MainPointList.Count);
  // Кінематитчна пара 3
  kpoint[2] := TKinematicPair.Create;
  kpoint[2].Links := kpoint[2].Links + 1;
  //MainPointList.AddObject(kpoint[2].name + IntToStr(MainPointList.Count+1),kpoint[2]);
  kpoint[2].mainLINK := 1;
  kpoint[2].name := 'Точка' + IntToStr(MainPointList.Count);
    // Кінематитчна пара 4
  kpoint[3] := TKinematicPair.Create;
  kpoint[3].Links := kpoint[3].Links + 1;
  MainPointList.AddObject(kpoint[3].name + IntToStr(MainPointList.Count+1),kpoint[3]);
  kpoint[3].mainLINK := 1;
  kpoint[3].name := 'Точка' + IntToStr(MainPointList.Count);
  // Кінематитчна пара 5
  kpoint[4] := TKinematicPair.Create;
  kpoint[4].Links := kpoint[4].Links + 1;
  MainPointList.AddObject(kpoint[3].name + IntToStr(MainPointList.Count+1),kpoint[3]);
  kpoint[4].mainLINK := 1;
  kpoint[4].name := 'Точка' + IntToStr(MainPointList.Count);
  //
  // Center Point 1
  kpoint[5] := TKinematicPair.Create;
  kpoint[5].Links := kpoint[5].Links + 1;
  CenterPoints.AddObject(kpoint[5].name + IntToStr(CenterPoints.Count+1),kpoint[5]);
  kpoint[5].mainLINK := 1;
  kpoint[5].name := 'Точка' + IntToStr(CenterPoints.Count);
    // Center Point 2
  kpoint[6] := TKinematicPair.Create;
  kpoint[6].Links := kpoint[6].Links + 1;
  CenterPoints.AddObject(kpoint[6].name + IntToStr(CenterPoints.Count+1),kpoint[6]);
  kpoint[6].mainLINK := 1;
  kpoint[6].name := 'Точка' + IntToStr(CenterPoints.Count);
  // Center Point 3
  kpoint[7] := TKinematicPair.Create;
  kpoint[7].Links := kpoint[7].Links + 1;
  CenterPoints.AddObject(kpoint[7].name + IntToStr(CenterPoints.Count+1),kpoint[7]);
  kpoint[7].mainLINK := 1;
  kpoint[7].name := 'Точка' + IntToStr(CenterPoints.Count);

  // Ланка 1
  link[0] :=  TLink.Create(kpoint[2],kpoint[1]);
  link[0].name := 'Ланка' + IntToStr(MainPointList.Count+1);
  MainLinklist.AddObject(IntToStr(MainPointList.Count+1), Link[0]);
  // Ланка 2
  link[1] :=  TLink.Create(kpoint[2],kpoint[3]);
  link[1].name := 'Ланка' + IntToStr(MainPointList.Count+1);
  MainLinklist.AddObject(IntToStr(MainPointList.Count+1), Link[1]);
    // Ланка 3
  link[2] :=  TLink.Create(kpoint[2],kpoint[4]);
  link[2].name := 'Ланка' + IntToStr(MainPointList.Count+1);
  MainLinklist.AddObject(IntToStr(MainPointList.Count+1), Link[1]);
  kpoint[1].Link[0] := link[0];
  kpoint[1].Startpoint := kpoint[2];
  kpoint[1].mainLINK := 1;
  kpoint[0].Link[0] := link[0];
  kpoint[0].Startpoint := kpoint[2];
  kpoint[0].mainLINK := 1;
  kpoint[3].Link[0] := link[1];
  kpoint[3].Startpoint := kpoint[2];
  kpoint[3].mainLINK := 1;
  With FormMain.TreeObjects do
  begin
    Items.AddChildObject(Items[0],'Група Ассура 3', Self);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[3]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[2]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[4]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[5]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[6]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[7]);
  end;
end;

procedure TAsur3.KinematicScheme(i: Integer;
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

  X[9] := mmtopix(kpoint[3].X[i]*s.scale*1000);
  Y[9] := -mmtopix(kpoint[3].Y[i]*s.scale*1000);

  X[10] := mmtopix(kpoint[4].X[i]*s.scale*1000);
  Y[10] := -mmtopix(kpoint[4].Y[i]*s.scale*1000);
  // Для розмірів
  X[3] := mmtopix(l1/3*cos(fi1[i])*s.scale*1000);
  Y[3] := -mmtopix(l1/3*sin(fi1[i])*s.scale*1000);
  //
//  X[4] := mmtopix(l2/3*cos(fi2[i])*s.scale*1000);
//  Y[4] := -mmtopix(l2/3*sin(fi2[i])*s.scale*1000);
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

  // Ланка 1
  G.DrawLine(p, x[1], y[1], x[2], y[2]);
  // Ланка 2
  G.DrawLine(p, x[9], y[9], x[2], y[2]);
  // Ланка 3
  G.DrawLine(p, x[2], y[2], x[10], y[10]);
  // Шарнір 1
  g.FillEllipse(whitebrush, x[0]-5, y[0]-5 ,10 ,10);
  g.DrawEllipse(P, x[0]-5, y[0]-5 ,10 ,10);
  // Шарнір 2
 // g.FillEllipse(whitebrush, x[1]-5, y[1]-5 ,10 ,10);
  //g.DrawEllipse(P, x[1]-5, y[1]-5 ,10 ,10);
  // Зварка
  g.DrawArc(P, -10+x[2], -10+y[2], 20, 20, 360 - radtodeg(link[0].fi[i])- radtodeg(s.alfa+pi/2), radtodeg(s.alfa+pi/2));
  g.DrawArc(P, -8+x[2], -8+y[2], 16, 16, 360 - radtodeg(link[0].fi[i])- radtodeg(s.alfa+pi/2), radtodeg(s.alfa+pi/2));
  g.DrawArc(P, -6+x[2], -6+y[2], 12, 12, 360 - radtodeg(link[0].fi[i])- radtodeg(s.alfa+pi/2), radtodeg(s.alfa+pi/2));
  g.DrawArc(P, -4+x[2], -4+y[2], 8, 8, 360 - radtodeg(link[0].fi[i])- radtodeg(s.alfa+pi/2), radtodeg(s.alfa+pi/2));
  // Повзун
  Povzun (P, F8, whitebrush, g, x[0], y[0], -Link[0].fi[i]);
  // Опора
  Ground(WhiteBrush, P,G ,x[2], y[2]);
  // Прорисовка ланок
  for ii := 2 to links-1 do
  begin
   if link[ii].selected then
     link[ii].Scheme(i,G,BluePen,BlackPen1,GreenPen, OrangePen,WhiteBrush,  BlueBrush,F8)
   else
    link[ii].Scheme(i,G,GP,BlackPen1,GreenPen, OrangePen,WhiteBrush,  BlackBrush,F8);
  end;
  // Прорисовка точок
  for ii := 1 to 7 do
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
        MMToPix(L1*s.scale),angle, ifRight, 'L4 = ',20);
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
    if (kpoint[2].Y[i]) > (s.H - s.b+s.C - s.S/2) then
      g.DrawLine(p3, mmtopix(-s.AA/2*s.scale), y[2]-mmtopix(s.HP*s.scale)-18,
        mmtopix(s.AA/2*s.scale), y[2]-mmtopix(s.HP*s.scale)-18)
    else
      g.DrawLine(p3, mmtopix(-s.AA/2*s.scale), -mmtopix((s.H+s.C - s.b)*s.scale*1000)-mmtopix(s.HP*s.scale)+mmtopix(s.S/2*s.scale*1000)-18,
        mmtopix(s.AA/2*s.scale), -mmtopix((s.H+s.C - s.b)*s.scale*1000)-mmtopix(s.HP*s.scale)+mmtopix(s.S/2*s.scale*1000)-18);
  end;
  g.free;
end;


procedure TAsur3.Calculate;
var i, ii : integer;
x1, y1, x2, y2, x3, y3, v1, a1, gama1, psi1, v2, a2, gama2, psi2,
v3, a3, gama3, psi3: array [0..359] of double;
begin
  for i := 0 to 359 do
  begin
    L1 := s.L1/1000;
    ls1 := s.LsAB/1000;
    Ls2 := s.Ls1/1000;
    x1[i]:=Kpoint[0].x[i];
    y1[i]:=Kpoint[0].y[i];
    v1[i]:=Kpoint[0].v[i];
    a1[i]:=Kpoint[0].a[i];
    gama1[i]:=Kpoint[0].gama[i];
    psi1[i]:=Kpoint[0].psi[i];
    Kpoint[2].a[i]:=0;
    Kpoint[2].v[i]:=0;
    Kpoint[2].gama[i]:=0;
    Kpoint[2].psi[i]:=0;
    Kpoint[2].x[i]:=0;
    Kpoint[2].y[i]:=s.c/1000;
    X3[i] :=  Kpoint[2].x[i];
    Y3[i] :=  s.c/1000;
    for II := 0 to 359 do
    begin
       Li[ii] := sqrt(sqr(Kpoint[0].x[ii])+sqr(Kpoint[0].y[ii]-s.c/1000));
       if Li[ii] > Lmax then
       begin
           Lmax := Li[ii];
           iMax := ii;
       end;
    end;
    LAC := Lmax*1.15;
    Fi[i] := arctan2((Y1[i]-Y3[i]),(X1[i]-X3[i]));
    V2[i] := -V1[i]*cos(gama1[i]-fi[i]);
    om1[i] := V1[i]*sin(gama1[i]-fi[i])/Li[i];
    eps1[i] := (a1[i]*sin(psi1[i]-fi[i])+2*om1[i]*V2[i])/Li[i];
    a2[i] := -a1[i]*cos(psi1[i]-fi[i])-sqr(om1[i])*Li[i];
    Fi2[i] := Fi[i] + (2*pi-s.alfa)/2;
    Fi3[i] := Fi2[i] + s.alfa;

    Link[0].L := LAC;
    Link[0].Eps[i] := Eps1[i];
    Link[0].om[i] := Om1[i];
    Link[0].fi[i] := fi[i];
    //
    Link[1].L := L1;
    Link[1].Eps[i] := Eps1[i];
    Link[1].om[i] := Om1[i];
    Link[1].fi[i] := fi2[i];
    //
    Link[2].L := L1;
    Link[2].Eps[i] := Eps1[i];
    Link[2].om[i] := Om1[i];
    Link[2].fi[i] := fi3[i];
    //
    Kpoint[1].a[i]:=a2[i];
    Kpoint[1].v[i]:=V2[i];
    Kpoint[1].gama[i]:=fi[i] + sign(om1[i])*Pi/2;
    Kpoint[1].psi[i]:=fi[i] + pi;
    Kpoint[1].x[i]:=LAC*cos(fi[i])+X3[i];
    Kpoint[1].y[i]:=LAC*sin(fi[i])+Y3[i];
    //
    Kpoint[3].a[i]:=l1*sqrt(sqr(sqr(om1[i]))+sqr(eps1[i]));
    Kpoint[3].v[i]:=abs(om1[i])*L1;
    Kpoint[3].gama[i]:=fi2[i] + sign(om1[i])*Pi/2;
    Kpoint[3].psi[i]:=fi2[i] + pi-arctan(eps1[i]/sqr(om1[i]));
    Kpoint[3].x[i]:=L1*cos(fi2[i])+X3[i];
    Kpoint[3].y[i]:=L1*sin(fi2[i])+Y3[i];
    //
    Kpoint[4].a[i]:=l1*sqrt(sqr(sqr(om1[i]))+sqr(eps1[i]));
    Kpoint[4].v[i]:=abs(om1[i])*L1;
    Kpoint[4].gama[i]:=fi3[i] + sign(om1[i])*Pi/2;
    Kpoint[4].psi[i]:=fi3[i] + pi-arctan(eps1[i]/sqr(om1[i]));
    Kpoint[4].x[i]:=L1*cos(fi3[i])+X3[i];
    Kpoint[4].y[i]:=L1*sin(fi3[i])+Y3[i];
    //
    // Center Points
    //
    Kpoint[5].a[i]:=ls1*sqrt(sqr(om1[i])*sqr(om1[i])+sqr(eps1[i]));
    Kpoint[5].v[i]:=abs(om1[i])*Ls1;
    Kpoint[5].gama[i]:=fi[i] + sign(om1[i])*Pi/2;
    Kpoint[5].psi[i]:=fi[i] + pi - arctan(eps1[i]/sqr(om1[i]));
    Kpoint[5].x[i]:=Ls1*cos(fi[i])+X3[i];
    Kpoint[5].y[i]:=Ls1*sin(fi[i])+Y3[i];
    //
    Kpoint[6].a[i]:=ls2*sqrt(sqr(om1[i])*sqr(om1[i])+sqr(eps1[i]));
    Kpoint[6].v[i]:=abs(om1[i])*Ls2;
    Kpoint[6].gama[i]:=fi2[i] + sign(om1[i])*Pi/2 ;
    Kpoint[6].psi[i]:=fi2[i] -pi - arctan(eps1[i]/sqr(om1[i]));
    Kpoint[6].x[i]:=Ls2*cos(fi2[i])+X3[i];
    Kpoint[6].y[i]:=Ls2*sin(fi2[i])+Y3[i];
    //
    Kpoint[7].a[i]:=ls2*sqrt(sqr(om1[i])*sqr(om1[i])+sqr(eps1[i]));
    Kpoint[7].v[i]:=abs(om1[i])*Ls2;
    Kpoint[7].gama[i]:=fi3[i] + sign(om1[i])*Pi/2;
    Kpoint[7].psi[i]:=fi3[i] - pi-arctan(eps1[i]/sqr(om1[i]));
    Kpoint[7].x[i]:=Ls2*cos(fi3[i])+X3[i];
    Kpoint[7].y[i]:=Ls2*sin(fi3[i])+Y3[i];
  end;
end;


procedure TAsur3.Kinetostatik;
var I : integer;
   Lcs2, Lcs1 : double;
   SMCv, SMAv, SFxv, SFyv,R35, al35,R47, al47,
   SF3xv, SF3yv, SF2xv, SF2yv, x23, y23, R23,
   al23, x21, y21, R21, al21, x30, y30, R30, al30 : array [0..359] of double;
begin
  for I := 0 to 359 do
    begin
      Kpoint[4].Rij[i] := Kpoint[4].Rji[i];
      Kpoint[4].alfaij[i] := Kpoint[4].alfaji[i] + pi;

      Kpoint[3].Rij[i] := Kpoint[3].Rji[i];
      Kpoint[3].alfaij[i] := Kpoint[3].alfaji[i] + pi;

      R35[i] :=  abs(Kpoint[3].Rij[i]);
      al35[i] :=  Kpoint[3].alfaij[i];

      R47[i] :=  abs(Kpoint[4].Rij[i]);
      al47[i] :=  Kpoint[4].alfaij[i];

      Is1 := s.mAB*LAC*LAC/12;
      Is2 := s.m1*l1*l1/12;

      Fs1[i] := s.mAB *  abs(Kpoint[5].a[i]);
      Fs2[i] := s.m1 *  abs(Kpoint[6].a[i]);
      Fs3[i] := s.m1 *  abs(Kpoint[7].a[i]);

      als1[i] := Kpoint[5].psi[i] - pi;
      als2[i] := Kpoint[6].psi[i] - pi;
      als3[i] := Kpoint[7].psi[i] - pi;

      s.Fs2[i] := Fs1[i];
      s.Fs3[i] := Fs2[i];
      s.Fs4[i] := Fs3[i];
      s.als2[i] := als1[i];
      s.als3[i] := als2[i];
      s.als4[i] := als3[i];

      R21[i] := (s.G1*ls2*cos(fi2[i])+s.G1*ls2*cos(fi3[i])+s.GAB*ls1*cos(fi[i])
      -Fs1[i]*ls1*sin(als1[i]-fi[i])-Fs2[i]*ls2*sin(als2[i]-fi2[i])-Fs3[i]*ls2*sin(als3[i]-fi3[i])
      -R47[i]*l1*sin(al47[i]-fi3[i])-R35[i]*l1*sin(al35[i]-fi2[i])+Is1*eps1[i]+2*Is2*eps1[i])/Li[i];

      al21[i] := fi[i] - sign(R21[i])*Pi/2;

      Kpoint[0].Rji[i] := R21[i];
      Kpoint[0].alfaji[i] := al21[i];

      // Link 1
      Link[0].g := s.GAB;
      Link[0].fs[i] := Fs1[i];
      Link[0].alfa[i] := als1[i];
      Link[0].Is1[i] := Is1;
      // Link 1
      Link[1].g := s.G1;
      Link[1].fs[i] := Fs2[i];
      Link[1].alfa[i] := als2[i];
      Link[1].Is1[i] := Is2;
      // Link 1
      Link[2].g := s.G1;
      Link[2].fs[i] := Fs3[i];
      Link[2].alfa[i] := als3[i];
      Link[2].Is1[i] := Is2;
    end;
end;

end.
