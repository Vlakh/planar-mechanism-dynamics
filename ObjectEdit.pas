unit ObjectEdit;

interface

uses  System.Classes, Math, System.SysUtils, GDIPAPI, GDIPOBJ, KinematicObjects, Mehanism;



type TSaving=record

  MehanismName : string;
  AA, BB,W,H,S,L1, L2, L3, L4, L5, Xs, a, b,
  Ls1, Ls2, Ls3, Ls4, Ls5, LsAB, LsCrank, LCut,
  Ss, alfa, n, ksi, dif, HP, Ymax, Ymin, Xmin, Xmax,FormX1,FormY1 :  double;
  Lcrank, LAB, c : double;
  mCrank, mAB, m1, m2, m3, m4, m5, g, F : double;
  Fs2, Fs3, Fs4, Fs5, Fs6, Fs7, Fs8, Fs9, Fs10, Fs11, Fs12 : array [0..359] of double;
  alS2,alS3, alS4, alS5, alS6, alS7, alS8, alS9, alS10, alS11 , alS12 : array [0..359] of double;
  GCrank, GAB, G1, G2, G3, G4, G5 : double;
  Y3, X3, Fzr, Mzr, R12, R23, R35, R30,
  R610, R54, R56, R60, R78, R47, R80, R98, R89, R106, R110, R120, R911, R1012: array [0..359] of double;
  ak, bk, ck, y2, x2, fi3, mu : array [0..359] of double;
  A2v,A3v,A4v,A5v,A6v,A7v, Bv, Cvid, Dv : double;
  A2n,A3n,A4n,A5n,A6n,A7n, Bn, Cn, Dn : double;
  Xzpr, Yzpr, Lzpr1,Lzpr2, LzprMin, fiMin : double;
  Izpr, ifimin : integer;
  fiVid1, fiVid2, fiVidFaz, fiVP1, fiVP2, fiVPFaz,
  fiNP1, fiNP2, fiNPFaz, fiNab1, fiNab2, fiNabFaz : integer;
  ZPRnab, ZPRvid : integer;
  k : double;
  ifVid, ifNAb : boolean;
  imax, iMin : integer;
  X : integer;
  Y : integer;
  itemindex : integer;
  fi : integer;
  scale : double;
  scaleMeh : double;
  index : integer;
  zG : integer;
  X0 : double;
  Y0 : double;
  graphic : integer;
  points, links : integer;
  PointDetect : boolean;
  LinkDetect : boolean;
  AddPointL : double;
  IsDraggingMode : boolean;
  IsDragging : boolean;
  X_Drag_Start : double;
  Y_Drag_Start : double;
  X_Drag_Start_ : double;
  Y_Drag_Start_ : double;
  X_Drag : double;
  Y_Drag : double;
  StepGrid : double;
  AddToPoint : TObject;
  AddTolink : TObject;
  Click : boolean;
  AutoCenter : boolean;
  EditZG : boolean;
  reverse : boolean;
  Sright : boolean;
  konturRight : boolean;
  link5 : boolean;
  radius : boolean;
  dimension : boolean;
  StopFind : boolean;
  ifZPRNab : boolean;
  ShowMu : boolean;
  ShowAng : boolean;
  ShowCenter : boolean;
  ifnp, ifVP : boolEAN;
  ifCoulisa : boolean;
  ICutStart : integer;
  ICutEnd : integer;
  ifCenterPoint : boolean;
end;

procedure Synthesis;
procedure testCAM(ii : integer; fi_min, fi_max : double);
procedure Draw(i: Integer;
      G : TGPGraphics;
      GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen : TGPPen;
      GrayBrush, WhiteBrush, BlackBrush, BlueBrush : TGPSolidBrush;
      F6, F8 : TGPFont);

var
  S : TSaving;
  MainObjectList,
  MainLinkList, MainPointList, CenterPoints : TStringList;

implementation

uses Main, KinematicPair;

procedure Synthesis;
var I, n, diff : integer;
fi, deg,lob, lcd, lbb, Beta, gama : double;
x1, y1, x2, y2, x3, y3, x4, y4, x5, y5, fi2, fi3,fi4,
Lm, Zx, zY, Ksi, Xe, Ye, Eks, ze, Fim  : array [0..359] of double;
begin
  s.L4 := s.H -s.L3;
  s.a := s.W/2;
  beta := arccos( (sqr(s.l3)+sqr(s.H - s.S)-sqr(s.L4))/(2*s.L3*(s.H-s.S)) );
  lbb := sqrt(2*sqr(s.l3)-2*sqr(s.l3)*cos(beta));
  gama := (pi - beta)/2;
  lob := (s.a*sin(pi/2))/(sin(gama));
  s.L1 := lbb/2;
  s.L2 := lob - s.L1;
  s.b := s.L3 - sqrt( sqr(lob) - sqr(s.a) );
  s.alfa := gama * 2;
  FormMain.LabelL1.Caption := 'Довжина привідної ланки = ' + FloatToStr(s.L1);
  FormMain.LabelL2.Caption := 'Довжина шатуна = ' + FLoattoStr(s.L2);
  FormMain.LabelL4.Caption := 'Довжина коромисла = ' + FloatToStr(s.L4);
  FormMain.Labelb.Caption := 'Висота опори приводу= ' + FloatToStr(s.b);
  FormMain.Labelalfa.Caption := 'Кут розмаху = ' + FloatToStr(RadToDeg(s.alfa));
  // Forces
  s.g:=9.8;
  s.GCrank := s.mCrank * s.g;
  s.GAB := s.mAB * s.g;
  s.G1 := s.m1 * s.g;
  s.G2 := s.m2 * s.g;
  s.G3 := s.m3 * s.g;
  s.G4 := s.m4 * s.g;
  s.G5 := s.m5 * s.g;
end;

procedure testCAM(ii : integer; fi_min, fi_max : double);
var SS : double;
begin
  if (fi_min > fi_max) then
		begin
			sS := ((359 - fi_min)+fi_max);
			if (fi_max = 0) then
			begin
			   if (ii >= fi_min)  then
			      s.k := (ii - fi_min)/sS
			   else
				  s.k := (fi_min - ii)/(359 - sS);
			end
			else
			begin
			   if (ii < fi_min) and (ii >= fi_max)  then
				   s.k := (fi_min - ii)/(359-sS)
			   else
			   begin
				   if (ii >= fi_min) then
					 s.k := (ii-fi_min)/sS
				   else
				     s.k := ((ss-fi_max)+ii)/sS;
			   end ;
			end ;
		end
		else
		begin
			sS := fi_max-fi_min;
			if (ii >= fi_min) and (ii < fi_max) then
				s.k := (ii-fi_min)/sS
			else
			begin
				if (fi_min = 0) then
				begin
				  sS := 360-fi_max;
				  s.k := (359 - ii)/sS;
			  end
				else
				begin
				  if (ii >= 0) and (ii < fi_min )  then
					  s.k := (fi_min - ii)/(359 - sS)
             else
					  s.k := (359 - ii + fi_min)/(359-sS);
				end;
			end;
	end;
end;

procedure Draw(i: Integer;
      G : TGPGraphics;
      GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen : TGPPen;
      GrayBrush, WhiteBrush, BlackBrush, BlueBrush : TGPSolidBrush;
      F6, F8 : TGPFont);
var
  P, GP, PDash : TGPPen;
  angle : double;
  ifRight : boolean;
  ii : Integer;
  x,y : array [0..100] of double;
begin

  g := TGPGraphics.Create(cv.Handle);
  g.TranslateTransform(s.X0, s.y0);
  P := BlackPen2;
  GP := BlackPen2;
  PDash := RedPen;
  PDash.SetDashStyle(DashStyle.DashStyleDashDot);
  PDash.SetWidth(0.1);
  G.DrawLine(PDash, 0, mmtopix(s.b*s.scale), 0, -mmtopix((s.h-s.b)*s.scale)-550*s.scale);
  G.DrawLine(PDash, -mmtopix((s.L1+15)*s.scale), 0, mmtopix((s.L1+15)*s.scale), 0);
  G.DrawLine(PDash, -mmtopix(s.Xmin*s.scale), mmtopix(s.b*s.scale), -mmtopix(s.Xmin*s.scale),
      -mmtopix((s.YMAX+15)*s.scale));
  G.DrawLine(PDash, mmtopix(s.Xmin*s.scale), mmtopix(s.b*s.scale), mmtopix(s.Xmin*s.scale),
      -mmtopix((s.YMAX+15)*s.scale));
  PDash.SetDashStyle(DashStyle.DashStyleDash);
  PDash.SetWidth(0.1);
  PDash.SetColor(MakeColor(255, 0, 0, 255));
  //=================================================================================
  //                               Кривошип
  //=================================================================================
  X[0] := mmtopix(TKinematicPair(MainPointList.Objects[0]).X[i]*s.scale);
  Y[0] := -mmtopix(TKinematicPair(MainPointList.Objects[0]).Y[i]*s.scale);
  g.DrawEllipse(PDash, 0-mmtopix(s.Lcrank*s.scale), 0-mmtopix(s.Lcrank*s.scale) ,
      mmtopix(2*s.Lcrank*s.scale),mmtopix(2*s.Lcrank*s.scale));
  //  Ланка
  G.DrawLine(p, 0, 0, x[0], y[0]);
  //  Опора
  Ground(WhiteBrush, P,G ,0, 0);
  if s.ifCoulisa then
  begin

  end else
  begin
    //=================================================================================
    //                               Група Ассура 1_2
    //=================================================================================
    X[1] := mmtopix(TKinematicPair(MainPointList.Objects[1]).X[i]*s.scale);
    Y[1] := -mmtopix(TKinematicPair(MainPointList.Objects[1]).Y[i]*s.scale);
    X[2] := mmtopix(TKinematicPair(MainPointList.Objects[2]).X[i]*s.scale);
    Y[2] := -mmtopix(TKinematicPair(MainPointList.Objects[2]).Y[i]*s.scale);
    X[3] := mmtopix(TKinematicPair(MainPointList.Objects[3]).X[i]*s.scale);
    Y[3] := -mmtopix(TKinematicPair(MainPointList.Objects[3]).Y[i]*s.scale);
    //  Ланка 1
    G.DrawLine(p, x[0], y[0], x[1], y[1]);
    //  Ланка 2
    G.DrawLine(p, x[1], y[1], x[2], y[2]);
    //  Ланка 3
    G.DrawLine(p, x[2], y[2], x[3], y[3]);
  end;
  g.Free;
end;

initialization
  MainObjectList := TStringList.Create;
  MainPointList := TStringList.Create;
  MainLinkList := TStringList.Create;
  CenterPoints := TStringList.Create;
finalization
  MainObjectList.Free;
  MainPointList.Free;
  MainlinkList.Free;
  CenterPoints.Free;

end.
