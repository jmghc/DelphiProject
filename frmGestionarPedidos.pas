unit frmGestionarPedidos;

interface

uses
  Winapi.Windows, Winapi.Messages,
  System.SysUtils, System.Variants, System.Classes,
  System.UITypes, System.Generics.Collections,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  gPedidos, uPedido, uDB,
  uValidacion;

type
  TProductoTemp = record
    ProductoId: Integer;
    Cantidad  : Integer;
    Precio    : Double;
  end;

type
  TFormGestionarPedidos = class(TForm)
    lFechaPedido          : TLabel;
    lEstadoPedido         : TLabel;
    lObservacionPedido    : TLabel;
    lClientePedido        : TLabel;
    lCantidadProducto     : TLabel;
    lTituloGestionPedidos : TLabel;
    lSeleccionProducto    : TLabel;
    cmbClientePedido      : TComboBox;
    cmbSeleccionarProducto: TComboBox;
    txtFechaPedido        : TEdit;
    txtEstadoPedio        : TEdit;
    txtObservacionPedido  : TEdit;
    txtCantidadProducto   : TEdit;
    bInsertarPedido       : TButton;
    bModificarPedido      : TButton;
    bEliminarPedido       : TButton;
    bInsertarProducto     : TButton;
    bBorrarProducto       : TButton;

    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure bInsertarPedidoClick(Sender: TObject);
    procedure bModificarPedidoClick(Sender: TObject);
    procedure bEliminarPedidoClick(Sender: TObject);
    procedure bInsertarProductoClick(Sender: TObject);
    procedure bBorrarProductoClick(Sender: TObject);

  private
    FListaProductos: TList<TProductoTemp>;

    procedure CargarClientes;
    procedure CargarProductos;
    procedure LimpiarFormulario;
    function  ValidarPedido: Boolean;
    function  ValidarLineaProducto: Boolean;  // <-- nueva
  public
  end;

var
  FormGestionarPedidos: TFormGestionarPedidos;

implementation

{$R *.dfm}

// ---------------------------------------------------------------------------
// Inicialización y destrucción
// ---------------------------------------------------------------------------
procedure TFormGestionarPedidos.FormCreate(Sender: TObject);
begin
  FListaProductos     := TList<TProductoTemp>.Create;
  txtFechaPedido.Text := DateToStr(Now);
  txtEstadoPedio.Text := 'pendiente';
  CargarClientes;
  CargarProductos;
end;

procedure TFormGestionarPedidos.FormDestroy(Sender: TObject);
begin
  FListaProductos.Free;
end;

// ---------------------------------------------------------------------------
// Carga de combos
// ---------------------------------------------------------------------------
procedure TFormGestionarPedidos.CargarClientes;
var
  DB     : TDB;
  Service: TPedidoServices;
  Items  : TArray<TClienteItem>;
  I      : Integer;
begin
  DB      := TDB.Create;
  Service := TPedidoServices.Create(DB);
  try
    Items := Service.ObtenerClientes;
    cmbClientePedido.Items.Clear;
    for I := 0 to High(Items) do
      cmbClientePedido.Items.AddObject(
        Items[I].Nombre,
        TObject(NativeInt(Items[I].Id))
      );
  finally
    Service.Free;
    DB.Free;
  end;
end;

procedure TFormGestionarPedidos.CargarProductos;
var
  DB     : TDB;
  Service: TPedidoServices;
  Items  : TArray<TProductoItem>;
  I      : Integer;
begin
  DB      := TDB.Create;
  Service := TPedidoServices.Create(DB);
  try
    Items := Service.ObtenerProductos;
    cmbSeleccionarProducto.Items.Clear;
    for I := 0 to High(Items) do
      cmbSeleccionarProducto.Items.AddObject(
        Items[I].Nombre + ' ($' + FormatFloat('0.00', Items[I].Precio) + ')',
        TObject(NativeInt(Items[I].Id))
      );
  finally
    Service.Free;
    DB.Free;
  end;
end;

// ---------------------------------------------------------------------------
// Validación de la línea de producto antes de añadirla a FListaProductos
// Usa TValidacion.Stock para la cantidad
// ---------------------------------------------------------------------------
function TFormGestionarPedidos.ValidarLineaProducto: Boolean;
var
  ErrCantidad: string;
  Resumen    : string;
begin
  Result  := False;
  Resumen := '';

  if cmbSeleccionarProducto.ItemIndex < 0 then
    Resumen := Resumen + '- Seleccione un producto.' + sLineBreak;

  // Reutilizamos Stock: cantidad >= 1
  ErrCantidad := TValidacion.Stock(txtCantidadProducto.Text, 'La cantidad');
  if ErrCantidad <> '' then
    Resumen := Resumen + '- ' + ErrCantidad + sLineBreak;

  // Stock permite 0, pero en un pedido la cantidad mínima es 1
  if (Trim(txtCantidadProducto.Text) <> '') and
     (StrToIntDef(txtCantidadProducto.Text, 0) = 0) then
    Resumen := Resumen + '- La cantidad debe ser al menos 1.' + sLineBreak;

  Resumen := Trim(Resumen);
  if Resumen <> '' then
    ShowMessage(Resumen)
  else
    Result := True;
end;

// ---------------------------------------------------------------------------
// Validación global del pedido antes de insertar o modificar
// ---------------------------------------------------------------------------
function TFormGestionarPedidos.ValidarPedido: Boolean;
var
  Resumen: string;
begin
  Result  := False;
  Resumen := '';

  if cmbClientePedido.ItemIndex < 0 then
    Resumen := Resumen + '- Debe seleccionar un cliente.' + sLineBreak;

  if Trim(txtEstadoPedio.Text) = '' then
    Resumen := Resumen + '- El estado no puede estar vacío.' + sLineBreak;

  if FListaProductos.Count = 0 then
    Resumen := Resumen + '- Debe agregar al menos un producto al pedido.' + sLineBreak;

  Resumen := Trim(Resumen);
  if Resumen <> '' then
    ShowMessage(Resumen)
  else
    Result := True;
end;

// ---------------------------------------------------------------------------
// Gestión de la lista temporal de productos
// ---------------------------------------------------------------------------
procedure TFormGestionarPedidos.bInsertarProductoClick(Sender: TObject);
var
  DB     : TDB;
  Service: TPedidoServices;
  Items  : TArray<TProductoItem>;
  P      : TProductoTemp;
  Idx    : Integer;
  J      : Integer;
begin
  if not ValidarLineaProducto then Exit;

  Idx := cmbSeleccionarProducto.ItemIndex;

  DB      := TDB.Create;
  Service := TPedidoServices.Create(DB);
  try
    Items        := Service.ObtenerProductos;
    P.ProductoId := Integer(NativeInt(cmbSeleccionarProducto.Items.Objects[Idx]));
    P.Cantidad   := StrToInt(txtCantidadProducto.Text);
    P.Precio     := 0;

    for J := 0 to High(Items) do
      if Items[J].Id = P.ProductoId then
      begin
        P.Precio := Items[J].Precio;
        Break;
      end;
  finally
    Service.Free;
    DB.Free;
  end;

  FListaProductos.Add(P);
  ShowMessage(
    'Producto agregado.' + sLineBreak +
    'Productos en el pedido: ' + FListaProductos.Count.ToString
  );
  txtCantidadProducto.Clear;
  cmbSeleccionarProducto.ItemIndex := -1;
end;

procedure TFormGestionarPedidos.bBorrarProductoClick(Sender: TObject);
begin
  cmbSeleccionarProducto.ItemIndex := -1;
  txtCantidadProducto.Clear;
end;

// ---------------------------------------------------------------------------
// CRUD de pedidos
// ---------------------------------------------------------------------------
procedure TFormGestionarPedidos.bInsertarPedidoClick(Sender: TObject);
var
  DB      : TDB;
  Service : TPedidoServices;
  Pedido  : TPedido;
  PedidoId: Integer;
  Total   : Double;
  I       : Integer;
begin
  if not ValidarPedido then Exit;

  Total := 0;
  for I := 0 to FListaProductos.Count - 1 do
    Total := Total + (FListaProductos[I].Precio * FListaProductos[I].Cantidad);

  Pedido  := nil;
  DB      := TDB.Create;
  Service := TPedidoServices.Create(DB);
  try
    Pedido             := TPedido.Create;
    Pedido.ClienteId   := Integer(NativeInt(
                            cmbClientePedido.Items.Objects[cmbClientePedido.ItemIndex]));
    Pedido.UsuarioId   := 1;  // sustituir por el usuario de sesión
    Pedido.Fecha       := Now;
    Pedido.Estado      := Trim(txtEstadoPedio.Text);
    Pedido.Total       := Total;
    Pedido.Observacion := Trim(txtObservacionPedido.Text);

    try
      PedidoId := Service.InsertarPedido(Pedido);

      for I := 0 to FListaProductos.Count - 1 do
        Service.InsertarDetallePedido(
          PedidoId,
          FListaProductos[I].ProductoId,
          FListaProductos[I].Cantidad,
          FListaProductos[I].Precio
        );

      ShowMessage(
        'Pedido registrado correctamente.' + sLineBreak +
        'ID del pedido: ' + PedidoId.ToString + sLineBreak +
        'Total: $' + FormatFloat('0.00', Total)
      );
      LimpiarFormulario;

    except
      on E: Exception do
        ShowMessage('Error al insertar el pedido: ' + E.Message);
    end;

  finally
    Pedido.Free;
    Service.Free;
    DB.Free;
  end;
end;

procedure TFormGestionarPedidos.bModificarPedidoClick(Sender: TObject);
var
  DB     : TDB;
  Service: TPedidoServices;
  Pedido : TPedido;
  sId    : string;
  nId    : Integer;
begin
  sId := '';
  if not InputQuery('Modificar pedido', 'Ingrese el ID del pedido:', sId) then Exit;
  if not TryStrToInt(sId, nId) then
  begin
    ShowMessage('El ID debe ser un número válido.');
    Exit;
  end;
  if not ValidarPedido then Exit;

  Pedido  := nil;
  DB      := TDB.Create;
  Service := TPedidoServices.Create(DB);
  try
    Pedido             := TPedido.Create;
    Pedido.Id          := nId;
    Pedido.ClienteId   := Integer(NativeInt(
                            cmbClientePedido.Items.Objects[cmbClientePedido.ItemIndex]));
    Pedido.Fecha       := Now;
    Pedido.Estado      := Trim(txtEstadoPedio.Text);
    Pedido.Observacion := Trim(txtObservacionPedido.Text);
    Pedido.Total       := 0;

    try
      if Service.ModificarPedido(Pedido) then
        ShowMessage('Pedido modificado correctamente.')
      else
        ShowMessage('No se pudo modificar el pedido.');
    except
      on E: Exception do
        ShowMessage('Error al modificar: ' + E.Message);
    end;

  finally
    Pedido.Free;
    Service.Free;
    DB.Free;
  end;
end;

procedure TFormGestionarPedidos.bEliminarPedidoClick(Sender: TObject);
var
  DB     : TDB;
  Service: TPedidoServices;
  sId    : string;
  nId    : Integer;
begin
  sId := '';
  if not InputQuery('Eliminar pedido', 'Ingrese el ID del pedido:', sId) then Exit;
  if not TryStrToInt(sId, nId) then
  begin
    ShowMessage('El ID debe ser un número válido.');
    Exit;
  end;

  if MessageDlg(
    '¿Eliminar el pedido ID ' + sId + '?' + sLineBreak +
    'También se eliminará el detalle del pedido.',
    mtWarning, [mbYes, mbNo], 0) <> mrYes then Exit;

  DB      := TDB.Create;
  Service := TPedidoServices.Create(DB);
  try
    try
      if Service.EliminarPedido(nId) then
        ShowMessage('Pedido eliminado correctamente.')
      else
        ShowMessage('No se pudo eliminar el pedido.');
    except
      on E: Exception do
        ShowMessage('Error al eliminar: ' + E.Message);
    end;
  finally
    Service.Free;
    DB.Free;
  end;
end;

// ---------------------------------------------------------------------------
// Limpiar formulario
// ---------------------------------------------------------------------------
procedure TFormGestionarPedidos.LimpiarFormulario;
begin
  cmbClientePedido.ItemIndex       := -1;
  cmbSeleccionarProducto.ItemIndex := -1;
  txtEstadoPedio.Text              := 'pendiente';
  txtObservacionPedido.Clear;
  txtCantidadProducto.Clear;
  FListaProductos.Clear;
end;

end.
