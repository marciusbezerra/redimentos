unit Lista;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, JvExMask, JvToolEdit, JvBaseEdits, DB, Grids,
  DBGrids, JvExDBGrids, JvDBGrid, JvMemoryDataset, JvExStdCtrls, JvCombobox,
  ExtCtrls, QuickRpt, QRCtrls, QRExport, QRWebFilt, QRXMLSFilt, QRPDFFilt;

type
  TForm1 = class(TForm)
    rs: TJvMemoryData;
    JvDBGrid1: TJvDBGrid;
    DataSource1: TDataSource;
    Calcular: TButton;
    rsAno: TStringField;
    rsMes: TStringField;
    rsDeposito: TFloatField;
    rsJuros: TFloatField;
    rsTotal: TFloatField;
    edMesal: TJvCalcEdit;
    edJuros: TJvCalcEdit;
    Label2: TLabel;
    Label3: TLabel;
    rsRedimento: TFloatField;
    cbPeriodo: TJvComboBox;
    sss: TLabel;
    Button1: TButton;
    rsMesAno: TStringField;
    Label1: TLabel;
    edInicial: TJvCalcEdit;
    QRPDFFilter1: TQRPDFFilter;
    QRXMLSFilter1: TQRXMLSFilter;
    QRHTMLFilter1: TQRHTMLFilter;
    QRExcelFilter1: TQRExcelFilter;
    QRRTFFilter1: TQRRTFFilter;
    procedure CalcularClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure rsCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses
  DateUtils, Rel1;

procedure TForm1.CalcularClick(Sender: TObject);
var
  i : Integer;
  dt: TDateTime;
  ttGeral, ttRend: Double;
  Meses: Integer;
begin
  Meses := StrToIntDef(Copy(cbPeriodo.Text,1,2),0) * 12;
  rs.EmptyTable;
  ttGeral := edInicial.Value;
  ttRend := 0;
  for i := 0 to Meses do begin
    dt := IncMonth(Now, i);
    rs.Append;
    rsAno.Value := FormatDateTime('yyyy', dt);
    rsMes.Value := AnsiUpperCase(FormatDateTime('MMMM', dt));
    //if (MonthOf(dt) mod 6) = 0 then
    //  rsDeposito.Value := edMesal.Value * 2
    //else
      rsDeposito.Value := edMesal.Value;
    rsJuros.Value := edJuros.Value;
    rsTotal.Value := ttGeral;
    rsRedimento.Value := ttRend;
    rs.Post;
    ttGeral := (ttGeral + rsDeposito.Value);
    ttRend := (ttGeral * (rsJuros.Value / 100));
    ttGeral := ttGeral + ttRend;
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  rs.Open;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  with TfmRel1.Create(Self) do
  try
    lbInicial.Caption := FormatFloat('##,###,###,##0.00', edInicial.Value);
    lbDeposito.Caption := FormatFloat('##,###,###,##0.00', edMesal.Value);
    lbRedimento.Caption := FormatFloat('##,###,###,##0.00', edJuros.Value);
    QuickRep1.PreviewModal;
  finally
    Free;
  end;
end;

procedure TForm1.rsCalcFields(DataSet: TDataSet);
begin
  rsMesAno.AsString := rsMes.AsString + '/' + rsAno.AsString;
end;

end.
