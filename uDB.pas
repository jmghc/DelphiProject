unit uDB;

interface

uses
  System.SysUtils,
  FireDAC.Comp.Client,
  FireDAC.Stan.Def,
  FireDAC.Stan.Async,
  FireDAC.DApt,
  FireDAC.Phys,
  FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef,
  FireDAC.UI.Intf,
  FireDAC.VCLUI.Wait,
  FireDAC.Stan.Pool;

type
  TDB = class
  private
    FConnection: TFDConnection;
  public
    constructor Create;
    destructor Destroy; override;

    function GetConnection: TFDConnection;
    function EjecutarConsulta(const SQL: string): TFDQuery;
    function EjecutarComando(const SQL: string): Boolean;
  end;

implementation

constructor TDB.Create;
begin
  FConnection := TFDConnection.Create(nil);
  FConnection.Params.DriverID := 'SQLite';
  FConnection.Params.Values['Database'] := 'tienda_mascotas.db';
  FConnection.Params.Values['LockingMode'] := 'Normal';
  FConnection.Params.Values['Encrypt'] := 'No';
  FConnection.LoginPrompt := False;

  try
    FConnection.Connected := True;
  except
    on E: Exception do
      raise Exception.Create('Error de conexión: ' + E.Message);
  end;
end;

destructor TDB.Destroy;
begin
  if FConnection.Connected then
    FConnection.Connected := False;

  FConnection.Free;
  inherited;
end;

//Conexion con la base de datos
function TDB.GetConnection: TFDConnection;
begin
  Result := FConnection;
end;


//Funcion para ejercutar una consulta
//Recibe un sql que es la consulta que se tiene que ejecutar
function TDB.EjecutarConsulta(const SQL: string): TFDQuery;
begin
  Result := TFDQuery.Create(nil);
  try
    Result.Connection := FConnection;
    Result.SQL.Text := SQL;
    Result.Open;
  except
    Result.Free;
    raise;
  end;
end;

//Consultas
function TDB.EjecutarComando(const SQL: string): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := FConnection;
    Query.SQL.Text := SQL;
    Query.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
  Query.Free;
end;

end.
