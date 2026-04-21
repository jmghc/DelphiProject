unit frmGestionarProductos;

interface

uses
  Winapi.Windows, Winapi.Messages,
  System.SysUtils, System.Variants, System.Classes,
  System.UITypes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls,
  gProductos,
  uProducto,
  uDB,
  uValidacion,
  FireDAC.Comp.Client;

type
  TFormGestionarProductos = class(TForm)
    lNombreProducto           : TLabel;
    lDescripcionProducto      : TLabel;
    lPrecio                   : TLabel;
    txtNombreProducto         : TEdit;
    txtDescripcionProducto    : TEdit;
    txtPrecioProducto         : TEdit;
    lStock                    : TLabel;
    txtStockProducto          : TEdit;
    bInsertarProducto         : TButton;
    bModificarProducto        : TButton;
    bEliminar                 : TButton;
    lTituloGestionarProductos : TLabel;
    lStockMinimo              : TLabel;
    txtStockMinimo            : TEdit;
    lCategoriaProducto        : TLabel;
    cmbCategoriaProducto      : TComboBox;
    lEspecie                  : TLabel;
    cmbEspecie                : TComboBox;

    procedure FormCreate(Sender: TObject);
    procedure bInsertarProductoClick(Sender: TObject);
    procedure bModificarProductoClick(Sender: TObject);
    procedure bEliminarClick(Sender: TObject);

  private
    procedure CargarCategorias;
    procedure CargarEspecies;
    function  ValidarCampos: Boolean;
    procedure LimpiarCampos;
  public
  end;

var
  FormGestionarProductos: TFormGestionarProductos;

implementation

{$R *.dfm}

// ---------------------------------------------------------------------------
// Validación centralizada con uValidacion
// ---------------------------------------------------------------------------
function TFormGestionarProductos.ValidarCampos: Boolean;
var
  Resumen: string;
begin
  Resumen := TValidacion.ValidarTodo([
    TValidacion.Nombre(txtNombreProducto.Text),
    TValidacion.Precio(txtPrecioProducto.Text),
    TValidacion.Stock (txtStockProducto.Text,  'El stock'),
    TValidacion.Stock (txtStockMinimo.Text,     'El stock mínimo')
  ]);

  // Combos aparte porque no son campos de texto
  if cmbCategoriaProducto.ItemIndex < 0 then
    Resumen := Resumen + sLineBreak + '- Seleccione una categoría.';
  if cmbEspecie.ItemIndex < 0 then
    Resumen := Resumen + sLineBreak + '- Seleccione una especie.';

  Resumen := Trim(Resumen);

  if Resumen <> '' then
  begin
    ShowMessage(Resumen);
    Result := False;
  end
  else
    Result := True;
end;

// ---------------------------------------------------------------------------
// Limpiar campos tras insertar
// ---------------------------------------------------------------------------
procedure TFormGestionarProductos.LimpiarCampos;
begin
  txtNombreProducto.Clear;
  txtDescripcionProducto.Clear;
  txtPrecioProducto.Clear;
  txtStockProducto.Clear;
  txtStockMinimo.Clear;
  cmbCategoriaProducto.ItemIndex := -1;
  cmbEspecie.ItemIndex           := -1;
end;

// ---------------------------------------------------------------------------
// Carga de combos
// ---------------------------------------------------------------------------
procedure TFormGestionarProductos.CargarCategorias;
var
  DB: TDB;
  Q : TFDQuery;
begin
  DB := TDB.Create;
  try
    Q := DB.EjecutarConsulta('SELECT id, nombre FROM categorias');
    try
      cmbCategoriaProducto.Items.Clear;
      while not Q.Eof do
      begin
        cmbCategoriaProducto.Items.AddObject(
          Q.FieldByName('nombre').AsString,
          TObject(Q.FieldByName('id').AsInteger)
        );
        Q.Next;
      end;
    finally
      Q.Free;
    end;
  finally
    DB.Free;
  end;
end;

procedure TFormGestionarProductos.CargarEspecies;
var
  DB: TDB;
  Q : TFDQuery;
begin
  DB := TDB.Create;
  try
    Q := DB.EjecutarConsulta('SELECT id, nombre FROM especies');
    try
      cmbEspecie.Items.Clear;
      while not Q.Eof do
      begin
        cmbEspecie.Items.AddObject(
          Q.FieldByName('nombre').AsString,
          TObject(Q.FieldByName('id').AsInteger)
        );
        Q.Next;
      end;
    finally
      Q.Free;
    end;
  finally
    DB.Free;
  end;
end;

procedure TFormGestionarProductos.FormCreate(Sender: TObject);
begin
  CargarCategorias;
  CargarEspecies;
end;

// ---------------------------------------------------------------------------
// Insertar producto
// ---------------------------------------------------------------------------
procedure TFormGestionarProductos.bInsertarProductoClick(Sender: TObject);
var
  Producto   : TProducto;
  Service    : TProductoService;
  DB         : TDB;
  CategoriaID: Integer;
  EspecieID  : Integer;
  PrecioFinal: Double;
begin
  if not ValidarCampos then Exit;

  CategoriaID := Integer(cmbCategoriaProducto.Items.Objects[cmbCategoriaProducto.ItemIndex]);
  EspecieID   := Integer(cmbEspecie.Items.Objects[cmbEspecie.ItemIndex]);
  // Normalizar coma a punto antes de convertir
  PrecioFinal := StrToFloat(StringReplace(txtPrecioProducto.Text, ',', '.', []));

  Producto := TProducto.Create(
    0,
    txtNombreProducto.Text,
    txtDescripcionProducto.Text,
    CategoriaID,
    EspecieID,
    PrecioFinal,
    StrToInt(txtStockProducto.Text),
    StrToInt(txtStockMinimo.Text),
    1,
    Now
  );

  DB      := TDB.Create;
  Service := TProductoService.Create(DB);
  try
    try
      if Service.Insertar(
        Producto.Nombre,
        Producto.Descripcion,
        Producto.CategoriaId,
        Producto.EspecieId,
        Producto.Precio,
        Producto.Stock,
        Producto.StockMinimo
      ) then
      begin
        ShowMessage('Producto insertado correctamente.');
        LimpiarCampos;
      end
      else
        ShowMessage('Error al insertar el producto.');
    except
      on E: Exception do
        ShowMessage('Error: ' + E.Message);
    end;
  finally
    Producto.Free;
    Service.Free;
    DB.Free;
  end;
end;

// ---------------------------------------------------------------------------
// Modificar producto
// ---------------------------------------------------------------------------
procedure TFormGestionarProductos.bModificarProductoClick(Sender: TObject);
var
  DB         : TDB;
  Service    : TProductoService;
  Q          : TFDQuery;
  sId        : string;
  nId        : Integer;
  Nombre     : string;
  Descripcion: string;
  Precio     : Double;
  Stock      : Integer;
  StockMinimo: Integer;
  CategoriaID: Integer;
  EspecieID  : Integer;
  // Errores de campos que el usuario haya rellenado
  ErrPrecio  : string;
  ErrStock   : string;
  ErrStockMin: string;
  Resumen    : string;
begin
  // 1. Pedir ID
  sId := '';
  if not InputQuery('Modificar producto', 'ID del producto:', sId) then Exit;
  if not TryStrToInt(sId, nId) then
  begin
    ShowMessage('El ID debe ser un número válido.');
    Exit;
  end;

  // 2. Validar solo los campos que el usuario ha rellenado
  ErrPrecio   := '';
  ErrStock    := '';
  ErrStockMin := '';

  if Trim(txtPrecioProducto.Text) <> '' then
    ErrPrecio := TValidacion.Precio(txtPrecioProducto.Text);
  if Trim(txtStockProducto.Text) <> '' then
    ErrStock := TValidacion.Stock(txtStockProducto.Text, 'El stock');
  if Trim(txtStockMinimo.Text) <> '' then
    ErrStockMin := TValidacion.Stock(txtStockMinimo.Text, 'El stock mínimo');

  Resumen := TValidacion.ValidarTodo([ErrPrecio, ErrStock, ErrStockMin]);
  if Resumen <> '' then
  begin
    ShowMessage(Resumen);
    Exit;
  end;

  DB      := TDB.Create;
  Service := TProductoService.Create(DB);
  try
    // 3. Traer datos actuales
    Q := DB.EjecutarConsulta('SELECT * FROM productos WHERE id=' + IntToStr(nId));
    try
      if Q.Eof then
      begin
        ShowMessage('Producto no encontrado.');
        Exit;
      end;

      // 4. Mezclar: campo de pantalla si relleno, BD si vacío
      if Trim(txtNombreProducto.Text) <> '' then
        Nombre := Trim(txtNombreProducto.Text)
      else
        Nombre := Q.FieldByName('nombre').AsString;

      if Trim(txtDescripcionProducto.Text) <> '' then
        Descripcion := Trim(txtDescripcionProducto.Text)
      else
        Descripcion := Q.FieldByName('descripcion').AsString;

      if Trim(txtPrecioProducto.Text) <> '' then
        Precio := StrToFloat(StringReplace(txtPrecioProducto.Text, ',', '.', []))
      else
        Precio := Q.FieldByName('precio').AsFloat;

      if Trim(txtStockProducto.Text) <> '' then
        Stock := StrToInt(txtStockProducto.Text)
      else
        Stock := Q.FieldByName('stock').AsInteger;

      if Trim(txtStockMinimo.Text) <> '' then
        StockMinimo := StrToInt(txtStockMinimo.Text)
      else
        StockMinimo := Q.FieldByName('stock_minimo').AsInteger;

      if cmbCategoriaProducto.ItemIndex >= 0 then
        CategoriaID := Integer(cmbCategoriaProducto.Items.Objects[cmbCategoriaProducto.ItemIndex])
      else
        CategoriaID := Q.FieldByName('categoria_id').AsInteger;

      if cmbEspecie.ItemIndex >= 0 then
        EspecieID := Integer(cmbEspecie.Items.Objects[cmbEspecie.ItemIndex])
      else
        EspecieID := Q.FieldByName('especie_id').AsInteger;

    finally
      Q.Free;
    end;

    // 5. Actualizar
    try
      if Service.Modificar(nId, Nombre, Descripcion, CategoriaID, EspecieID,
                           Precio, Stock, StockMinimo) then
        ShowMessage('Producto modificado correctamente.')
      else
        ShowMessage('No se pudo modificar el producto.');
    except
      on E: Exception do
        ShowMessage('Error: ' + E.Message);
    end;

  finally
    Service.Free;
    DB.Free;
  end;
end;

// ---------------------------------------------------------------------------
// Eliminar producto
// ---------------------------------------------------------------------------
procedure TFormGestionarProductos.bEliminarClick(Sender: TObject);
var
  DB     : TDB;
  Service: TProductoService;
  sId    : string;
  nId    : Integer;
begin
  sId := '';
  if not InputQuery('Eliminar producto', 'ID del producto:', sId) then Exit;
  if not TryStrToInt(sId, nId) then
  begin
    ShowMessage('El ID debe ser un número válido.');
    Exit;
  end;

  if MessageDlg('¿Eliminar el producto con ID ' + sId + '?',
                mtConfirmation, [mbYes, mbNo], 0) <> mrYes then Exit;

  DB      := TDB.Create;
  Service := TProductoService.Create(DB);
  try
    try
      if Service.Eliminar(nId) then
        ShowMessage('Producto eliminado correctamente.')
      else
        ShowMessage('No se encontró el producto con ese ID.');
    except
      on E: Exception do
        ShowMessage('Error: ' + E.Message);
    end;
  finally
    Service.Free;
    DB.Free;
  end;
end;

end.
