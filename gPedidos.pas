unit gPedidos;

interface

uses
  System.SysUtils,
  FireDAC.Comp.Client,
  uPedido,
  uDB;

type
  // Records para devolver datos a la UI sin acoplar VCL al service
  TClienteItem = record
    Id    : Integer;
    Nombre: string;
  end;

  TProductoItem = record
    Id     : Integer;
    Nombre : string;
    Precio : Double;
  end;

  TPedidoServices = class
  private
    FDB: TDB;
    function GetConnection: TFDConnection;
  public
    constructor Create(ADB: TDB);

    // Carga de combos
    function ObtenerClientes : TArray<TClienteItem>;
    function ObtenerProductos: TArray<TProductoItem>;

    // CRUD pedidos
    function InsertarPedido(APedido: TPedido): Integer;  // devuelve el ID insertado
    function ModificarPedido(APedido: TPedido): Boolean;
    function EliminarPedido(AIdPedido: Integer): Boolean;

    // Detalle
    function InsertarDetallePedido(APedidoId, AProductoId,
                                   ACantidad: Integer;
                                   APrecio: Double): Boolean;
    procedure EliminarDetallePedido(APedidoId: Integer);
  end;

implementation

constructor TPedidoServices.Create(ADB: TDB);
begin
  FDB := ADB;
end;

function TPedidoServices.GetConnection: TFDConnection;
begin
  Result := FDB.GetConnection;
end;

//Funcion para obtener los clientes
function TPedidoServices.ObtenerClientes: TArray<TClienteItem>;
var
  Q    : TFDQuery;
  Lista: TArray<TClienteItem>;
  N    : Integer;
begin
  SetLength(Lista, 0);
  N := 0;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := GetConnection;
    Q.SQL.Text   := 'SELECT id, nombre FROM clientes WHERE activo = 1 ORDER BY nombre';
    Q.Open;
    while not Q.Eof do
    begin
      SetLength(Lista, N + 1);
      Lista[N].Id     := Q.FieldByName('id').AsInteger;
      Lista[N].Nombre := Q.FieldByName('nombre').AsString;
      Inc(N);
      Q.Next;
    end;
  finally
    Q.Free;
  end;

  Result := Lista;
end;


//Funcion para obtener los productos
function TPedidoServices.ObtenerProductos: TArray<TProductoItem>;
var
  Q    : TFDQuery;
  Lista: TArray<TProductoItem>;
  N    : Integer;
begin
  SetLength(Lista, 0);
  N := 0;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := GetConnection;
    Q.SQL.Text   :=
      'SELECT id, nombre, precio FROM productos WHERE activo = 1 ORDER BY nombre';
    Q.Open;
    while not Q.Eof do
    begin
      SetLength(Lista, N + 1);
      Lista[N].Id     := Q.FieldByName('id').AsInteger;
      Lista[N].Nombre := Q.FieldByName('nombre').AsString;
      Lista[N].Precio := Q.FieldByName('precio').AsFloat;
      Inc(N);
      Q.Next;
    end;
  finally
    Q.Free;
  end;

  Result := Lista;
end;


//Funcion para insertar un pedido
function TPedidoServices.InsertarPedido(APedido: TPedido): Integer;
var
  Q: TFDQuery;
begin
  Result := -1;

  if APedido.ClienteId <= 0 then
    raise Exception.Create('Debe seleccionar un cliente.');
  if APedido.Estado = '' then
    raise Exception.Create('El estado no puede estar vacío.');

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := GetConnection;
    Q.SQL.Text   :=
      'INSERT INTO pedidos (cliente_id, usuario_id, fecha, estado, total, observacion) ' +
      'VALUES (:c, :u, :f, :e, :t, :o)';
    Q.ParamByName('c').AsInteger  := APedido.ClienteId;
    Q.ParamByName('u').AsInteger  := APedido.UsuarioId;
    Q.ParamByName('f').AsDateTime := APedido.Fecha;
    Q.ParamByName('e').AsString   := APedido.Estado;
    Q.ParamByName('t').AsFloat    := APedido.Total;
    Q.ParamByName('o').AsString   := APedido.Observacion;
    Q.ExecSQL;
  finally
    Q.Free;
  end;

  // Obtener el ID recién insertado
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := GetConnection;
    Q.SQL.Text   := 'SELECT last_insert_rowid() AS id';
    Q.Open;
    Result := Q.FieldByName('id').AsInteger;
  finally
    Q.Free;
  end;
end;


//Funcion para modificar un pedido
function TPedidoServices.ModificarPedido(APedido: TPedido): Boolean;
var
  Q: TFDQuery;
begin
  Result := False;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := GetConnection;
    Q.SQL.Text   :=
      'UPDATE pedidos SET ' +
      '  cliente_id  = :c, ' +
      '  fecha       = :f, ' +
      '  estado      = :e, ' +
      '  total       = :t, ' +
      '  observacion = :o  ' +
      'WHERE id = :id';
    Q.ParamByName('c').AsInteger  := APedido.ClienteId;
    Q.ParamByName('f').AsDateTime := APedido.Fecha;
    Q.ParamByName('e').AsString   := APedido.Estado;
    Q.ParamByName('t').AsFloat    := APedido.Total;
    Q.ParamByName('o').AsString   := APedido.Observacion;
    Q.ParamByName('id').AsInteger := APedido.Id;
    Q.ExecSQL;
    Result := Q.RowsAffected > 0;

    if not Result then
      raise Exception.Create('No se encontró el pedido con ID ' + APedido.Id.ToString);
  finally
    Q.Free;
  end;
end;


//Funcion para eliminar un pedido
function TPedidoServices.EliminarPedido(AIdPedido: Integer): Boolean;
var
  Q: TFDQuery;
begin
  Result := False;

  // Primero eliminar el detalle (integridad referencial)
  EliminarDetallePedido(AIdPedido);

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := GetConnection;
    Q.SQL.Text   := 'DELETE FROM pedidos WHERE id = :id';
    Q.ParamByName('id').AsInteger := AIdPedido;
    Q.ExecSQL;
    Result := Q.RowsAffected > 0;

    if not Result then
      raise Exception.Create('No se encontró el pedido con ID ' + AIdPedido.ToString);
  finally
    Q.Free;
  end;
end;


//Funcion para insertar los detalles de un pedido
function TPedidoServices.InsertarDetallePedido(APedidoId, AProductoId,
                                               ACantidad: Integer;
                                               APrecio: Double): Boolean;
var
  Q: TFDQuery;
begin
  Result := False;

  // 1. Validar que hay stock suficiente antes de insertar
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := GetConnection;
    Q.SQL.Text   :=
      'SELECT stock FROM productos WHERE id = :id AND activo = 1';
    Q.ParamByName('id').AsInteger := AProductoId;
    Q.Open;

    if Q.IsEmpty then
      raise Exception.Create('El producto no existe.');

    if Q.FieldByName('stock').AsInteger < ACantidad then
      raise Exception.CreateFmt(
        'Stock insuficiente. Disponible: %d, solicitado: %d',
        [Q.FieldByName('stock').AsInteger, ACantidad]
      );
  finally
    Q.Free;
  end;

  //2. Insertar el detalle del pedido
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := GetConnection;
    Q.SQL.Text   :=
      'INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad, precio_unitario, subtotal) ' +
      'VALUES (:p, :pr, :c, :pu, :s)';
    Q.ParamByName('p').AsInteger  := APedidoId;
    Q.ParamByName('pr').AsInteger := AProductoId;
    Q.ParamByName('c').AsInteger  := ACantidad;
    Q.ParamByName('pu').AsFloat   := APrecio;
    Q.ParamByName('s').AsFloat    := APrecio * ACantidad;
    Q.ExecSQL;
  finally
    Q.Free;
  end;

  //3. Descontar el stock del producto
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := GetConnection;
    Q.SQL.Text   :=
      'UPDATE productos SET stock = stock - :cantidad ' +
      'WHERE id = :id';
    Q.ParamByName('cantidad').AsInteger := ACantidad;
    Q.ParamByName('id').AsInteger       := AProductoId;
    Q.ExecSQL;

    Result := True;
  finally
    Q.Free;
  end;
end;

//Eliminar todo el detalle de un pedido
procedure TPedidoServices.EliminarDetallePedido(APedidoId: Integer);
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := GetConnection;
    Q.SQL.Text   := 'DELETE FROM detalle_pedido WHERE pedido_id = :id';
    Q.ParamByName('id').AsInteger := APedidoId;
    Q.ExecSQL;
  finally
    Q.Free;
  end;
end;

end.
