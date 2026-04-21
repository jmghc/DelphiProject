unit frmMostrarProductos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.Grids, Vcl.StdCtrls,
  uDB, uProducto, gProductos, FireDAC.Comp.Client;

type
  TFormMostrarProductos = class(TForm)
    gridProductos: TStringGrid;
    txtBuscarProducto: TEdit;
    bBuscarProducto: TButton;
    bMostrarTodosProductos: TButton;
    cmbFiltroProductos: TComboBox;

    procedure FormCreate(Sender: TObject);
    procedure bBuscarProductoClick(Sender: TObject);
    procedure bMostrarTodosProductosClick(Sender: TObject);

  private
    procedure CargarProductos(ASQL: String);

  public
  end;

var
  FormMostrarProductos: TFormMostrarProductos;

implementation

{$R *.dfm}

//Procedimiento para crear la tabla
procedure TFormMostrarProductos.FormCreate(Sender: TObject);
begin

  txtBuscarProducto.TextHint := 'Buscar ...';
  cmbFiltroProductos.Items.Clear;
  cmbFiltroProductos.Items.Add('Nombre');
  cmbFiltroProductos.Items.Add('Categoria');
  cmbFiltroProductos.Items.Add('Especie');
  cmbFiltroProductos.Items.Add('Solo baratos (<10€)');
  cmbFiltroProductos.Items.Add('Solo stock bajo');

  cmbFiltroProductos.ItemIndex := 0;

  CargarProductos('SELECT * FROM productos ORDER BY id');
end;


//Procedimiento para buscar un producto
procedure TFormMostrarProductos.bBuscarProductoClick(Sender: TObject);
var
  SQL, Filtro: String;
begin
  Filtro := Trim(txtBuscarProducto.Text);

  case cmbFiltroProductos.ItemIndex of
    0: SQL := 'SELECT * FROM productos WHERE nombre LIKE ''%' + Filtro + '%'' ORDER BY nombre';

    1: SQL := 'SELECT * FROM productos WHERE categoria_id = ' + Filtro + ' ORDER BY nombre';

    2: SQL := 'SELECT * FROM productos WHERE especie_id = ' + Filtro + ' ORDER BY nombre';

    3: SQL := 'SELECT * FROM productos WHERE precio < 10 ORDER BY precio';

    4: SQL := 'SELECT * FROM productos WHERE stock <= 5 ORDER BY stock';

  else
    SQL := 'SELECT * FROM productos ORDER BY id';
  end;

  CargarProductos(SQL);
end;



//Procedimiento para mostrar todos los datos de los productos
procedure TFormMostrarProductos.bMostrarTodosProductosClick(Sender: TObject);
begin
  txtBuscarProducto.Clear;
  CargarProductos('SELECT * FROM productos ORDER BY id');
end;


//Procediemiento para cargar los datos de los productos
procedure TFormMostrarProductos.CargarProductos(ASQL: String);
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

    gridProductos.RowCount := 2;
    gridProductos.ColCount := 7;
    gridProductos.FixedRows := 1;

    gridProductos.Cells[0,0] := 'ID';
    gridProductos.Cells[1,0] := 'Nombre';
    gridProductos.Cells[2,0] := 'Descripción';
    gridProductos.Cells[3,0] := 'Categoría';
    gridProductos.Cells[4,0] := 'Especie';
    gridProductos.Cells[5,0] := 'Precio';
    gridProductos.Cells[6,0] := 'Stock';

    gridProductos.ColWidths[0] := 40;
    gridProductos.ColWidths[1] := 150;
    gridProductos.ColWidths[2] := 200;
    gridProductos.ColWidths[3] := 80;
    gridProductos.ColWidths[4] := 80;
    gridProductos.ColWidths[5] := 60;
    gridProductos.ColWidths[6] := 60;

    i := 1;

    while not Query.Eof do
    begin
      gridProductos.RowCount := i + 1;

      gridProductos.Cells[0,i] := Query.FieldByName('id').AsString;
      gridProductos.Cells[1,i] := Query.FieldByName('nombre').AsString;
      gridProductos.Cells[2,i] := Query.FieldByName('descripcion').AsString;
      gridProductos.Cells[3,i] := Query.FieldByName('categoria_id').AsString;
      gridProductos.Cells[4,i] := Query.FieldByName('especie_id').AsString;
      gridProductos.Cells[5,i] := Query.FieldByName('precio').AsString;
      gridProductos.Cells[6,i] := Query.FieldByName('stock').AsString;

      Query.Next;
      Inc(i);
    end;

    if i = 1 then
      ShowMessage('No hay productos registrados.');

  finally
    Query.Free;
    DB.Free;
  end;
end;

end.
