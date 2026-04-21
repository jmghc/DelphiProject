unit frmMostrarCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.ExtCtrls, uDB, Vcl.Grids, FireDAC.Comp.Client, Vcl.StdCtrls;

type
  TFormMostrarClientes = class(TForm)
    gridClientes: TStringGrid;
    cmbFiltro: TComboBox;
    bBuscar: TButton;
    bMostrarTodos: TButton;
    txtBuscar: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure bBuscarClick(Sender: TObject);
    procedure bMostrarTodosClick(Sender: TObject);
  private
    procedure CargarClientes(ASQL:String);
  public
  end;

var
  FormMostrarClientes: TFormMostrarClientes;

implementation

{$R *.dfm}


//Muestra los datos
procedure TFormMostrarClientes.FormCreate(Sender: TObject);
begin

  txtBuscar.TextHint := 'Buscar ...';
  cmbFiltro.Items.Clear;
  cmbFiltro.Items.Add('Nombre');
  cmbFiltro.Items.Add('Email');
  cmbFiltro.Items.Add('Telefono');
  cmbFiltro.Items.Add('Solo activos');
  cmbFiltro.Items.Add('Solo inactivos');
  cmbFiltro.ItemIndex := 0;


  CargarClientes('SELECT * FROM clientes ORDER BY id');
end;



//Filtra los datos segun lo buscado y seleccionado en el filtro
procedure TFormMostrarClientes.bBuscarClick(Sender: TObject);
var
  SQL: String;
  Filtro: String;
begin
  //
  Filtro := Trim(txtBuscar.Text);
  case cmbFiltro.ItemIndex of
    0: // Nombre
      SQL := 'SELECT * FROM clientes WHERE nombre LIKE ''%' + Filtro + '%'' ORDER BY nombre';
    1: // Email
      SQL := 'SELECT * FROM clientes WHERE email LIKE ''%' + Filtro + '%'' ORDER BY email';
    2: // Teléfono
      SQL := 'SELECT * FROM clientes WHERE telefono LIKE ''%' + Filtro + '%''';
    3: // Solo activos
      SQL := 'SELECT * FROM clientes WHERE activo = 1 ORDER BY nombre';
    4: // Solo inactivos
      SQL := 'SELECT * FROM clientes WHERE activo = 0 ORDER BY nombre';
  else
    SQL := 'SELECT * FROM clientes ORDER BY id';
  end;

  CargarClientes(SQL);

end;

//Muestra todos los datos de los clientes
procedure TFormMostrarClientes.bMostrarTodosClick(Sender: TObject);
begin
   txtBuscar.Clear;
  CargarClientes('SELECT * FROM clientes ORDER BY id');
end;

procedure TFormMostrarClientes.CargarClientes(ASQL: String);
var
  DB: TDB;
  Query: TFDQuery;
  i: Integer;
begin
  DB := TDB.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DB.GetConnection;
    Query.SQL.Text := ASQL;
    Query.Open;

    gridClientes.RowCount := 2;
    gridClientes.ColCount := 6; // 👈 antes 7
    gridClientes.FixedRows := 1;

    gridClientes.Cells[0, 0] := 'ID';
    gridClientes.Cells[1, 0] := 'Nombre';
    gridClientes.Cells[2, 0] := 'Teléfono';
    gridClientes.Cells[3, 0] := 'Email';
    gridClientes.Cells[4, 0] := 'Activo';
    gridClientes.Cells[5, 0] := 'Fecha Registro';

    gridClientes.ColWidths[0] := 40;
    gridClientes.ColWidths[1] := 150;
    gridClientes.ColWidths[2] := 100;
    gridClientes.ColWidths[3] := 180;
    gridClientes.ColWidths[4] := 60;
    gridClientes.ColWidths[5] := 150;

    i := 1;
    while not Query.Eof do
    begin
      gridClientes.RowCount := i + 1;
      gridClientes.Cells[0, i] := Query.FieldByName('id').AsString;
      gridClientes.Cells[1, i] := Query.FieldByName('nombre').AsString;
      gridClientes.Cells[2, i] := Query.FieldByName('telefono').AsString;
      gridClientes.Cells[3, i] := Query.FieldByName('email').AsString;

      if Query.FieldByName('activo').AsInteger = 1 then
        gridClientes.Cells[4, i] := 'Sí'
      else
        gridClientes.Cells[4, i] := 'No';

      gridClientes.Cells[5, i] := Query.FieldByName('fecha_registro').AsString;

      Query.Next;
      Inc(i);
    end;

    if i = 1 then
      ShowMessage('No hay clientes registrados.');

  finally
    Query.Free;
    DB.Free;
  end;
end;

end.
