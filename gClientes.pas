unit gClientes;

interface

uses
  uCliente, uDB, FireDAC.Comp.Client, System.SysUtils;

type
//Clase para gestionar los datos de los clientes
  TClienteService = class
  private
    FDB: TDB;
  public
    constructor Create(ADB: TDB);
    function InsertarCliente(ACliente: TCliente): Boolean;
    function ModificarCliente(ACliente: TCliente): Boolean;
    function EliminarCliente(IdCliente: Integer): Boolean;
  end;

implementation

constructor TClienteService.Create(ADB: TDB);
begin
  FDB := ADB;
end;

//Funcion para insertar a un nuevo cliente
function TClienteService.InsertarCliente(ACliente: TCliente): Boolean;
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := FDB.GetConnection;
    Query.SQL.Text :=
      'INSERT INTO clientes (nombre, telefono, email,activo, fecha_registro) ' +
      'VALUES (:n, :t, :e, :a, :f)';

    Query.ParamByName('n').AsString   := ACliente.Nombre;
    Query.ParamByName('t').AsString   := ACliente.Telefono;
    Query.ParamByName('e').AsString   := ACliente.Email;
    Query.ParamByName('a').AsInteger  := ACliente.Activo;
    Query.ParamByName('f').AsDateTime := Now;

    Query.ExecSQL;
    Result := True;

  finally
    Query.Free;
  end;
end;


//Funcion para modificar los datos de un cliente
function TClienteService.ModificarCliente(ACliente: TCliente): Boolean;
var
  Query: TFDQuery;
  sSQL: string;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := FDB.GetConnection;

    sSQL := 'UPDATE clientes SET activo = :a';

    if ACliente.Nombre <> '' then
      sSQL := sSQL + ', nombre = :n';

    if ACliente.Telefono <> '' then
      sSQL := sSQL + ', telefono = :t';

    if ACliente.Email <> '' then
      sSQL := sSQL + ', email = :e';

    sSQL := sSQL + ' WHERE id = :id';

    Query.SQL.Text := sSQL;

    Query.ParamByName('a').AsInteger := ACliente.Activo;

    if ACliente.Nombre <> '' then
      Query.ParamByName('n').AsString := ACliente.Nombre;

    if ACliente.Telefono <> '' then
      Query.ParamByName('t').AsString := ACliente.Telefono;

    if ACliente.Email <> '' then
      Query.ParamByName('e').AsString := ACliente.Email;

    Query.ParamByName('id').AsInteger := ACliente.Id;

    Query.ExecSQL;
    Result := Query.RowsAffected > 0;

  finally
    Query.Free;
  end;
end;


//Funcion para eliminar un cliente
function TClienteService.EliminarCliente(IdCliente: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := FDB.GetConnection;
    Query.SQL.Text := 'DELETE FROM clientes WHERE id = :id';
    Query.ParamByName('id').AsInteger := IdCliente;

    Query.ExecSQL;
    Result := Query.RowsAffected > 0;

  finally
    Query.Free;
  end;
end;

end.
