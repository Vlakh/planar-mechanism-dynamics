unit Crank;

interface
uses
    Mehanism, kinematicPair, Link, Math, System.SysUtils, Dialogs, Classes,
    GDIPAPI, GDIPOBJ, KinematicObjects, ObjectEdit, StdCtrls, MainOptions;
type

TCrank = class(TMehanism) //Тягова ланка
public
  L, Is1, Lmass : double; //Lenth of link (L)
  m : double;
  Fzr, Mzr,Mzrb, Fs1, als1 :array [0..359] of double;
  X : array [0..359] of double;
  Y : array [0..359] of double;
  fi :  double; // Angle (Fi1)
  om : array [0..359] of double;  //Angular Speed (om)
  link : array [0..100] of TLink;
  KPoint : array [0..100] of TKinematicPair;
  procedure Calculate; override;
  procedure Kinetostatik; override;
  procedure KinematicScheme (i : integer;  G : TGPGraphics;
      GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen : TGPPen;
      GrayBrush, WhiteBrush, BlackBrush, BlueBrush : TGPSolidBrush;
      F6, F8 : TGPFont); override;
  constructor Create; overload;
end;


implementation

uses Main;


constructor TCrank.Create;
var i : integer;
begin
  kind := 'Crank';
  name := 'Кривошип';
  L := s.lcrank;
  LMass := s.LsCrank;
  m := s.mCrank;
  s.zG := 1;
  S.index := S.index +1;
  index := S.index;
  links := 1;
  points := 2;
  objects := 2;
  s.points := points;
  // Опора
  kpoint[0] :=  TKinematicPair.Create;
  kpoint[0].Links := kpoint[0].Links + 2;
  kpoint[0].Startpoint := kpoint[0];
  kpoint[0].name := 'Point O';
  kpoint[1] := TKinematicPair.Create;
  kpoint[1].Links := kpoint[1].Links + 1;
  kpoint[1].Startpoint := kpoint[0];
  kpoint[1].name := 'Point A';
  kpoint[2] := TKinematicPair.Create;
  kpoint[2].Links := kpoint[2].Links + 1;
  kpoint[2].Startpoint := kpoint[0];
  kpoint[2].name := 'Point s1';
//  kpoint[2] := TKinematicPair.Create;
//  kpoint[2].Links := kpoint[2].Links + 1;
//  kpoint[2].Startpoint := kpoint[0];
//  kpoint[2].name := 'Point B';

  for I := 0 to 359 do
  begin
    kpoint[0].X[i] := 0;
    kpoint[0].Y[i] := 0;
    kpoint[0].v[i] := 0;
    kpoint[0].a[i] := 0;
    kpoint[0].gama[i] := 0;
    kpoint[0].psi[i] := 0;
  end;
  With FormMain.TreeObjects do
  begin
    Items.AddChildObject(Items[0],'Кривошип', Self);
    Items.AddChildObject(Items.Item[0].Item[index -1],'ТPoint A', kpoint[1]);
    Items.AddChildObject(Items.Item[0].Item[index -1],'ТPoint B', kpoint[2]);
    link[0] :=  TLink.Create(kpoint[0],kpoint[1]);
    link[0].name := 'Link OA';
//    link[1] :=  TLink.Create(kpoint[0],kpoint[2]);
//    link[1].name := 'Link OB';
    link[0].StartLink := link[0];
//  link[1].StartLink := link[0];
  end;
  kpoint[0].Link[0] := link[0];
//  kpoint[0].Link[1] := link[1];
  kpoint[1].Link[kpoint[0].Links - 1] := link[0];
//  kpoint[2].Link[kpoint[0].Links - 1] := link[1];
  MainPointlist.AddObject(kpoint[1].name + ' (' + name + ')', kpoint[1]);
  CenterPoints.AddObject(kpoint[2].name + ' (' + name + ')', kpoint[2]);
  MainLinklist.AddObject(Link[0].name + ' (' + name + ')', Link[0]);
//  MainLinklist.AddObject(Link[1].name + ' (' + name + ')', Link[1]);
end;




procedure TCrank.Calculate;
var i, ii : integer;
begin
  for i:=0 to 359 do
    begin
      L := s.Lcrank/1000;
      Lmass := s.LsCrank/1000;
      m := s.mCrank;
      fi := degtorad(i);
      om[i] := Pi*s.n/30*s.zG;
      kpoint[1].V[i] := abs(om[i])*L;
      kpoint[1].a[i] := sqr(om[i])*L;
      kpoint[1].gama[i]:= fi + sign(om[i])*Pi/2;
      kpoint[1].psi[i]:= fi + pi;
      kpoint[1].X[i] := L*cos(fi);
      kpoint[1].Y[i] := L*sin(fi)*s.zG;
      kpoint[1].fi[i] := fi;
      link[0].fi[i] := fi;
      link[0].om[i] := om[i];
      link[0].eps[i] := 0;
      link[0].m := m;
      link[0].L := L;
      // Center of Mass
      kpoint[2].V[i] := om[i]*Lmass;
      kpoint[2].a[i] := sqr(om[i])*Lmass;
      kpoint[2].gama[i]:= fi + sign(om[i])*Pi/2;
      kpoint[2].psi[i]:= fi + pi;
      kpoint[2].X[i] := Lmass*cos(fi);
      kpoint[2].Y[i] := Lmass*sin(fi)*s.zG;
      kpoint[2].fi[i] := fi;

//      fi := degtorad(i) + s.alfa;
//      kpoint[2].V[i] := om[i]*L;
//      kpoint[2].a[i] := sqr(om[i])*L;
//      kpoint[2].gama[i]:= fi + sign(om[i])*Pi/2;
//      kpoint[2].psi[i]:= fi + pi;
//      kpoint[2].X[i] := L*cos(fi);
//      kpoint[2].Y[i] := L*sin(fi)*s.zG;
//      kpoint[2].fi[i] := fi;
//      link[1].fi[i] := fi;
//      link[1].om[i] := om[i];
//      link[1].eps[i] := 0;
//      link[1].m := m;
//      link[1].L := L;

//      for ii := 0 to links do
//         link[ii].om[i]  := om[i];
//         link[ii].getspeed := true;
      end;
end;

procedure TCrank.Kinetostatik;
var I : integer;
   Lcs2, Lcs1, delta : double;
   R12, al12,
   SF3xv, SF3yv, SF2xv, SF2yv, x10, y10, R10, al10,
   vs2, vs3, vs4, vs5, vs6, vs7, vs8, vs9, vs10, VI, gamaI, VJ, gamaJ,
   gamaS2, gamaS3, gamaS4, gamaS5, gamaS6, gamaS7, gamaS8, gamaS9, gamaS10 : array [0..359] of double;
   eps2, eps3, eps4, eps5, eps6, eps7, eps8, eps9, eps10 : array [0..359] of double;
   om2, om3, om4, om5, om6, om7, om8, om9, om10 : array [0..359] of double;
   IS2, IS3, IS4, IS5, IS6, IS7, IS8, IS9, IS10 : array [0..359] of double;
begin
  for I := 0 to 359 do
    begin
      Kpoint[1].Rij[i] := Kpoint[1].Rji[i];
      Kpoint[1].alfaij[i] := Kpoint[1].alfaji[i] - pi;

      R12[i] :=  abs(Kpoint[1].Rij[i]);

      s.R12[i] :=R12[i];

      al12[i] :=  Kpoint[1].alfaij[i];

      Fzr[i] := -R12[i]*sin(al12[i]-link[0].fi[i]);
      s.Fzr[i] :=Fzr[i];
      Mzr[i] := Fzr[i] * L;
      s.Mzr[i]  :=Mzr[i] ;

      Is1 := s.mCrank*L*L/12;

      Fs1[i] := s.mCrank *  Kpoint[2].a[i];

      als1[i] := Kpoint[2].psi[i] - pi;

      x10[i] :=-R12[i]*cos(al12[i]);
      y10[i] :=s.Gcrank-R12[i]*sin(al12[i]);
      R10[i] :=sqrt(sqr(x10[i])+sqr(y10[i]));
      al10[i] :=arctan2(y10[i],x10[i]);

       // links
      Link[0].g := s.GCrank;
      Link[0].fs[i] := Fs1[i];
      Link[0].alfa[i] := als1[i];
      Link[0].Is1[i] := Is1;

      // перевірка
      vS2[i] := TKinematicPair(CenterPoints.Objects[1]).V[i];
      gamaS2[i]:= TKinematicPair(CenterPoints.Objects[1]).gama[i];
      vS3[i] := TKinematicPair(CenterPoints.Objects[2]).V[i];
      gamaS3[i]:= TKinematicPair(CenterPoints.Objects[2]).gama[i];
      vS4[i] := TKinematicPair(CenterPoints.Objects[3]).V[i];
      gamaS4[i]:= TKinematicPair(CenterPoints.Objects[3]).gama[i];
      vS5[i] := TKinematicPair(CenterPoints.Objects[4]).V[i];
      gamaS5[i]:= TKinematicPair(CenterPoints.Objects[4]).gama[i];
      vS6[i] := TKinematicPair(CenterPoints.Objects[5]).V[i];
      gamaS6[i]:= TKinematicPair(CenterPoints.Objects[5]).gama[i];
      vS7[i] := TKinematicPair(CenterPoints.Objects[6]).V[i];
      gamaS7[i]:= TKinematicPair(CenterPoints.Objects[6]).gama[i];
      vS8[i] := TKinematicPair(CenterPoints.Objects[7]).V[i];
      gamaS8[i]:= TKinematicPair(CenterPoints.Objects[7]).gama[i];
      vS9[i] := TKinematicPair(CenterPoints.Objects[8]).V[i];
      gamaS9[i]:= TKinematicPair(CenterPoints.Objects[8]).gama[i];
      vS10[i] := TKinematicPair(CenterPoints.Objects[9]).V[i];
      gamaS10[i]:= TKinematicPair(CenterPoints.Objects[9]).gama[i];
      Vi[i] := TKinematicPair(MainpointList.Objects[5]).V[i];
      gamai[i] := TKinematicPair(MainpointList.Objects[5]).gama[i];
      Vj[i] := TKinematicPair(MainpointList.Objects[6]).V[i];
      gamaj[i] := TKinematicPair(MainpointList.Objects[6]).gama[i];
      // ланки
      eps2[i] := TLink(MainLinkList.Objects[1]).eps[i];
      eps3[i] := TLink(MainLinkList.Objects[2]).eps[i];
      eps4[i] := TLink(MainLinkList.Objects[3]).eps[i];
      eps5[i] := TLink(MainLinkList.Objects[4]).eps[i];
      eps6[i] := TLink(MainLinkList.Objects[5]).eps[i];
      eps7[i] := TLink(MainLinkList.Objects[6]).eps[i];
      eps8[i] := TLink(MainLinkList.Objects[7]).eps[i];
      eps9[i] := TLink(MainLinkList.Objects[8]).eps[i];
      eps10[i] := TLink(MainLinkList.Objects[9]).eps[i];
      om2[i] := TLink(MainLinkList.Objects[1]).om[i];
      om3[i] := TLink(MainLinkList.Objects[2]).om[i];
      om4[i] := TLink(MainLinkList.Objects[3]).om[i];
      om5[i] := TLink(MainLinkList.Objects[4]).om[i];
      om6[i] := TLink(MainLinkList.Objects[5]).om[i];
      om7[i] := TLink(MainLinkList.Objects[6]).om[i];
      om8[i] := TLink(MainLinkList.Objects[7]).om[i];
      om9[i] := TLink(MainLinkList.Objects[8]).om[i];
      om10[i] := TLink(MainLinkList.Objects[9]).om[i];
      IS2[i] := TLink(MainLinkList.Objects[1]).Is1[i];
      IS3[i] := TLink(MainLinkList.Objects[2]).Is1[i];
      IS4[i] := TLink(MainLinkList.Objects[3]).Is1[i];
      IS5[i] := TLink(MainLinkList.Objects[4]).Is1[i];
      IS6[i] := TLink(MainLinkList.Objects[5]).Is1[i];
      IS7[i] := TLink(MainLinkList.Objects[6]).Is1[i];
      IS8[i] := TLink(MainLinkList.Objects[7]).Is1[i];
      IS9[i] := TLink(MainLinkList.Objects[8]).Is1[i];
      IS10[i] := TLink(MainLinkList.Objects[9]).Is1[i];

      Mzrb[i] :=-(s.GAB*abs(vS2[i])*cos(3*pi/2-gamaS2[i])+
        abs(s.FS2[i]*vS2[i])*cos(s.alS2[i]- gamaS2[i])+

        s.G1*abs(vS3[i])*cos(3*pi/2-gamaS3[i])+
        abs(s.FS3[i]*vS3[i])*cos(s.alS3[i]-gamaS3[i])+

        s.G1*abs(vS4[i])*cos(3*pi/2-gamaS4[i])+
        abs(s.FS4[i]*vS4[i])*cos(s.alS4[i]-gamaS4[i])+

        s.G2*abs(vS5[i])*cos(3*pi/2-gamaS5[i])+
        abs(s.FS5[i]*vS5[i])*cos(s.alS5[i]-gamaS5[i])+

        s.G2*abs(vS7[i])*cos(3*pi/2-gamaS7[i])+
        abs(s.FS7[i]*vS7[i])*cos(s.alS7[i]-gamaS7[i])+

        s.G3*abs(vS6[i])*cos(3*pi/2-gamaS6[i])+
        abs(s.FS6[i]*vS6[i])*cos(s.alS6[i]-gamaS6[i])+

        s.G3*abs(vS8[i])*cos(3*pi/2-gamaS8[i])+
        abs(s.FS8[i]*vS8[i])*cos(s.alS8[i]-gamaS8[i])+

        s.G4*abs(vS9[i])*cos(3*pi/2-gamaS9[i])+
        abs(s.FS9[i]*vS9[i])*cos(s.alS9[i]-gamaS9[i])+

        s.G4*abs(vS10[i])*cos(3*pi/2-gamaS10[i])+
        abs(s.FS10[i]*vS10[i])*cos(s.alS10[i]-gamaS10[i])+

        s.G5*abs(vi[i])*cos(3*pi/2-gamai[i])+
        abs(s.FS11[i]*vi[i])*cos(s.alS11[i]-gamai[i])+

        s.G5*abs(vJ[i])*cos(3*pi/2-gamaJ[i])+
        abs(s.FS12[i]*vJ[i])*cos(s.alS12[i]-gamaJ[i])-

        eps2[i]*Is2[i]*om2[i]-
        eps3[i]*Is3[i]*om3[i]-
        eps4[i]*Is4[i]*om4[i]-
        eps5[i]*Is5[i]*om5[i]-
        eps6[i]*Is6[i]*om6[i]-
        eps7[i]*Is7[i]*om7[i]-
        eps8[i]*Is8[i]*om8[i]-
        eps9[i]*Is9[i]*om9[i]-
        eps10[i]*Is10[i]*om10[i] +

        abs(s.F*vJ[i])*cos(3*pi/2-gamaJ[i])+
        abs(s.F*vI[i])*cos(3*pi/2-gamaI[i]))/om[i];

     delta := abs(abs(Mzr[i])-abs(Mzrb[i]))/abs(Mzrb[i])*100;

    end;
end;

procedure TCrank.KinematicScheme (i : integer;
      G : TGPGraphics;
      GrayPen, BlackPen2, BlackPen1, PinkPen, RedPen, BluePen, GreenPen, OrangePen : TGPPen;
      GrayBrush, WhiteBrush, BlackBrush, BlueBrush : TGPSolidBrush;
      F6, F8 : TGPFont);
var
  P, GP, PDash : TGPPen;
  angle : double;
  ifRight : boolean;
  ii : Integer;
begin
//  calculate;
  g := TGPGraphics.Create(cv.Handle);

       g.TranslateTransform(s.X0, s.y0);

       X[0] := mmtopix(kpoint[1].X[i]*s.scale*1000);
       Y[0] := -mmtopix(kpoint[1].Y[i]*s.scale*1000);

       X[1] := mmtopix(kpoint[2].X[i]*s.scale*1000);
       Y[1] := -mmtopix(kpoint[2].Y[i]*s.scale*1000);
       // Чи виділений кривошип
       if Self.selected then
       begin
         P := BluePen;
         GP := RedPen;
         if CentreMass then
            g.FillEllipse(BlueBrush, x[1]-3.5, y[1]-3.5 ,7 ,7);
       end
           else
       begin
         P := BlackPen2;
         GP := BlackPen2;
         if CentreMass then
            g.FillEllipse(BlackBrush, x[1]-3.5, y[1]-3.5 ,7 ,7);
       end;
       PDash := RedPen;
       PDash.SetDashStyle(DashStyle.DashStyleDashDot);
       PDash.SetWidth(0.1);
       G.DrawLine(PDash, mmtopix(s.xmin*s.scale*1000)+15, 0, -mmtopix(s.xmin*s.scale*1000)-15,0);
       G.DrawLine(PDash, mmtopix(s.xmin*s.scale*1000)+15, mmtopix((s.b-s.c)*s.scale), -mmtopix(s.xmin*s.scale*1000)-15,mmtopix((s.b-s.c)*s.scale));
       G.DrawLine(PDash, 0, mmtopix(s.b*s.scale), 0, -mmtopix((s.h-s.b)*s.scale)-550*s.scale);
      // G.DrawLine(PDash, -mmtopix((s.L1+15)*s.scale), 0, mmtopix((s.L1+15)*s.scale), 0);
       G.DrawLine(PDash, -mmtopix(s.Xmin*s.scale*1000), mmtopix(s.b*s.scale), -mmtopix(s.Xmin*s.scale*1000),
          -mmtopix((s.YMAX*1000+15)*s.scale));
       G.DrawLine(PDash, mmtopix(s.Xmin*s.scale*1000), mmtopix(s.b*s.scale), mmtopix(s.Xmin*s.scale*1000),
          -mmtopix((s.YMAX*1000+15)*s.scale));

       PDash.SetDashStyle(DashStyle.DashStyleDash);
       PDash.SetWidth(0.1);
       PDash.SetColor(MakeColor(255, 0, 0, 255));
       g.DrawEllipse(PDash, 0-mmtopix(L*s.scale), 0-mmtopix(L*s.scale) ,
         mmtopix(2*L*s.scale),mmtopix(2*L*s.scale));
       //  Ланка
       G.DrawLine(p, 0, 0, x[0], y[0]);
       // Прорисовка ланок
       if s.zG = -1 then s.EditZG := true;
//       for ii := 1 to links do
//       begin
//         if link[ii].selected then
//           link[ii].Scheme(i,G,BluePen,BlackPen1,GreenPen, OrangePen,WhiteBrush,  BlueBrush,F8)
//         else
//          link[ii].Scheme(i,G,GP,BlackPen1,GreenPen, OrangePen,WhiteBrush,  BlackBrush,F8);
//       end;
       // для прорисовки точок
       if s.zG = -1 then s.EditZG := true;
       // Прорисовка точок
       for ii := 1 to points do
       begin

          if  (kpoint[ii].selected) then
              kpoint[ii].Scheme(i,G,BluePen,BlackPen1,PinkPen, GreenPen, OrangePen, WhiteBrush, BlueBrush,F8)
            else
          if  (kpoint[ii].Links >= 2) or (kpoint[ii].add)  then
             kpoint[ii].Scheme(i,G,GP,BlackPen1,PinkPen,GreenPen, OrangePen,WhiteBrush, BlackBrush,F8);
       end;
       // для прорисовки точок
       s.EditZG := false;
       // Опора
       Ground(WhiteBrush, P,G ,0, 0);
       // Розміри
       if dimensions then
       begin
         if s.zG = -1 then
         angle := 2*pi - link[0].fi[i] else
         angle := link[0].fi[i] ;

         dimangle(BlackPen1,F8,BlackBrush, G, 0, 0, MMToPix(L*s.scale*1000), 0, X[0], Y[0],
            angle, MMToPix(L*s.scale*1000));

        {
        if (angle > pi/2) and (angle < pi*3/2)
          then
            ifRight := true
              else
            ifRight := false;
         dimline(BlackPen1, F8,BlackBrush,G,0,0,x[0],y[0], MMToPix(L*s.scale),angle, ifRight);
         }

         dimline(BlackPen1, F8,BlackBrush,G,-mmtopix(s.Xmin*s.scale*1000),mmtopix((s.b-s.c)*s.scale),
            mmtopix(s.Xmin*s.scale*1000),mmtopix((s.b-s.c)*s.scale), MMToPix(s.Xmin*2*s.scale*1000), 0, false, 'W= ', -35);

         dimline(BlackPen1, F8,BlackBrush,G,mmtopix(s.Xmin*s.scale*1000),-mmtopix(s.Ymax*s.scale*1000),
            mmtopix(s.Xmin*s.scale*1000),mmtopix((s.b-s.c)*s.scale), MMToPix((s.H)*s.scale), 3*pi/2, true, 'H= ',
            -MMToPix(((s.L1/2+s.L2)-s.Xmin*1000)*s.scale) - MMToPix(s.l3/3*s.scale) - 70);

         dimline(BlackPen1, F8,BlackBrush,G,mmtopix(s.Xmin*s.scale*1000),-mmtopix(s.Ymax*s.scale*1000),
            mmtopix(s.Xmin*s.scale*1000),mmtopix((s.b-s.c-s.H+s.s)*s.scale), MMToPix((s.S)*s.scale), 3*pi/2, true, 'S= ',
            -MMToPix(((s.L1/2+s.L2)-s.Xmin*1000)*s.scale) - MMToPix(s.l3/3*s.scale) - 35);

         dimline(BlackPen1, F8,BlackBrush,G,0,-mmtopix(s.c*s.scale),
            0,mmtopix((s.b-s.c)*s.scale), MMToPix((s.b)*s.scale), 3*pi/2, true, 'b= ', 70);

         dimline(BlackPen1, F8,BlackBrush,G,0,-mmtopix(s.c*s.scale),
            0,0, MMToPix((s.c)*s.scale), 3*pi/2, true, 'a= ', 35);
       end;
       //Кінематика
       if Kinematics then
       begin
         if s.zG = -1 then
           angle := 2*pi - link[0].fi[i] else
           angle := link[0].fi[i] ;
         KinemArc(GreenPen, OrangePen, g,0,0, MMtoPix(0.66*L*s.scale),angle, om[i], 0);
       end;
       // Центр мас
       if s.ShowCenter then
       begin
         g.FillEllipse(BlueBrush, x[1]-3.5, y[1]-3.5 ,7 ,7);
       end;
    g.Free;

end;

end.
