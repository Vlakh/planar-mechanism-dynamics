object FormMain: TFormMain
  Left = 0
  Top = 0
  Caption = #1057#1080#1085#1090#1077#1079' '#1084#1077#1093#1072#1085#1110#1079#1084#1091' '#1087#1088#1077#1089#1072' '#1096#1090#1072#1085#1094#1102#1074#1072#1083#1100#1085#1086#1075#1086' '#1072#1074#1090#1086#1084#1072#1090#1072
  ClientHeight = 593
  ClientWidth = 863
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnMouseWheelDown = FormMouseWheelDown
  OnMouseWheelUp = FormMouseWheelUp
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 651
    Height = 593
    Align = alClient
    Caption = 'Panel1'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object TabNoteMain: TTabbedNotebook
    Left = 0
    Top = 0
    Width = 651
    Height = 593
    Align = alClient
    TabFont.Charset = DEFAULT_CHARSET
    TabFont.Color = clBtnText
    TabFont.Height = -11
    TabFont.Name = 'Tahoma'
    TabFont.Style = []
    TabOrder = 1
    OnChange = TabNoteMainChange
    object TTabPage
      Left = 4
      Top = 24
      Caption = #1050#1110#1085#1077#1084#1072#1090#1080#1095#1085#1072' '#1089#1093#1077#1084#1072
      object DrawBox: TPaintBox
        Left = 0
        Top = 0
        Width = 643
        Height = 565
        Align = alClient
        OnMouseDown = DrawBoxMouseDown
        OnMouseMove = DrawBoxMouseMove
        OnMouseUp = DrawBoxMouseUp
        ExplicitWidth = 596
        ExplicitHeight = 466
      end
    end
    object TTabPage
      Left = 4
      Top = 24
      Caption = #1056#1077#1079#1091#1083#1100#1090#1072#1090#1080' '#1089#1080#1085#1090#1077#1079#1091
      object PSynthesis: TPanel
        Left = 0
        Top = 0
        Width = 643
        Height = 137
        Align = alTop
        TabOrder = 0
        object LabelL1: TLabel
          Left = 8
          Top = 8
          Width = 36
          Height = 13
          Caption = 'LabelL1'
        end
        object LabelL2: TLabel
          Left = 8
          Top = 27
          Width = 36
          Height = 13
          Caption = 'LabelL1'
        end
        object LabelL4: TLabel
          Left = 8
          Top = 86
          Width = 36
          Height = 13
          Caption = 'LabelL1'
        end
        object Labelb: TLabel
          Left = 8
          Top = 46
          Width = 36
          Height = 13
          Caption = 'LabelL1'
        end
        object Labelalfa: TLabel
          Left = 8
          Top = 65
          Width = 36
          Height = 13
          Caption = 'LabelL1'
        end
        object LabeDiff: TLabel
          Left = 8
          Top = 105
          Width = 36
          Height = 13
          Caption = 'LabelL1'
        end
      end
      object PanelGraph: TPanel
        Left = 0
        Top = 137
        Width = 643
        Height = 428
        Align = alClient
        ParentBackground = False
        TabOrder = 1
        object GraphSyn: TChart
          Left = 26
          Top = 1
          Width = 591
          Height = 426
          Legend.Alignment = laBottom
          MarginBottom = 0
          MarginLeft = 0
          MarginRight = 0
          MarginTop = 0
          Title.Font.Height = -16
          Title.Text.Strings = (
            #1043#1088#1072#1092#1110#1082' '#1088#1110#1079#1085#1080#1094#1110' '#1079#1084#1110#1085#1080' '#1087#1077#1088#1077#1084#1110#1097#1077#1085#1085#1103' '#1087#1088#1072#1074#1086#1075#1086' '#1110' '#1083#1110#1074#1086#1075#1086' '#1087#1086#1074#1079#1091#1085#1110#1074)
          BottomAxis.LabelsFormat.TextAlignment = taCenter
          BottomAxis.Title.Caption = #1055#1086#1083#1086#1078#1077#1085#1085#1103' '#1084#1077#1093#1072#1085#1110#1079#1084#1091' ('#1075#1088#1072#1076'.)'
          DepthAxis.LabelsFormat.TextAlignment = taCenter
          DepthTopAxis.LabelsFormat.TextAlignment = taCenter
          LeftAxis.Axis.SmallSpace = 1
          LeftAxis.LabelsFormat.TextAlignment = taCenter
          LeftAxis.Title.Font.Quality = fqClearType
          LeftAxis.Title.Font.Emboss.HorizSize = -10
          LeftAxis.Title.Font.Emboss.VertSize = -10
          LeftAxis.Title.Font.OutLine.Color = clDefault
          RightAxis.LabelsFormat.TextAlignment = taCenter
          TopAxis.LabelsFormat.TextAlignment = taCenter
          View3D = False
          Zoom.Pen.Mode = pmNotXor
          Align = alClient
          Color = clWhite
          TabOrder = 0
          DefaultCanvas = 'TGDIPlusCanvas'
          PrintMargins = (
            15
            19
            15
            19)
          ColorPaletteIndex = 13
          object Series1: TFastLineSeries
            LegendTitle = #1055#1077#1088#1077#1084#1110#1097#1077#1085#1085#1103' '#1083#1110#1074#1086#1075#1086' '#1087#1086#1074#1079#1091#1085#1072' G'
            Marks.Visible = False
            LinePen.Color = 10708548
            LinePen.Width = 2
            LinePen.SmallSpace = 1
            XValues.Name = 'X'
            XValues.Order = loAscending
            YValues.Name = 'Y'
            YValues.Order = loNone
            object TeeFunction1: TAddTeeFunction
              CalcByValue = False
            end
          end
          object Series2: TFastLineSeries
            LegendTitle = #1055#1077#1088#1077#1084#1110#1097#1077#1085#1085#1103' '#1087#1088#1072#1074#1086#1075#1086' '#1087#1086#1074#1079#1091#1085#1072' H'
            Marks.Visible = False
            LinePen.Color = 3513587
            LinePen.Width = 2
            LinePen.SmallSpace = 1
            XValues.Name = 'X'
            XValues.Order = loAscending
            YValues.Name = 'Y'
            YValues.Order = loNone
            object TeeFunction2: TAddTeeFunction
              CalcByValue = False
            end
          end
        end
        object BtnNext: TBitBtn
          Left = 617
          Top = 1
          Width = 25
          Height = 426
          Align = alRight
          Caption = '>>'
          TabOrder = 1
          OnClick = BtnNextClick
        end
        object BtnBack: TBitBtn
          Left = 1
          Top = 1
          Width = 25
          Height = 426
          Align = alLeft
          Cancel = True
          Caption = '<<'
          ModalResult = 7
          NumGlyphs = 2
          TabOrder = 2
          OnClick = BtnBackClick
        end
      end
    end
    object TTabPage
      Left = 4
      Top = 24
      Caption = #1050#1110#1085#1085#1077#1084#1072#1090#1080#1095#1085#1110' '#1087#1072#1088#1080
      object PanelParamsClient: TPanel
        Left = 0
        Top = 40
        Width = 643
        Height = 525
        Align = alClient
        ParentBackground = False
        TabOrder = 0
        object ChartPoint: TChart
          Left = 1
          Top = 1
          Width = 497
          Height = 523
          Legend.Alignment = laBottom
          Legend.Visible = False
          MarginBottom = 0
          MarginLeft = 0
          MarginRight = 0
          MarginTop = 0
          Title.Font.Height = -16
          Title.Text.Strings = (
            #1043#1088#1072#1092#1110#1082' '#1088#1110#1079#1085#1080#1094#1110' '#1087#1077#1088#1077#1084#1110#1097#1077#1085#1100' '#1087#1088#1072#1074#1086#1075#1086' '#1110' '#1083#1110#1074#1086#1075#1086' '#1087#1086#1074#1079#1091#1085#1110#1074)
          BottomAxis.LabelsFormat.TextAlignment = taCenter
          BottomAxis.Title.Caption = #1055#1086#1083#1086#1078#1077#1085#1085#1103' '#1084#1077#1093#1072#1085#1110#1079#1084#1091' ('#1075#1088#1072#1076'.)'
          DepthAxis.LabelsFormat.TextAlignment = taCenter
          DepthTopAxis.LabelsFormat.TextAlignment = taCenter
          LeftAxis.Axis.SmallSpace = 1
          LeftAxis.LabelsFormat.TextAlignment = taCenter
          LeftAxis.Title.Font.Quality = fqClearType
          LeftAxis.Title.Font.Emboss.HorizSize = -10
          LeftAxis.Title.Font.Emboss.VertSize = -10
          LeftAxis.Title.Font.OutLine.Color = clDefault
          RightAxis.LabelsFormat.TextAlignment = taCenter
          TopAxis.LabelsFormat.TextAlignment = taCenter
          View3D = False
          Zoom.Pen.Mode = pmNotXor
          Align = alClient
          Color = clWhite
          TabOrder = 0
          DefaultCanvas = 'TGDIPlusCanvas'
          PrintMargins = (
            15
            19
            15
            19)
          ColorPaletteIndex = 13
          object Series3: TFastLineSeries
            Marks.Visible = False
            LinePen.Color = 10708548
            LinePen.Width = 2
            LinePen.SmallSpace = 1
            XValues.Name = 'X'
            XValues.Order = loAscending
            YValues.Name = 'Y'
            YValues.Order = loNone
            object TeeFunction3: TAverageTeeFunction
              CalcByValue = False
            end
          end
          object Series4: TFastLineSeries
            Marks.Visible = False
            LinePen.Color = 3513587
            XValues.Name = 'X'
            XValues.Order = loAscending
            YValues.Name = 'Y'
            YValues.Order = loNone
            object TeeFunction4: TAverageTeeFunction
              CalcByValue = False
            end
          end
        end
        object SGridPointParams: TStringGrid
          Left = 498
          Top = 1
          Width = 144
          Height = 523
          Align = alRight
          ColCount = 2
          DefaultColWidth = 50
          RowCount = 361
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
      end
      object PanelParamsTop: TPanel
        Left = 0
        Top = 0
        Width = 643
        Height = 40
        Align = alTop
        Color = clBtnHighlight
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 1
        object GroupBox1: TGroupBox
          Left = 1
          Top = 0
          Width = 128
          Height = 40
          Caption = #1050#1110#1085#1077#1084#1072#1090#1080#1095#1085#1072' '#1087#1072#1088#1072
          TabOrder = 0
          object CBoxPoints: TComboBox
            Left = 2
            Top = 15
            Width = 124
            Height = 21
            Align = alClient
            Style = csDropDownList
            ItemIndex = 0
            ParentColor = True
            TabOrder = 0
            Text = #1050#1110#1085#1077#1084#1072#1090#1080#1095#1085#1072' '#1087#1072#1088#1072' A'
            OnChange = CBoxPointsChange
            Items.Strings = (
              #1050#1110#1085#1077#1084#1072#1090#1080#1095#1085#1072' '#1087#1072#1088#1072' A'
              #1050#1110#1085#1077#1084#1072#1090#1080#1095#1085#1072' '#1087#1072#1088#1072' B'
              #1050#1110#1085#1077#1084#1072#1090#1080#1095#1085#1072' '#1087#1072#1088#1072' D'
              #1050#1110#1085#1077#1084#1072#1090#1080#1095#1085#1072' '#1087#1072#1088#1072' E'
              #1050#1110#1085#1077#1084#1072#1090#1080#1095#1085#1072' '#1087#1072#1088#1072' G'
              #1051#1110#1074#1080#1081' '#1087#1086#1074#1079#1091#1085
              #1055#1088#1072#1074#1080#1081' '#1087#1086#1074#1079#1091#1085)
          end
        end
        object GroupBox3: TGroupBox
          Left = 285
          Top = 0
          Width = 113
          Height = 40
          Caption = #1055#1072#1088#1072#1084#1077#1090#1088
          TabOrder = 1
          object CBoxParams: TComboBox
            Left = 2
            Top = 15
            Width = 109
            Height = 21
            Align = alClient
            Style = csDropDownList
            ItemIndex = 0
            ParentColor = True
            TabOrder = 0
            Text = #1050#1086#1086#1088#1076#1080#1085#1072#1090#1072' '#1061
            OnChange = CBoxParamsChange
            Items.Strings = (
              #1050#1086#1086#1088#1076#1080#1085#1072#1090#1072' '#1061
              #1050#1086#1086#1088#1076#1080#1085#1072#1090#1072' Y'
              #1064#1074#1080#1076#1082#1110#1089#1090#1100
              #1055#1088#1080#1089#1082#1086#1088#1077#1085#1085#1103)
          end
        end
        object GroupBox11: TGroupBox
          Left = 135
          Top = 0
          Width = 144
          Height = 40
          Caption = #1062#1077#1085#1090#1088#1080' '#1084#1072#1089#1089
          TabOrder = 2
          object CBoxCenters: TComboBox
            Left = 2
            Top = 15
            Width = 140
            Height = 21
            Align = alClient
            Style = csDropDownList
            ItemIndex = 0
            ParentColor = True
            TabOrder = 0
            Text = #1062#1077#1085#1090#1088' '#1084#1072#1089#1080' '#1082#1088#1080#1074#1086#1096#1080#1087#1091' '
            OnChange = CBoxCentersChange
            Items.Strings = (
              #1062#1077#1085#1090#1088' '#1084#1072#1089#1080' '#1082#1088#1080#1074#1086#1096#1080#1087#1091' '
              #1062#1077#1085#1090#1088' '#1084#1072#1089#1080' '#1096#1072#1090#1091#1085#1072' '#1040#1042
              #1062#1077#1085#1090#1088' '#1084#1072#1089#1080' '#1087#1083#1077#1095#1072' BC'
              #1062#1077#1085#1090#1088' '#1084#1072#1089#1080' '#1087#1083#1077#1095#1072' CD'
              #1062#1077#1085#1090#1088' '#1084#1072#1089#1080' '#1096#1072#1090#1091#1085#1072' BE'
              #1062#1077#1085#1090#1088' '#1084#1072#1089#1080' '#1082#1086#1088#1086#1084#1080#1089#1083#1072' EF'
              #1062#1077#1085#1090#1088' '#1084#1072#1089#1080' '#1096#1072#1090#1091#1085#1072' DG'
              #1062#1077#1085#1090#1088' '#1084#1072#1089#1080' '#1082#1086#1088#1086#1084#1080#1089#1083#1072' GH'
              #1062#1077#1085#1090#1088' '#1084#1072#1089#1080' '#1082#1086#1088#1086#1084#1080#1089#1083#1072' EI'
              #1062#1077#1085#1090#1088' '#1084#1072#1089#1080' '#1082#1086#1088#1086#1084#1080#1089#1083#1072' GJ')
          end
        end
      end
    end
    object TTabPage
      Left = 4
      Top = 24
      Caption = #1051#1072#1085#1082#1080' '#1084#1077#1093#1072#1085#1110#1079#1084#1091
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 643
        Height = 40
        Align = alTop
        Color = clBtnHighlight
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        object LabelL: TLabel
          Left = 264
          Top = 15
          Width = 30
          Height = 13
          Caption = 'LabelL'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object GroupBox4: TGroupBox
          Left = 1
          Top = 0
          Width = 128
          Height = 40
          Caption = #1051#1072#1085#1082#1072' '#1084#1077#1093#1072#1085#1110#1079#1084#1091
          TabOrder = 0
          object CBoxLinks: TComboBox
            Left = 2
            Top = 15
            Width = 124
            Height = 21
            Align = alClient
            Style = csDropDownList
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemIndex = 0
            ParentColor = True
            ParentFont = False
            TabOrder = 0
            Text = #1050#1088#1080#1074#1086#1096#1080#1087
            OnChange = CBoxLinksChange
            Items.Strings = (
              #1050#1088#1080#1074#1086#1096#1080#1087
              #1064#1072#1090#1091#1085' '#1040'B'
              #1050#1086#1088#1086#1084#1080#1089#1083#1086' CB'
              #1050#1086#1088#1086#1084#1080#1089#1083#1086' CD'
              #1064#1072#1090#1091#1085' BE'
              #1050#1086#1088#1086#1084#1080#1089#1083#1086' EF'
              #1064#1072#1090#1091#1085' DG'
              #1050#1086#1088#1086#1084#1080#1089#1083#1086' GH'
              #1050#1086#1088#1086#1084#1080#1089#1083#1086' GI'
              #1050#1086#1088#1086#1084#1080#1089#1083#1086' EJ')
          end
        end
        object GroupBox5: TGroupBox
          Left = 135
          Top = 0
          Width = 113
          Height = 40
          Caption = #1055#1072#1088#1072#1084#1077#1090#1088
          TabOrder = 1
          object CBoxlinksParams: TComboBox
            Left = 2
            Top = 15
            Width = 109
            Height = 21
            Align = alClient
            Style = csDropDownList
            ItemIndex = 0
            ParentColor = True
            TabOrder = 0
            Text = #1050#1091#1090' '#1085#1072#1093#1080#1083#1091
            OnChange = CBoxlinksParamsChange
            Items.Strings = (
              #1050#1091#1090' '#1085#1072#1093#1080#1083#1091
              #1050#1091#1090#1086#1074#1072' '#1096#1074#1080#1076#1082#1110#1089#1090#1100
              #1050#1091#1090#1086#1074#1077' '#1087#1088#1080#1089#1082#1086#1088#1077#1085#1085#1103)
          end
        end
      end
      object PanelLinks: TPanel
        Left = 0
        Top = 40
        Width = 643
        Height = 525
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object ChartLinks: TChart
          Left = 1
          Top = 1
          Width = 497
          Height = 523
          Legend.Alignment = laBottom
          Legend.Visible = False
          MarginBottom = 0
          MarginLeft = 0
          MarginRight = 0
          MarginTop = 0
          Title.Font.Height = -16
          Title.Text.Strings = (
            #1043#1088#1072#1092#1110#1082' '#1079#1084#1110#1085#1080' '#1085#1072#1093#1080#1083#1091' '#1096#1072#1090#1091#1085#1072' '#1040#1057)
          BottomAxis.LabelsFormat.TextAlignment = taCenter
          BottomAxis.Title.Caption = #1055#1086#1083#1086#1078#1077#1085#1085#1103' '#1084#1077#1093#1072#1085#1110#1079#1084#1091' ('#1075#1088#1072#1076'.)'
          DepthAxis.LabelsFormat.TextAlignment = taCenter
          DepthTopAxis.LabelsFormat.TextAlignment = taCenter
          LeftAxis.Axis.SmallSpace = 1
          LeftAxis.LabelsFormat.TextAlignment = taCenter
          LeftAxis.Title.Font.Quality = fqClearType
          LeftAxis.Title.Font.Emboss.HorizSize = -10
          LeftAxis.Title.Font.Emboss.VertSize = -10
          LeftAxis.Title.Font.OutLine.Color = clDefault
          RightAxis.LabelsFormat.TextAlignment = taCenter
          TopAxis.LabelsFormat.TextAlignment = taCenter
          View3D = False
          Zoom.Pen.Mode = pmNotXor
          Align = alClient
          TabOrder = 0
          DefaultCanvas = 'TGDIPlusCanvas'
          PrintMargins = (
            15
            19
            15
            19)
          ColorPaletteIndex = 13
          object FastLineSeries1: TFastLineSeries
            Marks.Visible = False
            LinePen.Color = 10708548
            LinePen.Width = 2
            LinePen.SmallSpace = 1
            XValues.Name = 'X'
            XValues.Order = loAscending
            YValues.Name = 'Y'
            YValues.Order = loNone
            object AverageTeeFunction1: TAverageTeeFunction
              CalcByValue = False
            end
          end
          object FastLineSeries2: TFastLineSeries
            Marks.Visible = False
            LinePen.Color = 3513587
            XValues.Name = 'X'
            XValues.Order = loAscending
            YValues.Name = 'Y'
            YValues.Order = loNone
            object AverageTeeFunction2: TAverageTeeFunction
              CalcByValue = False
            end
          end
        end
        object SGridlinks: TStringGrid
          Left = 498
          Top = 1
          Width = 144
          Height = 523
          Align = alRight
          ColCount = 2
          DefaultColWidth = 50
          RowCount = 361
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
      end
    end
    object TTabPage
      Left = 4
      Top = 24
      Caption = #1044#1110#1072#1075#1088#1072#1084#1072' '#1089#1080#1083#1080' '#1086#1087#1086#1088#1091
      object ChartF: TChart
        Left = 0
        Top = 35
        Width = 643
        Height = 530
        Legend.Visible = False
        MarginBottom = 0
        MarginLeft = 0
        MarginRight = 0
        MarginTop = 0
        Title.Text.Strings = (
          #1044#1110#1072#1075#1088#1072#1084#1072' '#1089#1080#1083' '#1086#1087#1086#1088#1091)
        BottomAxis.LabelsFormat.TextAlignment = taCenter
        BottomAxis.Title.Caption = #1094#1080#1082#1083#1080' '#1088#1086#1073#1086#1090#1080' '#1087#1088#1077#1089#1091
        DepthAxis.LabelsFormat.TextAlignment = taCenter
        DepthTopAxis.LabelsFormat.TextAlignment = taCenter
        LeftAxis.LabelsFormat.TextAlignment = taCenter
        LeftAxis.Title.Caption = 'F'
        RightAxis.LabelsFormat.TextAlignment = taCenter
        TopAxis.LabelsFormat.TextAlignment = taCenter
        View3D = False
        Zoom.Pen.Mode = pmNotXor
        Align = alClient
        TabOrder = 0
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series5: TFastLineSeries
          Marks.Visible = False
          LinePen.Color = 10708548
          LinePen.Width = 3
          LinePen.SmallSpace = 1
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
          object TeeFunction5: TAddTeeFunction
            CalcByValue = False
          end
        end
      end
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 643
        Height = 35
        Align = alTop
        TabOrder = 1
        object Label21: TLabel
          Left = 26
          Top = 8
          Width = 87
          Height = 13
          Caption = #1057#1080#1083#1072' '#1086#1087#1086#1088#1091' ('#1053') ='
        end
        object Label22: TLabel
          Left = 206
          Top = 8
          Width = 127
          Height = 13
          Caption = #1061#1110#1076' '#1096#1090#1072#1085#1094#1102#1074#1072#1085#1085#1103' ('#1084#1084'.) ='
        end
        object EdF: TFloatSpinEdit
          Left = 121
          Top = 4
          Width = 72
          Height = 22
          Increment = 1.000000000000000000
          Precision = -2
          TabOrder = 0
          CurrentUnit = -1
          DefaultUnit = -1
          OnExit = EdFExit
        end
        object EdLCut: TFloatSpinEdit
          Left = 339
          Top = 4
          Width = 72
          Height = 22
          Increment = 1.000000000000000000
          Precision = -2
          TabOrder = 1
          CurrentUnit = -1
          DefaultUnit = -1
          OnExit = EdLCutExit
        end
      end
    end
    object TTabPage
      Left = 4
      Top = 24
      Caption = #1050#1110#1085#1077#1090#1086#1089#1090#1072#1090#1080#1082#1072
      object ChartReaction: TChart
        Left = 0
        Top = 45
        Width = 499
        Height = 520
        Legend.Visible = False
        Title.Text.Strings = (
          'TChart')
        BottomAxis.LabelsFormat.TextAlignment = taCenter
        DepthAxis.LabelsFormat.TextAlignment = taCenter
        DepthTopAxis.LabelsFormat.TextAlignment = taCenter
        LeftAxis.LabelsFormat.TextAlignment = taCenter
        RightAxis.LabelsFormat.TextAlignment = taCenter
        TopAxis.LabelsFormat.TextAlignment = taCenter
        View3D = False
        Zoom.Pen.Mode = pmNotXor
        Align = alClient
        Color = clWhite
        TabOrder = 0
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series6: TFastLineSeries
          Marks.Visible = False
          LinePen.Color = 10708548
          LinePen.Width = 2
          LinePen.SmallSpace = 1
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
          object TeeFunction6: TAddTeeFunction
            CalcByValue = False
          end
        end
      end
      object SGridReaction: TStringGrid
        Left = 499
        Top = 45
        Width = 144
        Height = 520
        Align = alRight
        ColCount = 2
        RowCount = 360
        TabOrder = 1
      end
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 643
        Height = 45
        Align = alTop
        TabOrder = 2
        object GroupBox13: TGroupBox
          Left = 1
          Top = 0
          Width = 130
          Height = 40
          Caption = #1056#1077#1072#1082#1094#1110#1111
          TabOrder = 0
          object CBoxReaction: TComboBox
            Left = 2
            Top = 15
            Width = 126
            Height = 21
            Align = alClient
            Style = csDropDownList
            ItemIndex = 0
            ParentColor = True
            TabOrder = 0
            Text = #1047#1088#1110#1074#1085#1086#1074#1072#1078#1077#1085#1072' '#1089#1080#1083#1072
            OnChange = CBoxReactionChange
            Items.Strings = (
              #1047#1088#1110#1074#1085#1086#1074#1072#1078#1077#1085#1072' '#1089#1080#1083#1072
              #1047#1088#1110#1074#1085#1086#1074#1072#1078#1077#1085#1080#1081' '#1084#1086#1084#1077#1085#1090
              #1056#1077#1072#1082#1094#1110#1103' 1-2'
              #1056#1077#1072#1082#1094#1110#1103' 2-3'
              #1056#1077#1072#1082#1094#1110#1103' 3-5'
              #1056#1077#1072#1082#1094#1110#1103' 4-7'
              #1056#1077#1072#1082#1094#1110#1103' 6-10'
              #1056#1077#1072#1082#1094#1110#1103' 5-6'
              #1056#1077#1072#1082#1094#1110#1103' 8-9'
              #1056#1077#1072#1082#1094#1110#1103' 7-8'
              #1056#1077#1072#1082#1094#1110#1103' 9-11'
              #1056#1077#1072#1082#1094#1110#1103' 10-12')
          end
        end
      end
    end
    object TTabPage
      Left = 4
      Top = 24
      Caption = #1030#1085#1092#1086
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 643
        Height = 565
        Align = alClient
        Color = clInactiveBorder
        ParentBackground = False
        TabOrder = 0
        object Label24: TLabel
          Left = 26
          Top = 26
          Width = 441
          Height = 13
          Caption = 
            #1055#1088#1086#1075#1088#1072#1084#1072' '#1088#1086#1079#1088#1086#1073#1083#1077#1085#1072' '#1085#1072' '#1082#1072#1092#1077#1076#1088#1110' '#1110#1085#1078#1077#1085#1077#1088#1085#1086#1111' '#1084#1077#1093#1072#1085#1110#1082#1080' '#1059#1082#1088#1072#1111#1085#1089#1100#1082#1086#1111' '#1072 +
            #1082#1072#1076#1077#1084#1110#1111' '#1076#1088#1091#1082#1072#1088#1089#1090#1074#1072
        end
      end
    end
  end
  object TabControl: TTabControl
    Left = 651
    Top = 0
    Width = 212
    Height = 593
    Align = alRight
    MultiLine = True
    TabOrder = 2
    TabPosition = tpLeft
    Tabs.Strings = (
      #1042#1080#1076
      #1050#1110#1085#1077#1084#1072#1090#1080#1082#1072
      #1050#1110#1085#1077#1090#1086#1089#1090#1072#1090#1080#1082#1072
      #1044#1077#1088#1077#1074#1086' '#1087#1086#1073#1091#1076#1086#1074#1080)
    TabIndex = 0
    OnChange = TabControlChange
    object NotePages: TNotebook
      Left = 24
      Top = 4
      Width = 184
      Height = 585
      Align = alClient
      PageIndex = 2
      TabOrder = 0
      object TPage
        Left = 0
        Top = 0
        Caption = 'Tree'
        object GroupBox2: TGroupBox
          Left = 0
          Top = 0
          Width = 184
          Height = 585
          Align = alClient
          Caption = #1057#1087#1080#1089#1086#1082' '#1086#1073#39#1108#1082#1090#1110#1074
          TabOrder = 0
          object LOrange: TLabel
            Left = 2
            Top = 557
            Width = 180
            Height = 13
            Align = alBottom
            Caption = #1053#1072#1087#1088#1103#1084#1086#1082' '#1074#1077#1082#1090#1086#1088#1072' '#1087#1088#1080#1089#1082#1086#1088#1077#1085#1085#1103
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clOlive
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitWidth = 162
          end
          object LGreen: TLabel
            Left = 2
            Top = 570
            Width = 180
            Height = 13
            Align = alBottom
            Caption = #1053#1072#1087#1088#1103#1084#1086#1082' '#1074#1077#1082#1090#1086#1088#1072' '#1096#1074#1080#1076#1082#1086#1089#1090#1110
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGreen
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ExplicitWidth = 149
          end
          object TreeObjects: TTreeView
            Left = 2
            Top = 15
            Width = 180
            Height = 542
            Hint = 'Object List'
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Indent = 19
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnChange = TreeObjectsChange
          end
        end
      end
      object TPage
        Left = 0
        Top = 0
        Caption = 'View'
        object GroupBoxStep: TGroupBox
          Left = 96
          Top = 15
          Width = 73
          Height = 40
          Caption = #1055#1086#1079#1080#1094#1110#1103
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object CBoxFi: TComboBox
            Left = 2
            Top = 15
            Width = 69
            Height = 21
            Hint = #1050#1091#1090' '#1085#1080#1093#1080#1083#1091' '#1082#1088#1080#1074#1086#1096#1080#1087#1072
            Align = alClient
            Style = csDropDownList
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnChange = CBoxFiChange
          end
        end
        object PlayPause: TButton
          Left = 8
          Top = 15
          Width = 43
          Height = 40
          Hint = #1040#1085#1110#1084#1072#1094#1110#1103' '#1047#1072#1087#1091#1089#1082'/'#1047#1091#1087#1080#1085#1082#1072
          ImageIndex = 0
          Images = PlayImages
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = PlayPauseClick
        end
        object ButtonZG: TButton
          Left = 50
          Top = 15
          Width = 43
          Height = 40
          Hint = #1056#1077#1074#1077#1088#1089' '#1085#1072#1087#1088#1103#1084#1082#1091' '#1088#1091#1093#1091
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ImageAlignment = iaCenter
          ImageIndex = 3
          Images = PlayImages
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          OnClick = ButtonZGClick
        end
        object GroupBoxSpeed: TGroupBox
          Left = 8
          Top = 57
          Width = 161
          Height = 48
          Caption = #1064#1074#1080#1076#1082#1110#1089#1090#1100' '#1072#1085#1110#1084#1072#1094#1110#1111
          TabOrder = 3
          object Speed: TTrackBar
            Left = 2
            Top = 15
            Width = 157
            Height = 31
            Hint = #1064#1074#1080#1076#1082#1110#1089#1090#1100' '#1072#1085#1110#1084#1072#1094#1110#1111
            Align = alClient
            Max = 50
            Min = 1
            ParentShowHint = False
            Position = 1
            ShowHint = True
            TabOrder = 0
          end
        end
        object GroupBox7: TGroupBox
          Left = 8
          Top = 109
          Width = 161
          Height = 54
          Caption = #1052#1072#1089#1096#1090#1072#1073
          TabOrder = 4
          object LabelScale: TLabel
            Left = 85
            Top = 24
            Width = 28
            Height = 15
            Caption = '1 : 1'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = 15
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object ButtonScale: TButton
            Left = 3
            Top = 14
            Width = 34
            Height = 36
            Hint = #1052#1072#1089#1096#1090#1072#1073'=1:1'
            Caption = '1 : 1'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
          end
          object ButtonONScreen: TButton
            Left = 43
            Top = 14
            Width = 36
            Height = 36
            Hint = #1053#1072' '#1074#1077#1089#1100' '#1101#1082#1088#1072#1085
            ImageAlignment = iaCenter
            ImageIndex = 6
            Images = PlayImages
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnClick = ButtonONScreenClick
          end
        end
        object GroupBoxGraph: TGroupBox
          Left = 8
          Top = 165
          Width = 161
          Height = 65
          Caption = #1042#1080#1076
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 5
          object CBoxDimensions: TCheckBox
            Left = 10
            Top = 19
            Width = 111
            Height = 17
            Caption = #1055#1086#1082#1072#1079#1072#1090#1080' '#1088#1086#1079#1084#1110#1088#1080
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = CBoxDimensionsClick
          end
          object CBoxMass: TCheckBox
            Left = 10
            Top = 40
            Width = 135
            Height = 17
            Caption = #1055#1086#1082#1072#1079#1072#1090#1080' '#1094#1077#1085#1090#1088#1080' '#1084#1072#1089
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
            OnClick = CBoxMassClick
          end
        end
        object GroupBoxFormat: TGroupBox
          Left = 8
          Top = 231
          Width = 161
          Height = 45
          Caption = #1060#1086#1088#1084#1072#1090' '#1087#1072#1087#1077#1088#1091
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 6
          object CBoxFormat: TComboBox
            Left = 2
            Top = 15
            Width = 157
            Height = 21
            Hint = #1060#1086#1088#1084#1072#1090' '#1073#1091#1084#1072#1075#1080
            Align = alClient
            Style = csDropDownList
            ItemIndex = 0
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            Text = 'SP 76 760x560 mm.'
            OnChange = CBoxFormatChange
            Items.Strings = (
              'SP 76 760x560 mm.'
              'SP 102 1020x720 mm.'
              'SP 103 1030x920 mm.'
              'SP 130 1300x920 mm.'
              'SP 142 1420x1020 mm.'
              'SP 162 1620x1120 mm.')
          end
        end
        object Button1: TButton
          Left = 8
          Top = 282
          Width = 161
          Height = 21
          Caption = 'OK'
          TabOrder = 7
        end
      end
      object TPage
        Left = 0
        Top = 0
        Caption = 'Kinamatic'
        object GBoxSynthesis: TGroupBox
          Left = 2
          Top = 2
          Width = 175
          Height = 135
          Caption = #1055#1072#1088#1072#1084#1077#1090#1088#1080' '#1089#1080#1085#1090#1077#1079#1091' ('#1084#1084'.)'
          TabOrder = 0
          object Label1: TLabel
            Left = 35
            Top = 22
            Width = 21
            Height = 13
            Caption = 'W ='
          end
          object Label2: TLabel
            Left = 35
            Top = 50
            Width = 18
            Height = 13
            Caption = 'H ='
          end
          object Label4: TLabel
            Left = 35
            Top = 78
            Width = 17
            Height = 13
            Caption = 'S ='
          end
          object Label5: TLabel
            Left = 22
            Top = 107
            Width = 30
            Height = 13
            Caption = 'L'#1057'D ='
          end
          object EdW: TFloatSpinEdit
            Left = 72
            Top = 19
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 0
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdWExit
          end
          object EdH: TFloatSpinEdit
            Left = 72
            Top = 47
            Width = 89
            Height = 22
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            TabOrder = 1
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdHExit
          end
          object EdS: TFloatSpinEdit
            Left = 72
            Top = 75
            Width = 89
            Height = 22
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            TabOrder = 2
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdSExit
          end
          object EdL: TFloatSpinEdit
            Left = 72
            Top = 103
            Width = 89
            Height = 22
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            TabOrder = 3
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdLExit
          end
        end
        object GroupBox6: TGroupBox
          Left = 2
          Top = 138
          Width = 175
          Height = 69
          Caption = #1042#1080#1073#1110#1088' '#1087#1088#1080#1074#1086#1076#1091
          TabOrder = 1
          object Rb4Links: TRadioButton
            Left = 5
            Top = 18
            Width = 167
            Height = 17
            Caption = #1063#1086#1090#1080#1088#1080#1083#1072#1085#1082#1086#1074#1080#1081' '#1084#1077#1093#1072#1085#1110#1079#1084
            Checked = True
            TabOrder = 0
            TabStop = True
            OnClick = Rb4LinksClick
          end
          object RbСoulisse: TRadioButton
            Left = 5
            Top = 41
            Width = 137
            Height = 17
            Caption = #1050#1091#1083#1110#1089#1085#1080#1081' '#1084#1077#1093#1072#1085#1110#1079#1084
            TabOrder = 1
            OnClick = RbСoulisseClick
          end
        end
        object GroupBox8: TGroupBox
          Left = 2
          Top = 202
          Width = 175
          Height = 103
          Caption = #1055#1072#1088#1072#1084#1077#1090#1088#1080' '#1087#1088#1080#1074#1086#1076#1091' ('#1084#1084'.)'
          TabOrder = 2
          object Label8: TLabel
            Left = 21
            Top = 20
            Width = 32
            Height = 13
            Caption = 'L'#1082#1088'. ='
          end
          object Label7: TLabel
            Left = 13
            Top = 50
            Width = 43
            Height = 13
            Caption = 'L'#1096#1072#1090'. = '
          end
          object Label3: TLabel
            Left = 37
            Top = 78
            Width = 17
            Height = 13
            Caption = 'a ='
          end
          object EdLcrank: TFloatSpinEdit
            Left = 72
            Top = 17
            Width = 89
            Height = 22
            Hint = #1044#1086#1074#1078#1080#1085#1072' '#1082#1088#1080#1074#1086#1096#1080#1087#1072
            Increment = 1.000000000000000000
            Precision = -2
            TabOrder = 0
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdLcrankExit
          end
          object EdAsL: TFloatSpinEdit
            Left = 72
            Top = 46
            Width = 89
            Height = 22
            Hint = #1044#1086#1074#1078#1080#1085#1072' '#1096#1072#1090#1091#1085#1072
            Increment = 1.000000000000000000
            Precision = -2
            TabOrder = 1
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdAsLExit
          end
          object EdLa: TFloatSpinEdit
            Left = 72
            Top = 74
            Width = 89
            Height = 22
            Hint = #1044#1086#1074#1078#1080#1085#1072' '#1084#1110#1078' '#1086#1087#1086#1088#1072#1084#1080
            Increment = 1.000000000000000000
            Precision = -2
            TabOrder = 2
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdLaExit
          end
        end
        object GroupBox12: TGroupBox
          Left = 2
          Top = 311
          Width = 175
          Height = 50
          Caption = #1054#1073#1077#1088#1090#1080' '#1082#1088#1080#1074#1086#1096#1080#1087#1091' '#1086#1073'/'#1093#1074
          TabOrder = 3
          object Label14: TLabel
            Left = 37
            Top = 24
            Width = 17
            Height = 13
            Caption = 'n ='
          end
          object Edn: TFloatSpinEdit
            Left = 72
            Top = 20
            Width = 89
            Height = 22
            Hint = #1044#1086#1074#1078#1080#1085#1072' '#1084#1110#1078' '#1086#1087#1086#1088#1072#1084#1080
            Increment = 1.000000000000000000
            Precision = -2
            TabOrder = 0
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdnExit
          end
        end
      end
      object TPage
        Left = 0
        Top = 0
        Caption = 'Kinetostatic'
        object GroupBox9: TGroupBox
          Left = 5
          Top = 10
          Width = 172
          Height = 207
          Caption = #1052#1072#1089#1080' ('#1082#1075'.)'
          TabOrder = 0
          object Label6: TLabel
            Left = 4
            Top = 15
            Width = 62
            Height = 13
            Caption = #1050#1088#1080#1074#1086#1096#1080#1087' ='
          end
          object Label9: TLabel
            Left = 21
            Top = 42
            Width = 45
            Height = 13
            Caption = #1064#1072#1090#1091#1085' ='
          end
          object Label10: TLabel
            Left = 41
            Top = 70
            Width = 25
            Height = 13
            Caption = 'm1 ='
          end
          object Label11: TLabel
            Left = 41
            Top = 98
            Width = 25
            Height = 13
            Caption = 'm2 ='
          end
          object Label12: TLabel
            Left = 41
            Top = 126
            Width = 25
            Height = 13
            Caption = 'm3 ='
          end
          object Label13: TLabel
            Left = 41
            Top = 153
            Width = 25
            Height = 13
            Caption = 'm4 ='
          end
          object Label23: TLabel
            Left = 41
            Top = 180
            Width = 25
            Height = 13
            Caption = 'm5 ='
          end
          object EdMcrank: TFloatSpinEdit
            Left = 72
            Top = 11
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 0
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdMcrankExit
          end
          object EdMAB: TFloatSpinEdit
            Left = 72
            Top = 39
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 1
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdMABExit
          end
          object EdM1: TFloatSpinEdit
            Left = 72
            Top = 67
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 2
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdM1Exit
          end
          object EdM2: TFloatSpinEdit
            Left = 72
            Top = 95
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 3
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdM2Exit
          end
          object EdM3: TFloatSpinEdit
            Left = 72
            Top = 123
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 4
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdM3Exit
          end
          object EdM4: TFloatSpinEdit
            Left = 72
            Top = 150
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 5
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdM4Exit
          end
          object Edm5: TFloatSpinEdit
            Left = 72
            Top = 177
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 6
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = Edm5Exit
          end
        end
        object GroupBox10: TGroupBox
          Left = 5
          Top = 223
          Width = 175
          Height = 186
          Caption = #1062#1077#1085#1090#1088#1080' '#1084#1072#1089' ('#1084#1084'.)'
          TabOrder = 1
          object Label15: TLabel
            Left = 4
            Top = 23
            Width = 62
            Height = 13
            Caption = #1050#1088#1080#1074#1086#1096#1080#1087' ='
          end
          object Label16: TLabel
            Left = 21
            Top = 50
            Width = 45
            Height = 13
            Caption = #1064#1072#1090#1091#1085' ='
          end
          object Label17: TLabel
            Left = 39
            Top = 79
            Width = 27
            Height = 13
            Caption = 'Ls1 ='
          end
          object Label18: TLabel
            Left = 39
            Top = 107
            Width = 27
            Height = 13
            Caption = 'Ls2 ='
          end
          object Label19: TLabel
            Left = 39
            Top = 135
            Width = 27
            Height = 13
            Caption = 'Ls3 ='
          end
          object Label20: TLabel
            Left = 39
            Top = 162
            Width = 27
            Height = 13
            Caption = 'Ls4 ='
          end
          object EdLsCrank: TFloatSpinEdit
            Left = 72
            Top = 19
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 0
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdLsCrankExit
          end
          object EdLsAB: TFloatSpinEdit
            Left = 72
            Top = 47
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 1
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdLsABExit
          end
          object EdLs1: TFloatSpinEdit
            Left = 72
            Top = 75
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 2
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdLs1Exit
          end
          object EdLs2: TFloatSpinEdit
            Left = 72
            Top = 103
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 3
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdLs2Exit
          end
          object FloatSpinEdit5: TFloatSpinEdit
            Left = -896
            Top = 243
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 4
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdWExit
          end
          object EdLs4: TFloatSpinEdit
            Left = 72
            Top = 159
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 5
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdLs4Exit
          end
          object EdLs3: TFloatSpinEdit
            Left = 72
            Top = 131
            Width = 89
            Height = 22
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Increment = 0.100000000000000000
            Precision = -2
            MaxValue = 100000.000000000000000000
            ParentFont = False
            TabOrder = 6
            CurrentUnit = -1
            DefaultUnit = -1
            OnExit = EdLs3Exit
          end
        end
        object BTNScheme1: TButton
          Left = 8
          Top = 415
          Width = 169
          Height = 25
          Caption = #1057#1093#1077#1084#1072' '#1084#1077#1093#1072#1085#1110#1079#1084#1091' '#8470'1'
          TabOrder = 2
          OnClick = BTNScheme1Click
        end
        object BTNScheme2: TButton
          Left = 8
          Top = 446
          Width = 169
          Height = 25
          Caption = #1057#1093#1077#1084#1072' '#1084#1077#1093#1072#1085#1110#1079#1084#1091' '#8470'2'
          TabOrder = 3
          OnClick = BTNScheme2Click
        end
      end
    end
  end
  object Timer: TTimer
    Interval = 50
    OnTimer = TimerTimer
    Left = 496
    Top = 64
  end
  object PlayImages: TImageList
    Height = 40
    Width = 40
    Left = 560
    Top = 64
    Bitmap = {
      494C01010800D002080328002800FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000A0000000780000000100200000000000002C
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F0F0F000ACACAC00A1A1A100E4E4E4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FEFE
      FE00D9D9D900818181007E7E7E00C4C4C4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F3F3F300D0D0
      D0006868680094949400C2C2C2009A9A9A00DCDCDC0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FDFDFD00C8C8C800C8C8C800FAFAFA0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FDFDFD00E9E9E900C7C7C7006B6B
      6B0061616100CBCBCB00F6F6F6009D9D9D00DCDCDC0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E7E7E700C5C5C5009C9C9C00A7A7A700C9C9C90000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D5D5D500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F9F9F900E0E0E000C6C6C600777777005A5A
      5A009B9B9B00DCDCDC00BABABA00C6C6C600FEFEFE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000A8A8A80082828200BDBDBD00F6F6F600C0C0C000C8C8C800FDFDFD000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000C0C0C00636363000000
      000000000000000000000000000000000000F3F3F30099999900515151002424
      2400000000000000000024242400363636007B7B7B00C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F3F3F300DBDBDB00C9C9C9008F8F8F00585858008F8F
      8F00D9D9D900CFCFCF00D1D1D100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000B5B5B500878787008D8D8D00CBCBCB00DBDBDB00D5D5D500C1C1C100F8F8
      F800000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009696
      96000000000000000000EDEDED006F6F6F000F0F0F0000000000000000000000
      00000000000000000000000000000000000000000000000000002D2D2D00B7B7
      B700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FDFDFD00F2F2F200DCDCDC00D1D1D100AAAAAA005858580085858500D2D2
      D200D9D9D900C8C8C800FDFDFD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F3F3F300DEDEDE00717171005C5C5C0095959500D6D6D600DCDCDC00BCBC
      BC00EFEFEF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000EFEF
      EF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEF
      EF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEFEF00EFEF
      EF00EFEFEF00EFEFEF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000606
      0600C6C6C600AEAEAE0015151500000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004E4E4E00F3F3F30000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FBFB
      FB00EFEFEF00DFDFDF00DBDBDB00C6C6C6006262620079797900C9C9C900E2E2
      E200BCBCBC00FAFAFA0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D6D6D60071717100555555008B8B8B00CFCFCF00E1E1
      E100BDBDBD00ECECEC0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000ADADAD006B6B
      6B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B006B6B6B009C9C9C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000F0F0F000000000000000000000000000000000000000000000000000000
      0000000000001E1E1E0000000000000000000000000000000000000000000000
      0000000000002D2D2D00E4E4E400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FEFEFE00F9F9F900EEEE
      EE00E3E3E300E3E3E300E2E2E200767676006D6D6D00BEBEBE00E4E4E400BCBC
      BC00F3F3F3000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F6F6F600CACACA007D7D7D005656560083838300C6C6
      C600E4E4E400CDCDCD00C7C7C700000000000000000000000000000000000000
      00000000000000000000FEFEFE00FBFBFB00FCFCFC0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D6009C9C9C00C6C6
      C600CECECE00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00B5B5B500BDBDBD00CECE
      CE00CECECE00B5B5B50063636300C6C6C6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000F0F0F006C6C6C00C3C3C300F3F3
      F300000000000000000000000000D5D5D5008787870018181800000000000000
      000000000000000000002D2D2D00F3F3F3000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F1F1F100E7E7
      E700E4E4E400FAFAFA00B1B1B10067676700B1B1B100E4E4E400BDBDBD00EAEA
      EA00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000EAEAEA00C5C5C500929292005B5B5B007777
      7700BBBBBB00E4E4E400D1D1D100D7D7D7000000000000000000000000000000
      0000EBEBEB00BABABA00CBCBCB00D5D5D500E3E3E300EFEFEF00D1D1D100F0F0
      F000FEFEFE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600D6D6D600BDBD
      BD00A5A5A500EFEFEF00F7F7F700D6D6D600D6D6D600D6D6D600D6D6D600D6D6
      D600D6D6D600D6D6D600D6D6D600D6D6D600D6D6D600EFEFEF00F7F7F700BDBD
      BD00BDBDBD00E7E7E70084848400BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000039393900E4E4E40000000000000000000000
      00000000000000000000000000000000000000000000F6F6F600787878000000
      0000000000000000000000000000545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F9F9F900F1F1F100E8E8E800E2E2E200E0E0E000DFDFDF00E5E5E500F1F1
      F100FDFDFD00E9E9E90081818100AEAEAE00E6E6E600C8C8C800DFDFDF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00E3E3E300CACACA00AEAEAE006767
      67006A6A6A00ADADAD00E5E5E500D7D7D700EEEEEE0000000000F9F9F900C7C7
      C700D2D2D200EDEDED00FBFBFB00FDFDFD00E3E3E300D8D8D800EDEDED00F5F5
      F500E9E9E900EFEFEF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600D6D6D600C6C6
      C600424242004A4A4A0094949400EFEFEF00D6D6D600D6D6D600D6D6D600D6D6
      D600D6D6D600D6D6D600D6D6D600D6D6D600D6D6D600BDBDBD007B7B7B003939
      3900BDBDBD00EFEFEF0084848400C6C6C6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000012121200C0C0C00000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009F9F
      9F0000000000000000000000000000000000BDBDBD0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FCFCFC00ECECEC00CFCF
      CF00ABABAB00949494008E8E8E0092929200959595009595950094949400AEAE
      AE00D8D8D800ABABAB00C2C2C200D8D8D800CFCFCF00E0E0E000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F9F9F900DCDCDC00D2D2D200C9C9
      C9007878780060606000A9A9A900D6D6D600E5E5E500E7E7E700D2D2D200E6E6
      E600FBFBFB00F1F1F1009F9F9F00636363004E4E4E00484848004E4E4E006B6B
      6B00B1B1B100E5E5E500E4E4E400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600C6C6C600F7F7
      F700D6D6D6002929290031313100C6C6C600DEDEDE00D6D6D600D6D6D600D6D6
      D600D6D6D600D6D6D600D6D6D600D6D6D600F7F7F7006B6B6B00181818009494
      9400F7F7F700D6D6D60084848400BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000060606009F9F9F00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000727272000000000000000000000000003333330000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F8F8F800C8C8C8007F7F
      7F007E7E7E00A2A2A200D0D0D000E9E9E900F0F0F000F1F1F100C5C5C5008181
      810083838300AFAFAF00DBDBDB00E1E1E100EBEBEB0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7F7F700DFDFDF00DBDB
      DB00E3E3E300B7B7B70086868600C0C0C000D8D8D800DCDCDC00D6D6D600E6E6
      E600C6C6C6006363630047474700515151004F4F4F004A4A4A003F3F3F003131
      31003030300078787800E0E0E000E4E4E4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600D6D6D600DEDE
      DE00EFEFEF00D6D6D600BDBDBD0094949400DEDEDE00DEDEDE00D6D6D600DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00EFEFEF00ADADAD008C8C8C00A5A5A500E7E7
      E700E7E7E700DEDEDE0084848400C6C6C6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F9F9F90000000000000000000000
      0000000000000000000000000000000000000000000000000000818181000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F3F3F3001B1B1B00000000000000000000000000D2D2D200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7F7F700858585009696
      9600E3E3E300FEFEFE00EFEFEF00DBDBDB00CECECE00CCCCCC00CFCFCF00C8C8
      C800B9B9B900CCCCCC00E0E0E000E4E4E4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F1F1F100E0E0
      E000E1E1E100F6F6F600E7E7E700A2A2A200B2B2B200CACACA00D0D0D000B2B2
      B200585858005A5A5A00676767005E5E5E00575757004B4B4B004F4F4F004C4C
      4C0034343400252525007E7E7E00EDEDED00EAEAEA0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600D6D6D600DEDE
      DE00DEDEDE00F7F7F700F7F7F700EFEFEF00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00C6C6C600DEDEDE0000000000DEDE
      DE00DEDEDE00E7E7E70084848400C6C6C6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F6F6F60012121200000000000000
      00000000000000000000000000000000000000000000000000000C0C0C00EDED
      ED00000000000000000000000000000000000000000000000000000000000000
      0000000000007E7E7E0000000000000000000000000087878700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F9F9F900A2A2A200D3D3D3000000
      0000DADADA00969696006B6B6B005C5C5C005B5B5B0060606000717171009090
      9000B3B3B300CFCFCF00DBDBDB00C7C7C700F7F7F70000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FDFDFD00F1F1
      F100E3E3E300E3E3E300FAFAFA00DFDFDF0088888800B7B7B700B6B6B6006161
      61005B5B5B006F6F6F00686868006161610057575700404040008E8E8E00D0D0
      D000727272003535350047474700D8D8D800DDDDDD0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600DEDEDE00E7E7
      E700E7E7E700DEDEDE00E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700DEDEDE00EFEFEF00EFEFEF00DEDEDE00DEDE
      DE00EFEFEF00EFEFEF0084848400BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CFCFCF0000000000000000000000000048484800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BFBFBF00DFDFDF00000000009B9B
      9B004D4D4D004A4A4A00545454005A5A5A005E5E5E005F5F5F005C5C5C005252
      52005C5C5C00ABABAB00E6E6E600E9E9E900D0D0D00000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FCFC
      FC00EFEFEF00E6E6E600F1F1F100B4B4B4007C7C7C00C7C7C700989898004F4F
      4F006C6C6C006F6F6F006B6B6B00636363005050500055555500C8C8C8000000
      0000E6E6E6004A4A4A0056565600AAAAAA00F0F0F000EFEFEF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600DEDEDE00EFEF
      EF00EFEFEF0000000000F7F7F700DEDEDE00E7E7E700E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700E7E7E700F7F7F70000000000F7F7F700E7E7
      E700EFEFEF00F7F7F70084848400BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000087878700181818001515
      1500909090000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F6F6F60000000000000000000000000027272700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F0F0F000C4C4C400FCFCFC00838383004242
      42005A5A5A0060606000686868006A6A6A006969690060606000666666006F6F
      6F005F5F5F0053535300C0C0C000FCFCFC00CFCFCF00EAEAEA00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F9F9F900F2F2F200E8E8E80096969600C1C1C100D2D2D200777777005757
      57006D6D6D006F6F6F006B6B6B0063636300484848008D8D8D00E7E7E7000000
      0000B6B6B60030303000757575009C9C9C00F2F2F200E6E6E600F9F9F9000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600DEDEDE00EFEF
      EF00F7F7F700DEDEDE00ADADAD00A5A5A50000000000EFEFEF00E7E7E700E7E7
      E700E7E7E700E7E7E700EFEFEF00EFEFEF00ADADAD00D6D6D600EFEFEF00F7F7
      F700F7F7F700F7F7F70084848400BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000003030300000000000000
      00000F0F0F000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000F0F0F0000000000000000001E1E1E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FDFDFD00D6D6D60000000000A2A2A200414141006060
      60005B5B5B00555555005D5D5D006666660068686800919191006D6D6D005C5C
      5C006F6F6F005C5C5C0060606000EAEAEA00F2F2F200BDBDBD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E5E5E50094949400ECECEC00D1D1D100646464005858
      58006B6B6B006D6D6D006A6A6A00585858005B5B5B00C9C9C900F2F2F200F2F2
      F200565656003B3B3B008B8B8B009C9C9C00DCDCDC00EAEAEA00F4F4F4000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600DEDEDE000000
      0000DEDEDE002121210042424200F7F7F70000000000EFEFEF00EFEFEF00EFEF
      EF00EFEFEF00EFEFEF00EFEFEF0000000000C6C6C6004A4A4A0039393900DEDE
      DE0000000000F7F7F7008C8C8C00BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000012121200000000000000
      000000000000F6F6F60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000090909000181818001818180093939300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F0F0F000DADADA00EDEDED0050505000545454005858
      580087878700AAAAAA00616161004C4C4C0091919100E6E6E600CECECE008484
      8400606060006B6B6B00494949009D9D9D00FDFDFD00B7B7B700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E5E5E50094949400ECECEC00D5D5D5005E5E5E005555
      55006666660067676700666666004C4C4C0092929200E7E7E700FDFDFD00AAAA
      AA002E2E2E00585858009A9A9A009D9D9D00D1D1D100F1F1F100F6F6F6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600EFEFEF00EFEF
      EF004A4A4A0031313100ADADAD0000000000F7F7F700EFEFEF00EFEFEF00EFEF
      EF00EFEFEF00EFEFEF00EFEFEF00F7F7F700000000008C8C8C00181818003939
      3900E7E7E700000000008C8C8C00BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000030303000000000000000
      000000000000CFCFCF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFEFEF00F2F2F200B0B0B0003D3D3D00585858006262
      6200D8D8D800FAFAFA00C5C5C50094949400D2D2D200E1E1E100EDEDED009B9B
      9B0058585800616161005555550060606000F8F8F800CACACA00FDFDFD000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E8E8E80093939300E5E5E500E1E1E100606060005050
      50006060600065656500575757005B5B5B00CCCCCC00F3F3F300EAEAEA005656
      56003434340077777700A0A0A0009E9E9E00D6D6D600EEEEEE00F5F5F5000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D60000000000DEDE
      DE00949494000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EFEFEF009494
      9400D6D6D6000000000094949400BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000069696900000000000000
      0000000000007B7B7B0000000000000000000000000000000000000000000000
      0000000000000000000000000000EDEDED000C0C0C0000000000000000000000
      000000000000000000000000000000000000000000000F0F0F00F6F6F6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F7F7F700FBFBFB0097979700444444004E4E4E005353
      5300A5A5A500E9E9E900ECECEC00E6E6E600ECECEC00F1F1F100A5A5A5004F4F
      4F005757570057575700565656004B4B4B00E7E7E700D9D9D900FEFEFE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EDEDED0091919100C8C8C800F4F4F400727272004848
      48005D5D5D005E5E5E004747470093939300E9E9E900FCFCFC00A5A5A5003232
      32004D4D4D00909090009E9E9E009F9F9F00EEEEEE00DDDDDD00F1F1F1000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6D6D600CECECE00DEDE
      DE00EFEFEF00E7E7E700DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00E7E7E700EFEF
      EF00E7E7E700DEDEDE007B7B7B00BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B7B7B700000000000000
      00000000000018181800F3F3F300000000000000000000000000000000000000
      0000000000000000000000000000000000008181810000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F4F4F400F6F6F6009D9D9D0063636300505050004444
      4400383838007F7F7F00F0F0F000EDEDED00E8E8E800E7E7E700797979003838
      38004B4B4B00505050004E4E4E0044444400E6E6E600CDCDCD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F5F5F500989898009C9C9C00FDFDFD009F9F9F004040
      4000585858004D4D4D005B5B5B00CDCDCD00F5F5F500E4E4E400595959003434
      340075757500989898009E9E9E00A7A7A700FEFEFE00EDEDED00FBFBFB000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BDBDBD006B6B6B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B00848484008484840063636300CECECE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FCFCFC00242424000000
      000000000000000000006F6F6F00000000000000000000000000000000000000
      000000000000000000000000000000000000000000009F9F9F00060606000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F0F0F000E8E8E800B0B0B00074747400767676004C4C
      4C003A3A3A009E9E9E00FBFBFB00FEFEFE00FEFEFE00F4F4F400DADADA009797
      970048484800444444004141410047474700FAFAFA00CBCBCB00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FCFCFC00B3B3B3007A7A7A00DDDDDD00E6E6E6004E4E
      4E0049494900454545009C9C9C00F4F4F400F7F7F700A0A0A000303030005A5A
      5A008F8F8F00989898009A9A9A00C7C7C700EFEFEF00FAFAFA00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CECECE009C9C9C00A5A5
      A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
      A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
      A500ADADAD00ADADAD006B6B6B00C6C6C6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000AEAEAE000000
      0000000000000000000000000000999999000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C0C0C0001212
      1200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F9F9F900E4E4E400D7D7D7007C7C7C00878787007575
      750086868600FCFCFC0000000000F8F8F8009B9B9B00DEDEDE0000000000D4D4
      D400434343003E3E3E002D2D2D0066666600F2F2F200F1F1F100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000D1D1D100858585008D8D8D00FCFCFC00A7A7
      A700363636004747470085858500D7D7D700E0E0E00050505000434343008282
      82009292920095959500A4A4A400F1F1F100DFDFDF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00A5A5A500A5A5
      A500ADADAD00A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
      A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
      A500A5A5A500A5A5A500A5A5A500EFEFEF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004545
      45000000000000000000000000000000000075757500F6F6F600000000000000
      0000000000000000000000000000000000000000000000000000E4E4E4003939
      3900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E3E3E300E9E9E900A2A2A200838383008B8B
      8B008B8B8B00BCBCBC00F0F0F0008B8B8B001515150048484800ABABAB005D5D
      5D00323232003535350024242400B7B7B700DADADA0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000EDEDED00CDCDCD008A8A8A00C4C4C4000000
      00008C8C8C0037373700383838005A5A5A006A6A6A0044444400737373008787
      87008989890098989800DEDEDE00D3D3D300F6F6F60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000D6D6D600C6C6
      C600CECECE00CECECE00CECECE00CECECE00CECECE00CECECE00CECECE00CECE
      CE00CECECE00CECECE00CECECE00CECECE00CECECE00CECECE00CECECE00CECE
      CE00CECECE00C6C6C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F0F0
      F00027272700000000000000000000000000000000001515150084848400D2D2
      D200000000000000000000000000F3F3F300C0C0C0006C6C6C000F0F0F000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00CDCDCD00DEDEDE00949494008D8D
      8D009090900086868600949494006F6F6F005151510035353500222222002828
      28002B2B2B001515150079797900ECECEC00F1F1F10000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FDFDFD00F5F5F500FAFAFA00ADADAD00DADA
      DA0000000000A8A8A8004F4F4F002F2F2F00323232005C5C5C00747474008080
      8000A4A4A400E0E0E000D0D0D000EAEAEA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DEDEDE002424240000000000000000000000000000000000000000000000
      0000000000001515150000000000000000000000000000000000000000000000
      000000000000000000000F0F0F00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F2F2F200CDCDCD00DDDDDD00A3A3
      A300939393009898980091919100989898009595950087878700717171005858
      58004242420081818100EAEAEA00E3E3E3000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FBFBFB00B6B6
      B600C8C8C80000000000E5E5E500B3B3B3009E9E9E00A3A3A300B5B5B500D5D5
      D500E8E8E800CECECE00EDEDED00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F3F3F3004B4B4B00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000015151500AEAEAE00C6C6C600060606000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F0F0F000D6D6D600F1F1
      F100CACACA00A7A7A7009C9C9C0098989800979797009696960098989800ABAB
      AB00E1E1E100F8F8F800DDDDDD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F1F1F100CECECE00F9F9F90000000000FAFAFA00F1F1F100F0F0F000EBEB
      EB00EAEAEA00FAFAFA0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B4B4B4002D2D2D0000000000000000000000
      0000000000000000000000000000000000000000000000000000121212007575
      7500F0F0F0000000000000000000969696000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FAFAFA00E3E3
      E300F4F4F400F7F7F700F5F5F500DEDEDE00D6D6D600E0E0E000F0F0F000F1F1
      F100D4D4D400F6F6F60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00F2F2F200EFEFEF00F9F9F900FEFE
      FE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6C6C6007B7B7B003636
      36002A2A2A000000000015151500393939006666660099999900F3F3F3000000
      000000000000000000000000000000000000636363000F0F0F00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FBFBFB00FBFBFB00DFDFDF00E3E3E300EEEEEE00F3F3F300F9F9F900F1F1
      F100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DBDBDB00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F4F4F400F0F0F000F5F5F500FAFAFA00FEFEFE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000CCCCCC0090909000A8A8A800E2E2E2000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000094949400232323005E5E5E004D4D4D001B1B1B003131
      310086868600DEDEDE00FCFCFC00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E2E2E20020202000A4A4A4009E9E9E009E9E9E00AAAAAA009595
      95005D5D5D002121210050505000BEBEBE00F8F8F80000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F6F6F600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F6F6F600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000828282005F5F5F009D9D9D008A8A8A008A8A8A008B8B8B009090
      90009B9B9B00A5A5A5007F7F7F002F2F2F003D3D3D00ACACAC00F6F6F6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C4C4C4001E1E1E00D0D0D0000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D0D0D0001E1E1E00C4C4C4000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003535350095959500909090008A8A8A008A8A8A008A8A8A008A8A
      8A008A8A8A008C8C8C0095959500A4A4A4008A8A8A003A3A3A0030303000A0A0
      A000F8F8F8000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FEFEFE00FEFEFE0000000000FEFEFE00000000000000
      00000000000000000000FEFEFE0000000000FEFEFE00FEFEFE00000000000000
      000000000000FEFEFE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C2C2C2000E0E0E000000000022222200ECECEC0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000ECECEC0022222200000000000E0E0E00C2C2
      C200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EEEEEE0015151500ACACAC008B8B8B0089898900868686007C7C7C008888
      88008A8A8A00898989008A8A8A008B8B8B0093939300A3A3A300939393003F3F
      3F002C2C2C00ACACAC00FCFCFC00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FDFDFD00FAFA
      FA00FAFAFA00FAFAFA00FAFAFA00FAFAFA00FBFBFB00FEFEFE00000000000000
      00000000000000000000FEFEFE00FBFBFB00FAFAFA00FAFAFA00FAFAFA00FAFA
      FA00FAFAFA00FDFDFD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C4C4
      C4000E0E0E000000000000000000000000005E5E5E0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000005E5E5E000000000000000000000000000E0E
      0E00C4C4C4000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000BCBCBC003D3D3D00A1A1A1008A8A8A008A8A8A00696969003E3E3E004E4E
      4E006B6B6B0082828200898989008A8A8A008A8A8A008B8B8B0091919100A3A3
      A300939393003535350038383800BABABA00FCFCFC0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FCFCFC00898D8B00898C
      8B008F9290008E9190008E9190008F929000898C8A00C4C5C400FEFEFE000000
      000000000000FEFEFE00C3C4C400888B8A008F9290008F9290008F9291008F92
      91008A8D8C008A8D8C00FDFDFD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C2C2C2000E0E
      0E000000000000000000000000000000000002020200C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000C6C6C600020202000000000000000000000000000000
      00000E0E0E00C2C2C20000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009494940058585800999999008A8A8A008A8A8A0059595900363636003636
      36003A3A3A0047474700636363007F7F7F0089898900898989008A8A8A008B8B
      8B0093939300A5A5A500868686002C2C2C004B4B4B00CCCCCC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE00FAFBFB00898C8A00F1F1
      F100F0F1F000EDEFEE00EEEFEF00F4F5F500C9CBCA00B7B9B800FDFDFD000000
      000000000000FDFDFD00B7B9B800C9CBCA00F6F7F700F3F4F400F2F3F300F3F4
      F400F2F2F3008A8C8B00FAFBFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D8D8D8000E0E0E000000
      000000000000000000000000000000000000000000004C4C4C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000004C4C4C00000000000000000000000000000000000000
      0000000000000E0E0E00D8D8D800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007272720072727200949494008A8A8A00898989004F4F4F00363636003535
      350036363600363636003939390045454500606060007D7D7D00898989008A8A
      8A008A8A8A008B8B8B0094949400A5A5A5007B7B7B002222220070707000E6E6
      E600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FAFAFA008E918F00EEF0
      EF00E0E2E200DEE1E000E0E2E100EAEBEC00CDCFCE00B9BBBB00FDFDFD000000
      000000000000FDFDFD00BABBBB00CED0CF00F1F1F100E9EBEB00E7E9E800E7E9
      E900F2F2F2008E919000FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FAFAFA004C4C4C000000
      0000000000000000000000000000000000000000000004040400DEDEDE000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000DEDEDE0004040400000000000000000000000000000000000000
      0000000000004C4C4C00FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00005858580085858500919191008A8A8A008686860049494900363636003636
      3600363636003636360036363600363636003838380044444400606060007E7E
      7E008A8A8A008A8A8A008A8A8A008C8C8C0097979700A3A3A3005C5C5C002525
      250098989800F6F6F60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FAFAFA008E908F00ECED
      ED00DEE0E000DCDFDF00DEE0E000E9EBEA00CCCDCD00B9BBBB00FDFDFD000000
      000000000000FDFDFD00BABBBB00CECFCF00F1F2F200E8EAEA00E5E8E700E5E7
      E800F0F1F1008E918F00FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000E6E6E6001010
      1000000000000000000000000000000000000000000000000000909090000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009090900000000000000000000000000000000000000000000000
      000010101000E6E6E60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000424242008E8E8E008F8F8F008A8A8A008383830044444400353535003535
      3500353535003636360036363600353535003535350036363600383838004545
      450064646400828282008A8A8A008A8A8A008A8A8A008E8E8E009D9D9D009B9B
      9B003D3D3D003C3C3C00D4D4D400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FAFBFB008E908F00ECEE
      EE00DEE1E100DDDFDF00DFE1E100E9EBEB00CCCDCC00B9BBBB00FDFDFD000000
      000000000000FDFDFD00BABBBB00CED0CF00F1F2F200E7EAE900E5E7E700E6E8
      E800F1F2F1008E919000FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007676
      7600000000000000000000000000000000000000000000000000525252000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000005252520000000000000000000000000000000000000000000000
      0000767676000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000030303000999999008E8E8E008A8A8A008181810041414100363636003636
      3600363636003636360036363600363636003636360036363600363636003636
      360039393900474747006969690084848400898989008A8A8A008A8A8A009191
      9100A6A6A6007E7E7E001B1B1B0084848400F4F4F40000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE00F9F9F9008E908F00ECEE
      ED00DEE0E000DDDFDE00DEE0E000E8EAEA00CBCDCC00B9BBBB00FDFDFD000000
      000000000000FDFDFD00BABBBB00CDCFCE00EEEFEF00E4E6E600E2E5E500E5E7
      E700F0F1F1008E919000FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CECE
      CE00000000000000000000000000000000000000000000000000242424000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002424240000000000000000000000000000000000000000000000
      0000CECECE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000024242400A3A3A3008D8D8D00898989007F7F7F003F3F3F00363636003636
      3600363636003535350036363600363636003636360036363600353535003636
      360036363600363636003A3A3A004E4E4E0072727200888888008A8A8A008A8A
      8A008C8C8C0097979700A2A2A2004848480037373700CECECE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE00F4F4F4008D908E00ECED
      ED00DDDFDE00DCDEDE00DCDEDE00E6E8E800CBCCCC00B9BBBB00FDFDFD000000
      000000000000FDFDFD00BABBBB00CDCECE00EAECEC00E0E2E200E0E2E200E3E4
      E400EFF0F0008E919000FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F8F8
      F8000C0C0C000000000000000000000000000000000000000000080808000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000808080000000000000000000000000000000000000000000C0C
      0C00F8F8F8000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001C1C1C00AAAAAA008C8C8C008A8A8A007D7D7D003E3E3E00363636003535
      3500363636003636360035353500363636003535350036363600363636003535
      3500363636003535350037373700424242005555550075757500949494009D9D
      9D009B9B9B009797970095959500A3A3A3007E7E7E001F1F1F009C9C9C000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FDFDFD00EEEEEE008C8F8D00EBED
      ED00DBDEDD00DADCDB00D9DCDB00E4E6E500CACCCB00B9BBBA00FDFDFD00FEFE
      FE0000000000FDFDFD00B9BBBA00CBCDCC00E7E9E800DCDEDE00DDDFDF00DFE2
      E100EDEFEF008E919000FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001E1E1E000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000001E1E
      1E00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000016161600AEAEAE008C8C8C008A8A8A007B7B7B003C3C3C00363636003636
      3600363636003636360036363600363636003636360036363600363636003636
      36003C3C3C0052525200676767007070700071717100737373007C7C7C009595
      9500ABABAB00AEAEAE00AEAEAE00A9A9A900A7A7A7009E9E9E002B2B2B007676
      7600FAFAFA000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FCFCFC00E9E9E9008C8F8D00EBEC
      EC00DADCDB00D7D9D900D6D9D900E1E3E300C9CBCA00B7B8B800FBFBFB00FEFE
      FE00FEFEFE00FDFDFD00B9BBBA00CBCCCB00E4E5E500D9DBDB00D9DCDC00DCDF
      DE00ECEEED008E908F00FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FCFC
      FC00161616000000000000000000000000000000000000000000020202000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000202020000000000000000000000000000000000000000001818
      1800FCFCFC000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000014141400AFAFAF008C8C8C008A8A8A007B7B7B003C3C3C00353535003535
      3500353535003636360036363600353535003535350036363600444444005A5A
      5A00707070007474740074747400767676007676760078787800797979007D7D
      7D008D8D8D00A7A7A700B3B3B300B5B5B500B6B6B600B5B5B500B3B3B3002D2D
      2D00A4A4A4000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FCFCFC00E6E6E6008B8F8D00EAEB
      EB00D7D9D900D3D6D600D2D5D400DEE0E000C8CAC900B2B4B400F8F8F800FEFE
      FE00FEFEFE00FBFBFB00B7B9B800C9CBCA00E0E2E200D5D8D700D5D8D800D9DC
      DB00EBECEB008E908E00FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000EAEA
      EA00020202000000000000000000000000000000000000000000141414000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001414140000000000000000000000000000000000000000000202
      0200ECECEC000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000018181800AEAEAE009D9D9D009494940083838300444444003A3A3A003A3A
      3A003C3C3C004040400048484800515151006060600070707000767676007878
      7800797979007A7A7A007B7B7B007D7D7D007F7F7F0080808000828282008484
      84008888880098989800B8B8B800BCBCBC00BDBDBD00BEBEBE00C6C6C6008E8E
      8E005E5E5E000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FBFBFB00E1E2E1008A8E8C00E8EA
      EA00D3D6D500CFD2D100CDD0CF00DBDDDC00C7C9C800B0B1B000F6F6F600FEFE
      FE00FEFEFE00F8F8F800B2B4B300C8CAC900DDE0DF00D1D3D300D2D4D400D6D9
      D800E9EBEA008D908E00FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002E2E2E00EAEAEA00000000000000
      000000000000000000000000000000000000000000000000000000000000A6A6
      A6000000000000000000000000000000000000000000000000003A3A3A000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003A3A3A0000000000000000000000000000000000000000000000
      0000A8A8A8000000000000000000000000000000000000000000000000000000
      00000000000000000000EAEAEA002E2E2E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00001E1E1E00ADADAD00B0B0B000AFAFAF00A6A6A6007B7B7B00767676007676
      76007676760077777700787878007A7A7A007B7B7B007D7D7D007E7E7E008080
      8000828282008484840086868600888888008A8A8A008D8D8D00909090009797
      9700A7A7A700BCBCBC00C4C4C400C6C6C600C7C7C700CBCBCB00C8C8C8002828
      2800B4B4B4000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FCFCFC00E0E0E0008A8C8B00E7E8
      E800D0D2D100CBCECD00C9CCCC00D8DBD900C7C9C800ACAEAE00F4F4F4000000
      0000FEFEFE00F5F5F500B0B2B000C7C8C800DADDDC00CDD0D000CFD1D100D2D5
      D400E7E9E9008C908E00F7F7F700FEFEFE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002E2E2E00E8E8E80000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003C3C
      3C000000000000000000000000000000000000000000000000006E6E6E000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000006E6E6E0000000000000000000000000000000000000000000000
      00003E3E3E000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E8E8E8002E2E2E0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000024242400ABABAB00B4B4B400B3B3B300ACACAC00838383007D7D7D007E7E
      7E007F7F7F0080808000828282008383830085858500888888008A8A8A008C8C
      8C008E8E8E00919191009393930095959500979797009D9D9D00AAAAAA00BDBD
      BD00C9C9C900CBCBCB00CDCDCD00D0D0D000D5D5D500BCBCBC002D2D2D008080
      8000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FCFCFC00DFDFDF00898B8A00E6E7
      E600CCCECD00C7CAC900C5C8C700D6D8D800C6C8C700A9ABAB00F2F2F2000000
      000000000000F4F4F400ADAFAE00C6C8C700D8DBDA00C9CCCC00CBCECD00CFD2
      D100E6E8E7008B8F8D00F2F2F200FDFDFD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002E2E2E00EAEAEA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A6A6A6000000
      0000000000000000000000000000000000000000000000000000B8B8B8000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8B8B80000000000000000000000000000000000000000000000
      000000000000A6A6A60000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EAEAEA002E2E2E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000030303000A5A5A500BBBBBB00BABABA00B4B4B4008F8F8F00898989008A8A
      8A008B8B8B008C8C8C008E8E8E00909090009292920094949400979797009898
      98009B9B9B009D9D9D00A0A0A000A5A5A500B0B0B000C0C0C000CCCCCC00D0D0
      D000D2D2D200D4D4D400D8D8D800DDDDDD008A8A8A0021212100A6A6A600FCFC
      FC00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FDFDFD00DDDEDD00898C8A00E4E5
      E500C8CBCA00C2C5C400C1C5C400D4D7D600C6C8C700A9AAA900F0F0F000FDFD
      FD0000000000F3F3F300ACADAC00C6C7C700D6D8D800C7C9C900C8CBCA00CCCF
      CE00E5E6E6008B8D8B00EDEDED00FCFCFC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000020202000E8E8E800000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CCCCCC000E0E0E000000
      000000000000000000000000000000000000000000001C1C1C00F8F8F8000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F8F8F8001C1C1C00000000000000000000000000000000000000
      0000000000000E0E0E00CCCCCC00000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E8E8E800202020000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00003E3E3E009E9E9E00C2C2C200C1C1C100BEBEBE009D9D9D00969696009797
      970097979700999999009B9B9B009D9D9D009F9F9F00A2A2A200A4A4A400A6A6
      A600A8A8A800ACACAC00B6B6B600C5C5C500D0D0D000D3D3D300D5D5D500D7D7
      D700DADADA00E0E0E000C4C4C4004040400045454500DADADA00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DFDFDF00888B8A00E1E4
      E200C4C7C600BEC2C100BEC2C100D2D4D300C5C7C600A8AAA900F1F1F1000000
      000000000000F2F2F200A8AAA900C5C7C600D3D5D500C2C5C500C4C7C600C9CC
      CB00E3E5E4008A8D8C00E8E8E800FCFCFC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000404040084848400FCFCFC000000000000000000000000000000
      000000000000000000000000000000000000B0B0B00010101000000000000000
      0000000000000000000000000000000000000000000086868600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000086868600000000000000000000000000000000000000
      0000000000000000000010101000B0B0B0000000000000000000000000000000
      000000000000000000000000000000000000FCFCFC0084848400040404000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00005252520097979700C9C9C900C8C8C800C6C6C600AAAAAA00A4A4A400A5A5
      A500A5A5A500A6A6A600A8A8A800A9A9A900ABABAB00ADADAD00B0B0B000B4B4
      B400BDBDBD00CACACA00D4D4D400D7D7D700D8D8D800DADADA00DDDDDD00E1E1
      E100D5D5D5006D6D6D0021212100A0A0A000FAFAFA0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DFDFDF00878A8800E0E1
      E100BFC2C100BABEBD00BCBFBE00D0D2D200C5C6C500A7A8A700F0F0F0000000
      000000000000F1F1F100A7A9A800C4C6C500D0D2D200BFC2C100C0C4C300C5C8
      C800E1E3E300898C8B00E4E4E400FBFBFB000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000030303000A4A4A400F0F0F000000000000000
      000000000000F6F6F600BCBCBC004C4C4C000000000000000000000000000000
      0000000000000000000000000000000000001C1C1C00F2F2F200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F2F2F2001C1C1C000000000000000000000000000000
      0000000000000000000000000000000000004C4C4C00BCBCBC00F6F6F6000000
      00000000000000000000F0F0F000A4A4A4003030300000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000666666008B8B8B00D0D0D000CECECE00CECECE00B6B6B600AEAEAE00AFAF
      AF00B0B0B000B1B1B100B2B2B200B3B3B300B6B6B600BBBBBB00C4C4C400D0D0
      D000D8D8D800DADADA00DCDCDC00DDDDDD00DFDFDF00E3E3E300D9D9D9008282
      82002323230078787800EAEAEA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E1E1E10086888700DDDE
      DE00BBBEBD00B6BBB900B9BDBB00CED0D000C4C6C500A5A7A600F0F0F0000000
      000000000000F0F0F000A7A8A700C3C5C400CDCFCF00BBBEBD00BCC0BF00C1C4
      C400DEE0E000888B8A00E1E1E100FCFCFC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000080808002A2A2A003E3E
      3E00323232001010100000000000000000000000000000000000000000000000
      000000000000000000000000000002020200B0B0B00000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B0B0B0000202020000000000000000000000
      0000000000000000000000000000000000000000000000000000101010003232
      32003E3E3E002A2A2A0008080800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008080800072727200D5D5D500D3D3D300D4D4D400C1C1C100B5B5B500B6B6
      B600B8B8B800B9B9B900BCBCBC00C1C1C100CBCBCB00D5D5D500DBDBDB00DDDD
      DD00DEDEDE00DFDFDF00E1E1E100E5E5E500DCDCDC0083838300282828006464
      6400D8D8D8000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E0E0E00085888700DEE1
      E000BDC1C000BABEBC00BBBFBE00D1D4D300C6C7C700A5A7A600F0F0F0000000
      000000000000F0F0F000A5A7A700C4C6C600CFD2D100BDC0BF00BEC1C100C3C5
      C500E0E2E100878A8900DFDFDF00FCFCFC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000747474000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007474740000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000A0A0A0005A5A5A00DBDBDB00D7D7D700D8D8D800C9C9C900BEBEBE00C0C0
      C000C3C3C300C9C9C900D3D3D300DADADA00DEDEDE00DFDFDF00E0E0E000E1E1
      E100E3E3E300E7E7E700DCDCDC00858585002525250062626200D6D6D6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E0E0E00081838200E8EA
      E900E0E2E100DEDFDE00DFE0E000E9EAEA00C3C5C400A3A5A400F1F1F1000000
      000000000000F0F0F000A4A5A400C2C4C300E8E9E900DFE0E000DFE0E000E1E2
      E200E9EAEA0082868400DEDFDE00FCFCFC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001C1C1C0002020200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000005C5C5C00FAFAFA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FAFAFA005C5C5C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000020202001C1C1C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C4C4C4003A3A3A00E1E1E100DCDCDC00DDDDDD00D5D5D500CCCCCC00D2D2
      D200DADADA00DFDFDF00E0E0E000E1E1E100E2E2E200E3E3E300E5E5E500E9E9
      E900D6D6D600747474001B1B1B0060606000D8D8D80000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E6E7E700787B7A008386
      8500868988008689880087898800878A88007F828000ADAEAD00F5F5F5000000
      000000000000F5F5F500AEAFAE007F828000878A8900888A8900888A8900878A
      8900838685007A7C7B00E3E3E300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002E2E2E00E8E8E800A0A0A000080808000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000006E6E6E00FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FAFAFA006E6E6E000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000008080800A0A0A000E8E8E8002E2E2E0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EEEEEE0016161600E3E3E300E1E1E100E1E1E100E1E1E100E1E1E100E2E2
      E200E3E3E300E4E4E400E4E4E400E6E6E600E8E8E800E8E8E800C1C1C1005C5C
      5C001A1A1A0078787800E6E6E600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F8F8F800E7E7E700E0E0
      E000E0E0E000E0E0E000E0E0E000E0E0E000E2E2E200F1F1F100FCFCFC000000
      000000000000FCFCFC00EFEFEF00E2E2E200E0E0E000DFDFDF00E0E0E000DFDF
      DF00E0E0E000E4E4E400F8F8F800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002E2E2E00EAEAEA000000000000000000CCCCCC002E2E
      2E00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000001616
      1600A8A8A8000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000A8A8
      A800161616000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00002E2E2E00CCCCCC000000000000000000EAEAEA002E2E2E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002B2B2B00C4C4C400E5E5E500E4E4E400E5E5E500E5E5E500E6E6
      E600E6E6E600E7E7E700E9E9E900DFDFDF009B9B9B003E3E3E002B2B2B009090
      9000EEEEEE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002E2E2E00E8E8E80000000000000000000000000000000000F8F8
      F800949494002020200000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001010100076767600ECEC
      EC00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000ECECEC007676760010101000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000202020009494
      9400F8F8F80000000000000000000000000000000000E8E8E8002E2E2E000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000666666008D8D8D00E8E8E800E6E6E600E7E7E700E8E8E800E9E9
      E900EAEAEA00C4C4C4006F6F6F002525250050505000B6B6B600F6F6F6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EAEAEA0000000000000000000000000000000000000000000000
      000000000000FAFAFA00B8B8B800686868002C2C2C0008080800020202000000
      00000000000004040400202020005A5A5A00A2A2A200F2F2F200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F2F2F200A2A2A2005A5A5A0020202000040404000000
      00000000000002020200080808002C2C2C0068686800B8B8B800FAFAFA000000
      0000000000000000000000000000000000000000000000000000EAEAEA000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B8B8B8003A3A3A00E9E9E900EAEAEA00ECECEC00CECECE008989
      8900373737002E2E2E0080808000DEDEDE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F6F6F600E2E2E200DEDE
      DE00E0E0E000F2F2F20000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F2F2F200E0E0
      E000DEDEDE00E2E2E200F6F6F600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F8F8F8003B3B3B00505050005959590029292900272727007070
      7000C2C2C200F8F8F80000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EEEEEE009E9E9E00A6A6A600DADADA00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      28000000A0000000780000000100010000000000600900000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFF0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE0FFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFC07FF87FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
      7FF07FFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFE007FF01FFFFFFFFFFFFFFFFFFF
      9F003FFFFFFFFC01FFF00FFFFFFFFFFFFFFFFFFF8C000FFFFFFFF001FFF007FF
      FFFFFFE00003FFFF800003FFFFFFE003FFFC03FFFFFFFFC00001FFFF800001FF
      FFFF8007FFFC01FC7FFFFF800000FFFF800E00FFFFFFC00FFFFE00F007FFFF80
      0000FFFF807F80FFFFF0001FFFFE004003FFFF800000FFFF807FE07FFF80003F
      FFFF000001FFFF800000FFFF803FF07FFF80007FFFFF800000FFFF800000FFFF
      001FF03FFF8000FFFFFFC000007FFF800020FFFF000FF83FFF10007FFFFFC000
      007FFF800000FFFFFFFFF83FFF20007FFFFFE000103FFF840040FFFF87FFF83F
      FE00003FFFFFF000101FFF808000FFFF87FFFC3FFC80003FFFFFFC00001FFF90
      8108FFFF83FFFC3FFC00003FFFFFFC00001FFF810084FFFF83FFFFFFFC00001F
      FFFFFC00001FFFA7FFC4FFFF83FE001FFC00001FFFFFFC00001FFF800000FFFF
      81FF003FFC00003FFFFFFC00001FFF800000FFFF81FF803FFC00003FFFFFFC00
      003FFF800000FFFFC0FFC03FFC02203FFFFFFE00007FFF800000FFFFE03FC03F
      FE00007FFFFFFE10007FFFC00003FFFFE00E003FFE00007FFFFFFE0800FFFFFF
      FFFFFFFFF000003FFF0000FFFFFFFFC401FFFFFFFFFFFFFFF800003FFF8001FF
      FFFFFFF103FFFFFFFFFFFFFFFE00063FFFC003FFFFFFFFFE0FFFFFFFFFFFFFFF
      FF801F3FFFF00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFC1FFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FE1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC01FFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFF8007FFFFFFFFFFFFFFFFFFFFFFDFFFFBFFFFFFFF8001FFF
      FFFFFFFFFFFFFFFFFFF8FFFF1FFFFFFFF80007FFFFFFFCBD3BFFFFFFFFF07FFE
      0FFFFFFFF00001FFFFFFC03C03FFFFFFFFE07FFE07FFFFFFF000007FFFFF8018
      01FFFFFFFFC03FFC03FFFFFFF000003FFFFF001801FFFFFFFF803FFC01FFFFFF
      F000000FFFFF801801FFFFFFFF801FF801FFFFFFF0000003FFFF801801FFFFFF
      FFC01FF803FFFFFFF0000001FFFF801801FFFFFFFFE01FF807FFFFFFF0000000
      7FFF001801FFFFFFFFE01FF807FFFFFFF00000003FFF001801FFFFFFFFE01FF8
      07FFFFFFF00000001FFF000801FFFFFFFFF01FF80FFFFFFFF000000007FF0000
      01FFFFFFFFE01FF807FFFFFFF000000007FF000001FFFFFFFFE01FF807FFFFFF
      F000000007FF000001FFF8003FE01FF807FC001FF000000007FF001000FFF800
      7FE01FF807FE001FF00000000FFF001800FFF800FFC01FF803FF001FF0000000
      0FFF000800FFF801FF801FF801FF801FF00000003FFF801800FFF800FF003FFC
      00FF001FF00000007FFF801800FFF80038003FFC001C001FF0000001FFFF8018
      00FFF80000007FFE0000001FF0000007FFFF801800FFF8000000FFFF0000001F
      F000001FFFFF801800FFF8000000FFFF0000001FF000007FFFFF801801FFF800
      0001FFFF8000001FF00001FFFFFF801801FFF8C00007FFFFE000031FF80007FF
      FFFFFFFFFFFFF9E0000FFFFFF000079FF8001FFFFFFFFFFFFFFFFBF8003FFFFF
      FC001FDFF800FFFFFFFFFFFFFFFFFFFF83FFFFFFFFC1FFFFF803FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFC3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
end
