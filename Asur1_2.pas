unit Asur1_2;

interface

uses
    Mehanism, kinematicPair, Link, Math, System.SysUtils, Dialogs, Classes,
    GDIPAPI, GDIPOBJ, KinematicObjects, ObjectEdit, StdCtrls, MainOptions;

type

TAsur1_2 = class(TMehanism) //Група Ассура І вид
public
  L1, L2, Ls1, Ls2, m1, m2, Is1, Is2 : double;
  X : array [0..359] of double;
  Y : array [0..359] of double;
  fi1, fi2, fi3, om1, om2, om3, eps1, eps2, eps3,
   Fs1, Fs2, Fs3, als1, als2, als3 : array [0..359] of double;
  L1mass, L2mass : double;
  link : array [0..100] of TLink;
  KPoint : array [0..100] of TKinematicPair;
  Beta :array [0..360] of double; //кут бета
  Lmh :array [0..360] of double;
  mu :array [0..360] of double;
  delta :array [0..360] of double; // кут дельта
  CentreMass1, CentreMass2 : boolean;
  zG, ifleft : boolean;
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

constructor TAsur1_2.Create;
var i : integer;
begin
  kind := 'Asur1';
  name := 'Група Ассура 1';
  L1 := 50;
  L2 := 50;
  m1 := 1;
  m2 := 1;
  S.index := S.index +1;
  zg := true;
  index := S.index;
  links := 2;
  points := 7;
  objects := 1;
  // Кінематична пара 1
  kpoint[0] :=  TKinematicPair.Create;
  kpoint[0].Links := kpoint[0].Links + 1;
  kpoint[0].mainLINK := 0;
  // Кінематична пара 2
  kpoint[1] := TKinematicPair.Create;
  kpoint[1].Links := kpoint[1].Links + 1;
  MainPointList.AddObject(kpoint[1].name + IntToStr(MainPointList.Count+1),kpoint[1]);
  kpoint[1].mainLINK := 1;
  kpoint[1].name := 'Точка' + IntToStr(MainPointList.Count);
  // Кінематитчна пара 3
  kpoint[2] := TKinematicPair.Create;
  kpoint[2].Links := kpoint[2].Links + 1;
  //MainPointList.AddObject(kpoint[2].name + IntToStr(MainPointList.Count+1),kpoint[2]);
  kpoint[2].mainLINK := 1;
  // Кінематитчна пара 4
  kpoint[3] := TKinematicPair.Create;
  kpoint[3].Links := kpoint[3].Links + 1;
  MainPointList.AddObject(kpoint[3].name + IntToStr(MainPointList.Count+1),kpoint[3]);
  kpoint[3].mainLINK := 1;
  // Центр мас АВ
  kpoint[4] := TKinematicPair.Create;
  kpoint[4].Links := kpoint[4].Links + 1;
  Centerpoints.AddObject(kpoint[4].name + IntToStr(Centerpoints.Count+1),kpoint[4]);
  kpoint[4].mainLINK := 1;
  kpoint[4].name := 'Точка' + IntToStr(Centerpoints.Count);
  // Центр мас BC
  kpoint[5] := TKinematicPair.Create;
  kpoint[5].Links := kpoint[5].Links + 1;
  Centerpoints.AddObject(kpoint[5].name + IntToStr(Centerpoints.Count+1),kpoint[5]);
  kpoint[5].mainLINK := 1;
  kpoint[5].name := 'Точка' + IntToStr(Centerpoints.Count);
  // Центр мас CD
  kpoint[6] := TKinematicPair.Create;
  kpoint[6].Links := kpoint[6].Links + 1;
  Centerpoints.AddObject(kpoint[6].name + IntToStr(Centerpoints.Count+1),kpoint[6]);
  kpoint[6].mainLINK := 1;
  kpoint[6].name := 'Точка' + IntToStr(Centerpoints.Count);
  // Ланка 1
  link[0] :=  TLink.Create(kpoint[0],kpoint[1]);
  link[0].name := 'Ланка' + IntToStr(MainLinkList.Count+1);
  MainLinklist.AddObject(IntToStr(MainLinkList.Count+1), Link[0]);
  // Ланка 2
  link[1] :=  TLink.Create(kpoint[2],kpoint[1]);
  link[1].name := 'Ланка' + IntToStr(MainLinkList.Count+1);
  MainLinklist.AddObject(IntToStr(MainLinkList.Count+1), Link[1]);
  // Ланка 3
  link[2] :=  TLink.Create(kpoint[3],kpoint[2]);
  link[2].name := 'Ланка' + IntToStr(MainLinkList.Count+1);
  MainLinklist.AddObject(IntToStr(MainLinkList.Count+1), Link[2]);
  kpoint[1].Link[0] := link[1];
  kpoint[1].Link[1] := link[0];
  kpoint[1].Startpoint := kpoint[2];
  kpoint[1].mainLINK := 1;
  kpoint[2].Link[0] := link[1];
  kpoint[2].Startpoint := kpoint[2];
  kpoint[2].mainLINK := 1;
  kpoint[2].ground := true;
  kpoint[3].Link[0] := link[1];
  kpoint[3].Startpoint := kpoint[2];
  kpoint[3].mainLINK := 1;
  With FormMain.TreeObjects do
  begin
    Items.AddChildObject(Items[0],'Група Ассура 1', Self);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[1]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[2]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[3]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[4]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[5]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count), kpoint[6]);
  end;
end;

procedure TAsur1_2.Delete;
Var I : integer;
begin
  s.index := s.index - 1;
  for I := 0 to points - 2 do
    MainPointList.Delete(MainPointList.Count - 1);
  FormMain.TreeObjects.Items.Item[0].Item[index - 1].Delete;
end;

procedure TAsur1_2.Calibration;
var
  I : integer;
  LmhMin, LmhMax : double;
  Lm, L4 : double;
begin
  with   FormMain do
    begin
        LmhMin := L1;
        for I := 0 to 359 do
        begin
          Lmh[i]:=sqrt(sqr(KPoint[2].X[i]-KPoint[0].X[i])+sqr(KPoint[2].y[i]-KPoint[0].Y[i]));
            if Lmh[i] > LmhMax then
               LmhMax := Lmh[i];
            if Lmh[i] < LmhMin then
               LmhMin := Lmh[i];
        end;
        Lm := (LmhMax - LmhMin)/2;
        L4 := LmhMin + Lm;
        if (Lm+l4 >= L1 + L2) then
            L1 := L1+2;
        if (Lm + l1 >= L2 + l4) then
            L2 := L2+2;
    end;
end;

procedure TAsur1_2.ShowParams;
var i : integer;
begin
 { with   FormMain do
    begin
      PropertyPages.ActivePage := 'Asur1';
      TabParams.Tabs.Clear;
      BtnPropertyOk.Enabled := true;
      Asur1EditL1.Text := FloatToStr(RoundTo(L1,-2));
      Asur1EditL2.Text := FloatToStr(RoundTo(L2,-2));
      Asur1Editm1.Text := FloatToStr(m1);
      Asur1Editm2.Text := FloatToStr(m2);
      Asur1EditX.Text := FloatToStr(RoundTo(KPoint[2].x[0],-2));
      Asur1EditY.Text := FloatToStr(RoundTo(KPoint[2].y[0],-2));
      if Dimensions then
        Asur1CBoxDimensions.Checked := true
        else
        Asur1CBoxDimensions.Checked := false;
      if Kinematics then
        Asur1CBoxKinematics.Checked := true
          else
        Asur1CBoxKinematics.Checked := false;
      if Zg then
        Asur1CBoxZg.Checked := true
          else
        Asur1CBoxZg.Checked := false;
    end;       }
end;

procedure TAsur1_2.EnterParams;
var i : integer;
begin
 { with   FormMain do
    begin
      L1 :=  StrToFloat(Asur1EditL1.Text);
      L2 :=  StrToFloat(Asur1EditL2.Text);
      m1 :=  StrToFloat(Asur1Editm1.Text);
      m2 :=  StrToFloat(Asur1Editm2.Text);
      if not building then
      begin
        KPoint[2].X[0] := StrToFloat(Asur1EditX.Text);
        KPoint[2].Y[0] := StrToFloat(Asur1Edity.Text);
      end;
      if Asur1CBoxDimensions.Checked = true then
         Dimensions := true
         else
         Dimensions := false;
       if Asur1CBoxKinematics.Checked then
        Kinematics := true
          else
        Kinematics := false;
       if Asur1CBoxZg.Checked then
        Zg := true
          else
        Zg := false;

    end;    }
end;


procedure TAsur1_2.Calculate;
var i, ii : integer;
x1, y1, x2, y2, x3, y3, x4, y4, v, a, gama, psi : array [0..359] of double;
begin
  for i := 0 to 359 do
  begin
    if not building then
      calibration;
    // Дані 1-ї точки
    l1 := s.lAB/1000;
    l2 := s.L1/1000;
    ls1 := s.LsAB/1000;
    Ls2 := s.Ls1/1000;
    m1 := s.mAB;
    m2 := s.m1;
    x1[i] := KPoint[0].X[i];
    y1[i] := KPoint[0].y[i];
    v[i]  := KPoint[0].v[i];
    a[i]  := KPoint[0].a[i];
    gama[i] := KPoint[0].gama[i];
    psi[i]  := KPoint[0].psi[i];
    // Координати 3-ї точки
//    if ifleft then
//      x3[i] := -s.a
//        else
//      x3[i] := s.a;
    x3[i] := 0;
    y3[i] := s.c/1000;
    KPoint[2].X[i] := x3[i];
    KPoint[2].y[i] := y3[i];
    Beta[i]:=arctan2((Y3[i]-Y1[i]),(X3[i]-X1[i]));
    Lmh[i]:=sqrt(sqr(X3[i]-X1[i])+sqr(Y3[i]-Y1[i]));
    if building then
      if Lmh[i] > L1 + l2 then
      begin
        L1 := Lmh[i] - l2;
        showparams;
      end;
    mu[i]:=arccos((sqr(l1)+sqr(l2)-sqr(Lmh[i]))/(2*l1*l2));
    delta[i]:=arccos((sqr(l1)+sqr(Lmh[i])-sqr(l2))/(2*l1*Lmh[i]));
    if Zg = false then
    begin
      fi1[i]:= (beta[i] - delta[i]);
      fi2[i]:= beta[i]-(delta[i]+mu[i]);
    end else
    begin
      fi1[i]:=beta[i]+delta[i];
      fi2[i]:=beta[i]+(delta[i]+mu[i]);
    end;
    om1[i]:=(V[i]*cos(fi2[i]-gama[i]))/(l1*sin(fi1[i]-fi2[i]));
    om2[i]:=(V[i]*cos(fi1[i]-gama[i]))/(l2*sin(fi1[i]-fi2[i]));
    eps1[i]:=(a[i]*cos(psi[i]-fi2[i])+sqr(om2[i])*l2-sqr(om1[i])*l1*cos(fi1[i]-fi2[i]))/(l1*sin(fi1[i]-fi2[i]));
    eps2[i]:=(a[i]*cos(psi[i]-fi1[i])-sqr(om1[i])*l1+sqr(om2[i])*l2*cos(fi1[i]-fi2[i]))/(l2*sin(fi1[i]-fi2[i]));
    // Точка 2
    Kpoint[1].x[i] := Kpoint[0].x[i]+l1*cos(fi1[i]);
    Kpoint[1].y[i] := Kpoint[0].y[i]+l1*sin(fi1[i]);
    Kpoint[1].V[i] := l2*abs(om2[i]);
    Kpoint[1].a[i] := l2*sqrt(sqr(sqr(om2[i]))+sqr(Eps2[i]));
    Kpoint[1].gama[i] := fi2[i]+sign(om2[i])*pi/2;
    Kpoint[1].psi[i] := fi2[i]-pi-arctan(eps2[i]/sqr(om2[i]));
    // Точка 3
    fi3[i] := fi2[i] + s.alfa;
    x4[i] := l2*cos(fi3[i])+x3[i];
    y4[i] := l2*sin(fi3[i])+y3[i];
    Kpoint[3].x[i] := x4[i];
    Kpoint[3].y[i] := y4[i];
    Kpoint[3].V[i] := l2*abs(om2[i]);
    Kpoint[3].a[i] := l2*sqrt(sqr(sqr(om2[i]))+sqr(Eps2[i]));
    Kpoint[3].gama[i] := Kpoint[1].gama[i]+s.alfa;
    Kpoint[3].psi[i] := Kpoint[1].psi[i]+s.alfa;
    // Центр мас АВ
    Kpoint[4].psi[i] := arctan2(a[i]*sin(psi[i])-sqr(om1[i])*LS1*sin(fi1[i])+eps1[i]*LS1*cos(fi1[i]), a[i]*cos(psi[i])-sqr(om1[i])*LS1*cos(fi1[i])-eps1[i]*LS1*sin(fi1[i]));
    Kpoint[4].x[i] := Kpoint[0].x[i]+ls1*cos(fi1[i]);
    Kpoint[4].y[i] := Kpoint[0].y[i]+ls1*sin(fi1[i]);
    Kpoint[4].a[i] := (a[i]*sin(psi[i])-sqr(om1[i])*LS1*sin(fi1[i])+eps1[i]*LS1*cos(fi1[i]))/sin(Kpoint[4].psi[i]);
    Kpoint[4].gama[i] := arctan2(v[i]*sin(gama[i])+om1[i]*ls1*cos(fi1[i]),v[i]*cos(gama[i])-om1[i]*ls1*sin(fi1[i]));
    Kpoint[4].V[i] := (v[i]*sin(gama[i])+om1[i]*LS1*cos(fi1[i]))/sin(Kpoint[4].gama[i]);
    // Центр мас BC
    Kpoint[5].psi[i] :=  Kpoint[1].psi[i];
    Kpoint[5].x[i] := Kpoint[2].x[i]+ls2*cos(fi2[i]);
    Kpoint[5].y[i] := Kpoint[2].y[i]+ls2*sin(fi2[i]);
    Kpoint[5].a[i] := ls2*sqrt(sqr(sqr(om2[i]))+sqr(Eps2[i]));
    Kpoint[5].gama[i] := Kpoint[1].gama[i];
    Kpoint[5].V[i] := ls2*abs(om2[i]);
    // Центр мас CD
    Kpoint[6].psi[i] :=  Kpoint[1].psi[i]+s.alfa;
    Kpoint[6].x[i] := Kpoint[2].x[i]+ls2*cos(fi3[i]);
    Kpoint[6].y[i] := Kpoint[2].y[i]+ls2*sin(fi3[i]);
    Kpoint[6].a[i] := ls2*sqrt(sqr(sqr(om2[i]))+sqr(Eps2[i]));
    Kpoint[6].gama[i] := Kpoint[1].gama[i]+s.alfa;
    Kpoint[6].V[i] := ls2*abs(om2[i]);
    //Ланка 1
    Link[0].L := L1;
    Link[0].fi[i] := fi1[i];
    Link[0].om[i] := om1[i];
    Link[0].eps[i] := eps1[i];
    Link[0].StartPoint := Kpoint[0];
    //Ланка 2
    Link[1].L := L2;
    Link[1].fi[i] := fi2[i];
    Link[1].om[i] := om2[i];
    link[1].STartPoint := kpoint[2];
    Link[1].eps[i] := eps2[i];
    //Ланка 3
    Link[2].L := L2;
    Link[2].fi[i] := fi3[i];
    Link[2].om[i] := om2[i];
    link[2].STartPoint := kpoint[3];
    Link[2].eps[i] := eps2[i];
  end;
end;


procedure TAsur1_2.Kinetostatik;
var I : integer;
   Lcs2, Lcs1 : double;
   SMCv, SMAv, SFxv, SFyv,R35, al35,R47, al47,
   SF3xv, SF3yv, SF2xv, SF2yv, x23, y23, R23,
   al23, x21, y21, R21, al21, x30, y30, R30, al30 : array [0..359] of double;
begin
  for I := 0 to 359 do
    begin
      Kpoint[1].Rij[i] := Kpoint[1].Rji[i];
      Kpoint[1].alfaij[i] := Kpoint[1].alfaji[i] - pi;

      Kpoint[3].Rij[i] := Kpoint[3].Rji[i];
      Kpoint[3].alfaij[i] := Kpoint[3].alfaji[i] - pi;

      R35[i] :=  abs(Kpoint[1].Rij[i]);
      al35[i] :=  Kpoint[1].alfaij[i];

      R47[i] :=  abs(Kpoint[3].Rij[i]);
      al47[i] :=  Kpoint[3].alfaij[i];

      //s.al25[i] :=al25[i];

      Lcs2 := Ls2;

      Is1 := s.mAB*l1*l1/12;
      Is2 := s.m1*l2*l2/12;

      Fs1[i] := s.mAB *  abs(Kpoint[4].a[i]);
      Fs2[i] := s.m1 *  abs(Kpoint[5].a[i]);
      Fs3[i] := s.m1 *  abs(Kpoint[6].a[i]);

      als1[i] := Kpoint[4].psi[i] - pi;
      als2[i] := Kpoint[5].psi[i] - pi;
      als3[i] := Kpoint[6].psi[i] - pi;

      s.Fs2[i] := Fs1[i];
      s.Fs3[i] := Fs2[i];
      s.Fs4[i] := Fs3[i];
      s.als2[i] := als1[i];
      s.als3[i] := als2[i];
      s.als4[i] := als3[i];

      SMCv[i]:=-s.G1*Ls2*cos(fi2[i])-s.G1*Ls2*cos(fi3[i])+FS2[i]*LS2*sin(alS2[i]-fi2[i])+FS3[i]*LS2*sin(alS3[i]-fi3[i])
               -(eps2[i]*Is2+eps2[i]*Is2)+R35[i]*l2*sin(al35[i]-fi2[i])+R47[i]*l2*sin(al47[i]-fi3[i]);
      SMAv[i]:=-s.GAB*Ls1*cos(fi1[i])+FS1[i]*Ls1*sin(alS1[i]-fi1[i])-eps1[i]*Is1;

      x23[i]:=(l1*cos(fi1[i])*SMCv[i]+l2*cos(fi2[i])*SMAv[i])/l1/l2/sin(fi1[i]-fi2[i]);
      y23[i]:=(l1*sin(fi1[i])*SMCv[i]+l2*sin(fi2[i])*SMAv[i])/l1/l2/sin(fi1[i]-fi2[i]);

      R23[i]:=sqrt(sqr(x23[i])+sqr(y23[i]));
      al23[i]:=arctan2(y23[i],x23[i]);
      s.R23[i] := R23[i];

      Kpoint[1].Rji[i] := R23[i];
      Kpoint[1].alfaji[i] := al23[i];

      // additional point

//      x23i[i]:=(l1*cos(fi1[i])*SMCv[i]+l2*cos(fi3[i])*SMAv[i])/l1/l2/sin(fi1[i]-fi3[i]);
//      y23i[i]:=(l1*sin(fi1[i])*SMCv[i]+l2*sin(fi3[i])*SMAv[i])/l1/l2/sin(fi1[i]-fi3[i]);
//      R23i[i]:=sqrt(sqr(x23i[i])+sqr(y23i[i]));
//      al23i[i]:=arctan2(y23i[i],x23i[i]);
//
//      Kpoint[3].Rji[i] := R23i[i];
//      Kpoint[3].alfaji[i] := al23i[i];
      //==============================

      SF2xv[i]:=FS1[i]*cos(alS1[i]);
      SF2yv[i]:=-s.GAB+FS1[i]*sin(alS1[i]);
      x21[i]:=-x23[i]-SF2xv[i];
      y21[i]:=-y23[i]-SF2yv[i];
      R21[i]:=sqrt(sqr(x21[i])+sqr(y21[i]));
      al21[i]:=arctan2(y21[i],x21[i]);

      Kpoint[0].Rji[i] := R21[i];
      Kpoint[0].alfaji[i] := al21[i];

      SF3xv[i]:=FS2[i]*cos(alS2[i])+R35[i]*cos(al35[i]);
      SF3yv[i]:=-s.G1+ FS2[i]*sin(alS2[i])+R35[i]*sin(al35[i]);
      x30[i]:=x23[i]-SF3xv[i];
      y30[i]:=y23[i]-SF3yv[i];
      R30[i]:=sqrt(sqr(x30[i])+sqr(y30[i]));
      al30[i]:=arctan2(y30[i],x30[i]);

      Kpoint[2].Rij[i] := R30[i];
      Kpoint[2].alfaij[i] := al30[i];
      // links
      Link[0].g := s.GAB;
      Link[0].fs[i] := Fs1[i];
      Link[0].alfa[i] := als1[i];
      Link[0].Is1[i] := Is1;

      Link[1].g := s.G1;
      Link[1].fs[i] := Fs2[i];
      Link[1].alfa[i] := als2[i];
      Link[1].Is1[i] := Is2;

      Link[2].g := s.G1;
      Link[2].fs[i] := Fs3[i];
      Link[2].alfa[i] := als3[i];
      Link[2].Is1[i] := Is2;
    end;
end;
//=============================================================================
// ПРОРИСОВка
//=============================================================================
procedure TAsur1_2.KinematicScheme(i: Integer;
      G : TGPGraphics;
      GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen : TGPPen;
      GrayBrush, WhiteBrush, BlackBrush, BlueBrush : TGPSolidBrush;
      F6, F8 : TGPFont);
var
 // g : TGPGraphics;
  ii : Integer;
  P, GP : TGPPen;
  angle : double;
  ifRight : boolean;
begin
//  calculate;
  g := TGPGraphics.Create(cv.Handle);

  // Якщо група виділена
  if Self.selected then
    begin
     P := BluePen;
     GP := RedPen;
     if CentreMass1 then
        g.FillEllipse(BlueBrush, x[1]-3.5, y[1]-3.5 ,7 ,7);
    end
       else
    begin
     P := BlackPen2;
     GP := BlackPen2;
     if CentreMass1 then
        g.FillEllipse(BlackBrush, x[1]-3.5, y[1]-3.5 ,7 ,7);
    end;

    g.TranslateTransform(s.X0, s.y0);

    X[0] := mmtopix(kpoint[0].X[i]*s.scale*1000);
    Y[0] := -mmtopix(kpoint[0].Y[i]*s.scale*1000);

    X[1] := mmtopix(kpoint[1].X[i]*s.scale*1000);
    Y[1] := -mmtopix(kpoint[1].Y[i]*s.scale*1000);

    X[2] := mmtopix(kpoint[2].X[0]*s.scale*1000);
    Y[2] := -mmtopix(kpoint[2].Y[0]*s.scale*1000);
    // Для розмірів
    X[3] := mmtopix(l1/3*cos(fi1[i])*s.scale*1000);
    Y[3] := -mmtopix(l1/3*sin(fi1[i])*s.scale*1000);
    //
    X[4] := mmtopix(l2/3*cos(fi2[i])*s.scale*1000);
    Y[4] := -mmtopix(l2/3*sin(fi2[i])*s.scale*1000);
    // Для розмірів кута тиску
    X[5] := mmtopix(l1/3*cos(fi1[i])*s.scale*1000);
    Y[5] := -mmtopix(l1/3*sin(fi1[i])*s.scale*1000);
    //
    X[6] := mmtopix(l1/3*cos(fi2[i])*s.scale*1000);
    Y[6] := -mmtopix(l1/3*sin(fi2[i])*s.scale*1000);
    // Друга ланка
    X[7] := mmtopix(kpoint[3].X[i]*s.scale*1000);
    Y[7] := -mmtopix(kpoint[3].Y[i]*s.scale*1000);
    // Center of Mass
    X[8] := mmtopix(kpoint[4].X[i]*s.scale*1000);
    Y[8] := -mmtopix(kpoint[4].Y[i]*s.scale*1000);

    X[9] := mmtopix(kpoint[5].X[i]*s.scale*1000);
    Y[9] := -mmtopix(kpoint[5].Y[i]*s.scale*1000);

    X[10] := mmtopix(kpoint[6].X[i]*s.scale*1000);
    Y[10] := -mmtopix(kpoint[6].Y[i]*s.scale*1000);
  // Ланка 1
  G.DrawLine(p, x[0], y[0], x[1], y[1]);
  // Шарнір 1
  if not (kpoint[0].links >1) then
  begin
    g.FillEllipse(whitebrush, x[0]-5, y[0]-5 ,10 ,10);
    g.DrawEllipse(P, x[0]-5, y[0]-5 ,10 ,10);
  end else
    g.FillEllipse(whitebrush, x[0]-3, y[0]-3 ,6 ,6);
  // Ланка 2
  G.DrawLine(p, x[1], y[1], x[2], y[2]);
  // Ланка 3
  G.DrawLine(p, x[2], y[2], x[7], y[7]);
  // Шарнір 2
  g.FillEllipse(whitebrush, x[1]-5, y[1]-5 ,10 ,10);
  g.DrawEllipse(P, x[1]-5, y[1]-5 ,10 ,10);
  // Шарнір 3
  g.FillEllipse(whitebrush, x[7]-5, y[7]-5 ,10 ,10);
  g.DrawEllipse(P, x[7]-5, y[7]-5 ,10 ,10);
  // Шарнір 2
//  if building then
//  begin
//    g.FillEllipse(whitebrush, x[1]-5, y[1]-5 ,10 ,10);
//    g.DrawEllipse(P, x[1]-5, y[1]-5 ,10 ,10);
//  end;
  // Опора
  Ground(WhiteBrush, P,G ,x[2], y[2]);
  // Зварка
  g.DrawArc(P, -10+x[2], -10+y[2], 20, 20, 360 - radtodeg(link[1].fi[i])- radtodeg(s.alfa), radtodeg(s.alfa));
  g.DrawArc(P, -8+x[2], -8+y[2], 16, 16, 360 - radtodeg(link[1].fi[i])- radtodeg(s.alfa), radtodeg(s.alfa));
  g.DrawArc(P, -6+x[2], -6+y[2], 12, 12, 360 - radtodeg(link[1].fi[i])- radtodeg(s.alfa), radtodeg(s.alfa));
  g.DrawArc(P, -4+x[2], -4+y[2], 8, 8, 360 - radtodeg(link[1].fi[i])- radtodeg(s.alfa), radtodeg(s.alfa));
  //  Чи додається ланка
  if ifaddlink then
    SearchPoint(G,RedPen,WhiteBrush);
  //  Чи додається точка
  if ifaddPoint then
    SearchLink(G,RedPen,WhiteBrush);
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
         kpoint[ii].Scheme(i,G,P,BlackPen1,PinkPen,GreenPen, OrangePen,WhiteBrush, BlackBrush,F8);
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
    dimline(BlackPen1, F8,BlackBrush,G,x[0],y[0],x[1],y[1],
        MMToPix(L1*s.scale*1000),angle, ifRight, 'L2 = ', 20);
    // Ланка 2
    if fi2[i] < 0 then
      angle := 2*pi + fi2[i] else
      angle := fi2[i];
    if (angle > pi/2) and (angle < pi*3/2)
    then
      ifRight := true
        else
      ifRight := false;

    dimangle(BlackPen1,F8,BlackBrush, G, x[2],y[2], MMToPix(L2/3*s.scale*1000), 0, X[4], Y[4],
        angle, MMToPix(L2/3*s.scale*1000));
    dimline(BlackPen1, F8,BlackBrush,G,x[2],y[2],x[1],y[1],
        MMToPix(L2*s.scale*1000),angle, ifRight, 'L3 = ', 20);

  // КУТ МІЖ ЛАНКАМИ Обхід за контуром
    if zg then
    begin
      dimangleLinks(BlackPen1, F8, BlackBrush, G, x[1], y[1], -x[5], -y[5],
               -X[6], -Y[6], -mu[i], fi2[i] + pi, MMToPix(L1/3*s.scale*1000))
    end
    else
      dimangleLinks(BlackPen1, F8, BlackBrush, G, x[1], y[1], -x[5], -y[5],
               -X[6], -Y[6], mu[i], fi2[i]+ pi, MMToPix(L1/3*s.scale*1000));


  end;
  //Кінематика
  if selected then
  begin
    KinemArc(GreenPen, OrangePen, g,x[0],y[0], MMtoPix(0.66*L1*s.scale),link[0].fi[i], om1[i], Eps1[i]);
    KinemArc(GreenPen, OrangePen, g,x[2],y[2], MMtoPix(0.66*L2*s.scale),link[1].fi[i], om2[i], Eps2[i]);
  end;
  // Center of mass
  if s.ShowCenter then
  begin
    g.FillEllipse(BlueBrush, x[8]-3.5, y[8]-3.5 ,7 ,7);
    g.FillEllipse(BlueBrush, x[9]-3.5, y[9]-3.5 ,7 ,7);
    g.FillEllipse(BlueBrush, x[10]-3.5, y[10]-3.5 ,7 ,7);
  end;
  g.free;
end;

//=============================================================================
//=============================================================================

procedure TAsur1_2.AddPoint;
var i : integer;
begin
  points := points + 1;
  objects := objects + 1;
  With FormMain.TreeObjects do
  begin
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count+1),TKinematicPair.Create);
    kpoint[points-1] :=  TKinematicPair(Items.Item[0].Item[index -1].Item[objects - 1].Data);
    kpoint[points-1].name := 'Точка' + IntToStr(MainPointList.Count+1);
    kpoint[points-1].Startpoint := link[addtolink].STartPoint;
    kpoint[points-1].links := kpoint[points-1].links + 1;
    kpoint[points-1].link[kpoint[points-1].links - 1] := link[addtolink];
    if addtolink <= 1 then
        kpoint[points-1].mainLINK := addtolink
      else
        kpoint[points-1].mainLINK := link[addtolink].mainLINK;
    Items.Item[0].item[index-1].Expand(False);
  end;
  kpoint[points-1].l := s.AddPointL;
  kpoint[points-1].add := true;

  ifaddpoint := false;
  s.linkdetect := false;
  s.points := s.points + 1;

  MainPointList.AddObject(kpoint[points-1].name + ' (' + name + ')',kpoint[points-1]);
end;

procedure TAsur1_2.SearchLink(G:TGPGraphics;P :TGPPen; B :TGPSolidBrush);
var i, n : integer;
  Sx, Sy : double;
begin
  for n := 0 to Links-1 do
  begin
    for i := 0 to round(MMToPix(Link[n].L)) do
    begin
      sx := i*cos(Link[n].fi[s.fi]) + MMToPix(Link[n].STartPoint.X[s.fi]);
      sy := i*sin(Link[n].fi[s.fi])*s.zG + MMToPix(Link[n].STartPoint.Y[s.fi]);
      if (abs(sx*s.scale - s.X+s.X0 ) <=3) and (abs(-sy*s.scale - s.y + s.y0) <=3)  then
      begin
        g.FillEllipse(B, sx*s.scale-7.5, -sy*s.scale-7.5 , 15 ,15);
        g.DrawEllipse(P, sx*s.scale-7.5, -sy*s.scale-7.5, 15 ,15);
        s.linkdetect := true;
        s.AddPointL := PixToMM(i);
        addTOlink := n;
        break;
      end;
    end;
  end;
end;

procedure TAsur1_2.Searchpoint(G:TGPGraphics;P :TGPPen; B :TGPSolidBrush);
var i : integer;
sx, sy : double;
begin
  sx := MMtoPIX(25*cos(degtorad(s.fi+135)));
  sy := MMtoPIX(25*sin(degtorad(s.fi+135))*s.zG*s.scale);
  for I := 1 to Points-1 do
    begin
      if (abs(s.x - MMtoPIX(KPoint[i].X[s.fi])*s.scale - s.X0) <= 3)
        and
         (abs(s.y + MMtoPIX(KPoint[i].y[s.fi])*s.scale - s.y0) <= 3)
       then
       begin
         addTOPoint := i;
         g.DrawLine(P,  MMtoPIX(KPoint[i].X[s.fi])*s.scale, -MMtoPIX(KPoint[i].Y[s.fi])*s.scale, sx*s.scale + MMtoPIX(KPoint[i].X[s.fi]) *s.scale, -sy*s.scale-MMtoPIX(KPoint[i].Y[s.fi])*s.scale);
         g.FillEllipse(B, MMtoPIX(KPoint[i].X[s.fi])*s.scale-7.5, -MMtoPIX(KPoint[i].Y[s.fi])*s.scale-7.5 , 15 ,15);
         g.DrawEllipse(P, MMtoPIX(KPoint[i].X[s.fi])*s.scale-7.5, -MMtoPIX(KPoint[i].Y[s.fi])*s.scale-7.5, 15 ,15);
         s.pointdetect := true;
       end;
    end;
end;

procedure TAsur1_2.AddLink;
var i : integer;
begin
  links := links + 1;
  points := points + 1;
  objects := objects + 2;
  With FormMain.TreeObjects do
  begin
    /// Додаємо ланку
    Items.AddChildObject(Items.Item[0].Item[index -1],'Відрізок' + IntToStr(MainLinkList.Count+1),TLink.Create(Kpoint[addtopoint],TKinematicPair.Create ));
    /// Об'являємо ланку
    link[links-1] :=  TLink(Items.Item[0].Item[index -1].Item[objects - 2].Data);
    /// Об'являємо точку
    kpoint[points-1] :=  TKinematicPair(link[links-1].KPoint);
    Items.AddChildObject(Items.Item[0].Item[index -1],'Точка' + IntToStr(MainPointList.Count+1),kpoint[points-1]);
    Items.Item[0].item[index-1].Expand(False);
    // Ланка
    link[links-1].name := 'Відрізок' +  IntToStr(MainLinkList.Count+1);
    link[links-1].mainLINK := kpoint[addtopoint].mainLINK;
    /// Точка на створеній ланці
    kpoint[points-1].name := 'Точка' +  IntToStr(MainPointList.Count+1);
    kpoint[points-1].Startpoint := kpoint[2];
    kpoint[points-1].mainLINK := kpoint[points-1].mainLINK;
    kpoint[points-1].links := kpoint[points-1].links + 1;
    kpoint[points-1].link[kpoint[points-1].links - 1] := link[links-1];
    /// К-сть ланок у точці до якої додали ланку
    kpoint[addtopoint].links := kpoint[addtopoint].links + 1;
    kpoint[addtopoint].link[kpoint[addtopoint].links - 1] := link[links-1];
  end;
  ifaddlink := false;
  s.pointdetect := false;
  MainPointList.AddObject(KPoint[points-1].name + ' (' + name + ')',KPoint[points-1]);
  MainLinkList.AddObject(Link[links-1].name + ' (' + name + ')',Link[links-1]);
end;

end.
