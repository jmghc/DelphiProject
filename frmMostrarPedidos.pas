unit frmMostrarPedidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.Grids,
  uDB, FireDAC.Comp.Client;

type
  TFormMostrarPedidos = class(TForm)
    tablaPedidos: TStringGrid;
    txtBuscarPedido: TEdit;
    bBuscarPedido: TButton;
    bMostrarTodosPedido: TButton;
    cmbFiltrarPedido: TComboBox;

    procedure FormCreate(Sender: TObject);
    procedure bBuscarPedidoClick(Sender: TObject);
    procedure bMostrarTodosPedidoClick(Sender: TObject);

  private
    procedure CargarPedidos(SQL: String);

  public
  end;

var
  FormMostrarPedidos: TFormMostrarPedidos;

implementation

{$R *.dfm}


//Procedimiento para mostar los pedidos
procedure TFormMostrarPedidos.FormCreate(Sender: TObject);
begin
  txtBuscarPedido.TextHint := 'Buscar ...';
  cmbFiltrarPedido.Items.Clear;
  cmbFiltrarPedido.Items.Add('Cliente');
  cmbFiltrarPedido.Items.Add('Estado');
  cmbFiltrarPedido.Items.Add('Fecha');
  cmbFiltrarPedido.ItemIndex := 0;

  CargarPedidos('SELECT * FROM pedidos ORDER BY id');
end;


//Procedimiento para buscar un pedido
procedure TFormMostrarPedidos.bBuscarPedidoClick(Sender: TObject);
var
  SQL, F: String;
begin
  F := Trim(txtBuscarPedido.Text);

  case cmbFiltrarPedido.ItemIndex of
    0: SQL := 'SELECT * FROM pedidos WHERE cliente_id = ' + F;
    1: SQL := 'SELECT * FROM pedidos WHERE estado LIKE ''%' + F + '%''';
    2: SQL := 'SELECT * FROM pedidos WHERE fecha LIKE ''%' + F + '%''';
  else
    SQL := 'SELECT * FROM pedidos';
  end;

  CargarPedidos(SQL);
end;


//Procedimiento para mostrar todos los pedidos
procedure TFormMostrarPedidos.bMostrarTodosPedidoClick(Sender: TObject);
begin
  txtBuscarPedido.Clear;
  CargarPedidos('SELECT * FROM pedidos ORDER BY id');
end;


//Procedimiento para cargar los pedidos en la tabla
procedure TFormMostrarPedidos.CargarPedidos(SQL: String);
var
  DB: TDB;
  Q: TFDQuery;
  i: Integer;
begin
  DB := TDB.Create;
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := DB.GetConnection;
    Q.SQL.Text := SQL;
    Q.Open;

    tablaPedidos.RowCount := 2;
    tablaPedidos.ColCount := 5;

    tablaPedidos.Cells[0,0] := 'ID';
    tablaPedidos.Cells[1,0] := 'Cliente';
    tablaPedidos.Cells[2,0] := 'Fecha';
    tablaPedidos.Cells[3,0] := 'Estado';
    tablaPedidos.Cells[4,0] := 'Total';

    i := 1;

    while not Q.Eof do
    begin
      tablaPedidos.RowCount := i + 1;

      tablaPedidos.Cells[0,i] := Q.FieldByName('id').AsString;
      tablaPedidos.Cells[1,i] := Q.FieldByName('cliente_id').AsString;
      tablaPedidos.Cells[2,i] := Q.FieldByName('fecha').AsString;
      tablaPedidos.Cells[3,i] := Q.FieldByName('estado').AsString;
      tablaPedidos.Cells[4,i] := Q.FieldByName('total').AsString;

      Q.Next;
      Inc(i);
    end;

  finally
    Q.Free;
    DB.Free;
  end;
end;

end.
