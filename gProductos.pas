unit gProductos;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  FireDAC.Comp.Client,
  uProducto,
  uDB;

type
  TProductoService = class
  private
    FDB: TDB;
    function GetConnection: TFDConnection;
  public
    constructor Create(ADB: TDB);
    destructor Destroy; override;

    function Insertar(ANombre, ADescripcion: string;
                      ACategoriaId, AEspecieId: Integer;
                      APrecio: Double;
                      AStock, AStockMinimo: Integer): Boolean;

    function Modificar(AId: Integer;
                       ANombre, ADescripcion: string;
                       ACategoriaId, AEspecieId: Integer;
                       APrecio: Double;
                       AStock, AStockMinimo: Integer): Boolean;

    function Eliminar(AId: Integer): Boolean;

    function ObtenerTodos: TObjectList<TProducto>;
    function ObtenerPorId(AId: Integer): TProducto;
    function BuscarPorNombre(ANombre: string): TObjectList<TProducto>;

    function ExisteNombre(ANombre: string; AIdExcluir: Integer = -1): Boolean;
    function TieneStockBajo: Boolean;
  end;

implementation

constructor TProductoService.Create(ADB: TDB);
begin
  FDB := ADB;
end;

destructor TProductoService.Destroy;
begin
  inherited;
end;

//Funcion para obtener la conexion de la clase DB
function TProductoService.GetConnection: TFDConnection;
begin
  Result := FDB.GetConnection;
end;

//Funcion para insertar un nuevo producto
function TProductoService.Insertar(ANombre, ADescripcion: string;
  ACategoriaId, AEspecieId: Integer;
  APrecio: Double;
  AStock, AStockMinimo: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := GetConnection;
    Query.SQL.Text :=
      'INSERT INTO productos ' +
      '(nombre, descripcion, categoria_id, especie_id, precio, stock, stock_minimo, activo, fecha_registro) ' +
      'VALUES (:nombre, :descripcion, :categoria_id, :especie_id, :precio, :stock, :stock_minimo, 1, :fecha_registro)';

    Query.ParamByName('nombre').AsString          := Trim(ANombre);
    Query.ParamByName('descripcion').AsString     := Trim(ADescripcion);
    Query.ParamByName('categoria_id').AsInteger   := ACategoriaId;
    Query.ParamByName('especie_id').AsInteger     := AEspecieId;
    Query.ParamByName('precio').AsFloat           := APrecio;
    Query.ParamByName('stock').AsInteger          := AStock;
    Query.ParamByName('stock_minimo').AsInteger   := AStockMinimo;
    Query.ParamByName('fecha_registro').AsDateTime:= Now;

    Query.ExecSQL;
    Result := True;
  finally
    Query.Free;
  end;
end;


//Funcion para modificar los datos de un producto
function TProductoService.Modificar(AId: Integer;
  ANombre, ADescripcion: string;
  ACategoriaId, AEspecieId: Integer;
  APrecio: Double;
  AStock, AStockMinimo: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := GetConnection;
    Query.SQL.Text :=
      'UPDATE productos SET ' +
      'nombre = :nombre, ' +
      'descripcion = :descripcion, ' +
      'categoria_id = :categoria_id, ' +
      'especie_id = :especie_id, ' +
      'precio = :precio, ' +
      'stock = :stock, ' +
      'stock_minimo = :stock_minimo ' +
      'WHERE id = :id AND activo = 1';

    Query.ParamByName('nombre').AsString        := Trim(ANombre);
    Query.ParamByName('descripcion').AsString   := Trim(ADescripcion);
    Query.ParamByName('categoria_id').AsInteger := ACategoriaId;
    Query.ParamByName('especie_id').AsInteger   := AEspecieId;
    Query.ParamByName('precio').AsFloat         := APrecio;
    Query.ParamByName('stock').AsInteger        := AStock;
    Query.ParamByName('stock_minimo').AsInteger := AStockMinimo;
    Query.ParamByName('id').AsInteger           := AId;

    Query.ExecSQL;
    Result := Query.RowsAffected > 0;
  finally
    Query.Free;
  end;
end;

//Funcion para eliminar a un producto
function TProductoService.Eliminar(AId: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := GetConnection;
    Query.SQL.Text :=
      'UPDATE productos SET activo = 0 WHERE id = :id AND activo = 1';

    Query.ParamByName('id').AsInteger := AId;
    Query.ExecSQL;

    Result := Query.RowsAffected > 0;
  finally
    Query.Free;
  end;
end;


//Funcion para obtener todos los productos y guardarlos en una lista de productos
function TProductoService.ObtenerTodos: TObjectList<TProducto>;
var
  Query: TFDQuery;
begin
  Result := TObjectList<TProducto>.Create(True);
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := GetConnection;
    Query.SQL.Text :=
      'SELECT * FROM productos WHERE activo = 1 ORDER BY nombre';

    Query.Open;

    while not Query.Eof do
    begin
      Result.Add(TProducto.Create(
        Query.FieldByName('id').AsInteger,
        Query.FieldByName('nombre').AsString,
        Query.FieldByName('descripcion').AsString,
        Query.FieldByName('categoria_id').AsInteger,
        Query.FieldByName('especie_id').AsInteger,
        Query.FieldByName('precio').AsFloat,
        Query.FieldByName('stock').AsInteger,
        Query.FieldByName('stock_minimo').AsInteger,
        Query.FieldByName('activo').AsInteger,
        Query.FieldByName('fecha_registro').AsDateTime
      ));
      Query.Next;
    end;

  finally
    Query.Free;
  end;
end;


//Funcion para obtener un producto por id
function TProductoService.ObtenerPorId(AId: Integer): TProducto;
var
  Query: TFDQuery;
begin
  Result := nil;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := GetConnection;
    Query.SQL.Text :=
      'SELECT * FROM productos WHERE id = :id AND activo = 1';

    Query.ParamByName('id').AsInteger := AId;
    Query.Open;

    if not Query.IsEmpty then
      Result := TProducto.Create(
        Query.FieldByName('id').AsInteger,
        Query.FieldByName('nombre').AsString,
        Query.FieldByName('descripcion').AsString,
        Query.FieldByName('categoria_id').AsInteger,
        Query.FieldByName('especie_id').AsInteger,
        Query.FieldByName('precio').AsFloat,
        Query.FieldByName('stock').AsInteger,
        Query.FieldByName('stock_minimo').AsInteger,
        Query.FieldByName('activo').AsInteger,
        Query.FieldByName('fecha_registro').AsDateTime
      );

  finally
    Query.Free;
  end;
end;


//Funcion para buscar un producto por el nombre
function TProductoService.BuscarPorNombre(ANombre: string): TObjectList<TProducto>;
var
  Query: TFDQuery;
begin
  Result := TObjectList<TProducto>.Create(True);
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := GetConnection;
    Query.SQL.Text :=
      'SELECT * FROM productos WHERE nombre LIKE :nombre AND activo = 1';

    Query.ParamByName('nombre').AsString := '%' + Trim(ANombre) + '%';
    Query.Open;

    while not Query.Eof do
    begin
      Result.Add(TProducto.Create(
        Query.FieldByName('id').AsInteger,
        Query.FieldByName('nombre').AsString,
        Query.FieldByName('descripcion').AsString,
        Query.FieldByName('categoria_id').AsInteger,
        Query.FieldByName('especie_id').AsInteger,
        Query.FieldByName('precio').AsFloat,
        Query.FieldByName('stock').AsInteger,
        Query.FieldByName('stock_minimo').AsInteger,
        Query.FieldByName('activo').AsInteger,
        Query.FieldByName('fecha_registro').AsDateTime
      ));
      Query.Next;
    end;

  finally
    Query.Free;
  end;
end;


//Funcion para comprobar si existe ese nombre de producto
function TProductoService.ExisteNombre(ANombre: string; AIdExcluir: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := GetConnection;
    Query.SQL.Text :=
      'SELECT COUNT(*) AS total FROM productos ' +
      'WHERE LOWER(nombre) = LOWER(:nombre) AND activo = 1 AND id <> :id';

    Query.ParamByName('nombre').AsString := Trim(ANombre);
    Query.ParamByName('id').AsInteger := AIdExcluir;
    Query.Open;

    Result := Query.FieldByName('total').AsInteger > 0;
  finally
    Query.Free;
  end;
end;


//Funcion para comprobar si el stock está bajo o no
function TProductoService.TieneStockBajo: Boolean;
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := GetConnection;
    Query.SQL.Text :=
      'SELECT COUNT(*) AS total FROM productos ' +
      'WHERE stock <= stock_minimo AND activo = 1';

    Query.Open;
    Result := Query.FieldByName('total').AsInteger > 0;
  finally
    Query.Free;
  end;
end;

end.
