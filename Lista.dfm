object Form1: TForm1
  Left = 251
  Top = 206
  Width = 716
  Height = 667
  Caption = 'Rendimentos em a'#231#245'es'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object sss: TLabel
    Left = 144
    Top = 16
    Width = 63
    Height = 13
    Caption = 'N'#186' do meses:'
  end
  object Label2: TLabel
    Left = 272
    Top = 16
    Width = 75
    Height = 13
    Caption = 'Dep'#243'sito mesal:'
  end
  object Label3: TLabel
    Left = 400
    Top = 16
    Width = 107
    Height = 13
    Caption = 'Redimento mensal (%):'
  end
  object Label1: TLabel
    Left = 16
    Top = 16
    Width = 82
    Height = 13
    Caption = 'Valor depositado:'
  end
  object JvDBGrid1: TJvDBGrid
    Left = 16
    Top = 64
    Width = 681
    Height = 521
    DataSource = DataSource1
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 4
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    SelectColumnsDialogStrings.Caption = 'Select columns'
    SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
    SelectColumnsDialogStrings.OK = '&OK'
    SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
    EditControls = <>
    RowsHeight = 23
    TitleRowHeight = 17
    Columns = <
      item
        Expanded = False
        FieldName = 'Ano'
        Width = 60
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'Mes'
        Title.Alignment = taCenter
        Width = 105
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Deposito'
        Width = 125
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Juros'
        Width = 87
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Redimento'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Width = 123
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Total'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Width = 136
        Visible = True
      end>
  end
  object Calcular: TButton
    Left = 568
    Top = 32
    Width = 131
    Height = 25
    Caption = 'Calcular'
    TabOrder = 5
    OnClick = CalcularClick
  end
  object edMesal: TJvCalcEdit
    Left = 272
    Top = 32
    Width = 121
    Height = 21
    DisplayFormat = '0.00'
    TabOrder = 2
    DecimalPlacesAlwaysShown = True
  end
  object edJuros: TJvCalcEdit
    Left = 400
    Top = 32
    Width = 121
    Height = 21
    DecimalPlaces = 4
    DisplayFormat = '0.0000'
    TabOrder = 3
    DecimalPlacesAlwaysShown = True
  end
  object cbPeriodo: TJvComboBox
    Left = 144
    Top = 32
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 1
    Items.Strings = (
      '00 (Per'#237'odo)'
      '01 Ano'
      '02 Anos'
      '03 Anos'
      '04 Anos'
      '05 Anos'
      '10 Anos'
      '15 Anos'
      '20 Anos'
      '25 Anos'
      '30 Anos'
      '35 Anos'
      '40 Anos'
      '50 Anos')
  end
  object Button1: TButton
    Left = 562
    Top = 592
    Width = 131
    Height = 25
    Caption = 'Relat'#243'rio'
    TabOrder = 6
    OnClick = Button1Click
  end
  object edInicial: TJvCalcEdit
    Left = 16
    Top = 32
    Width = 121
    Height = 21
    DisplayFormat = '0.00'
    TabOrder = 0
    DecimalPlacesAlwaysShown = True
  end
  object rs: TJvMemoryData
    FieldDefs = <>
    OnCalcFields = rsCalcFields
    Left = 320
    Top = 368
    object rsAno: TStringField
      FieldName = 'Ano'
      Size = 4
    end
    object rsMes: TStringField
      FieldName = 'Mes'
      Size = 10
    end
    object rsDeposito: TFloatField
      FieldName = 'Deposito'
      DisplayFormat = '##,###,###,##0.00'
    end
    object rsJuros: TFloatField
      FieldName = 'Juros'
      DisplayFormat = '##,###,###,##0.00'
    end
    object rsRedimento: TFloatField
      FieldName = 'Redimento'
      DisplayFormat = '##,###,###,##0.00'
    end
    object rsTotal: TFloatField
      FieldName = 'Total'
      DisplayFormat = '##,###,###,##0.00'
    end
    object rsMesAno: TStringField
      FieldKind = fkCalculated
      FieldName = 'MesAno'
      Size = 30
      Calculated = True
    end
  end
  object DataSource1: TDataSource
    DataSet = rs
    Left = 448
    Top = 408
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Left = 536
    Top = 24
  end
  object QRXMLSFilter1: TQRXMLSFilter
    Left = 576
    Top = 16
  end
  object QRHTMLFilter1: TQRHTMLFilter
    MultiPage = False
    PageLinks = False
    FinalPage = 0
    FirstLastLinks = False
    Concat = False
    ConcatCount = 1
    LinkFontSize = 12
    LinkFontName = 'Arial'
    Left = 616
    Top = 16
  end
  object QRExcelFilter1: TQRExcelFilter
    Left = 568
    Top = 8
  end
  object QRRTFFilter1: TQRRTFFilter
    Left = 552
    Top = 8
  end
end
