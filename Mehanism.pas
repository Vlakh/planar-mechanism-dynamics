unit Mehanism;

interface
uses Classes, GDIPAPI, GDIPOBJ;
type

TMehanism = class(TObject)
  public
    name : string;
    kind : string;
    selected : boolean;
    index : integer;
    building : boolean;
    Points, Links, Objects : integer;
    PointList : TStringList;
    LinkList : TStringList;
    ifaddLink, ifaddPoint: boolean;
    addTOPoint, addTOlink : integer;
    dimensions, kinematics, dynamics, trajectory : boolean;
    CentreMass : boolean;
    constructor Create; overload;
    procedure ShowParams; virtual;abstract;
    procedure EnterParams; virtual;abstract;
    procedure AddPoint; virtual;abstract;
    procedure SearchLink(G:TGPGraphics;
      P :TGPPen; B :TGPSolidBrush); virtual;abstract;
    procedure Searchpoint(G:TGPGraphics;
      P :TGPPen; B :TGPSolidBrush); virtual;abstract;
    procedure AddLink; virtual;abstract;
    procedure Calculate; virtual;abstract;
    procedure Kinetostatik; virtual;abstract;
    procedure Delete; virtual;abstract;
    procedure SoliDmodel; virtual;abstract;
    procedure KinematicScheme (i : integer; G : TGPGraphics;
      GrayPen, BlackPen2, BlackPen1, PinkPen,
      RedPen, BluePen, GreenPen, OrangePen : TGPPen;
      GrayBrush, WhiteBrush, BlackBrush, BlueBrush : TGPSolidBrush;
      F6, F8 : TGPFont); virtual;abstract;
end;

implementation

constructor TMehanism.Create;
begin

end;


end.
