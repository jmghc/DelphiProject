unit gUsuario;

interface

uses
  uUsuario, uDB, FireDAC.Comp.Client, System.SysUtils;

type
  TUsuarioService = class
  private
    FDB: TDB;

    function HashMD5(const Value: string): string;

  public
    constructor Create(ADB: TDB);

    function Login(AUsername, APassword: string): TUsuario;
    function Registrar(AUsuario: TUsuario): Boolean;
  end;

implementation

uses
  System.Hash;

constructor TUsuarioService.Create(ADB: TDB);
begin
  FDB := ADB;
end;


//Funcion encriptar la contraseña
function TUsuarioService.HashMD5(const Value: string): string;
begin
  Result := THashMD5.GetHashString(Value);
end;

//Funcion para comprobar si el usuario está logeado
function TUsuarioService.Login(AUsername, APassword: string): TUsuario;
var
  Query: TFDQuery;
begin
  Result := nil;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := FDB.GetConnection;
    Query.SQL.Text :=
      'SELECT * FROM usuarios WHERE username = :u AND password = :p AND activo = 1';

    Query.ParamByName('u').AsString := AUsername;
    Query.ParamByName('p').AsString := HashMD5(APassword);

    Query.Open;

    if not Query.IsEmpty then
    begin
      Result := TUsuario.Create;
      Result.Id := Query.FieldByName('id').AsInteger;
      Result.Nombre := Query.FieldByName('nombre').AsString;
      Result.Username := Query.FieldByName('username').AsString;

      if Query.FieldByName('rol').AsString = 'admin' then
        Result.Rol := ruAdmin
      else
        Result.Rol := ruCajero;

      Result.Activo := True;
    end;

  finally
    Query.Free;
  end;
end;


//Funcion para registar a un nuevo usuario
function TUsuarioService.Registrar(AUsuario: TUsuario): Boolean;
var
  Query: TFDQuery;
begin
  Result := False;

  Query := TFDQuery.Create(nil);
  try
    Query.Connection := FDB.GetConnection;
    Query.SQL.Text :=
      'INSERT INTO usuarios (nombre, username, password, rol) ' +
      'VALUES (:n, :u, :p, :r)';

    Query.ParamByName('n').AsString := AUsuario.Nombre;
    Query.ParamByName('u').AsString := AUsuario.Username;
    Query.ParamByName('p').AsString := HashMD5(AUsuario.Password);

    if AUsuario.Rol = ruAdmin then
      Query.ParamByName('r').AsString := 'admin'
    else
      Query.ParamByName('r').AsString := 'cajero';

    Query.ExecSQL;

    Result := True;

  finally
    Query.Free;
  end;
end;

end.
