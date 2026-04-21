unit uUsuario;

interface

type
  TRolUsuario = (ruAdmin, ruCajero);
  //Clase de usuario del sistema
  TUsuario = class
  private
    FId: Integer;
    FNombre: string;
    FUsername: string;
    FPassword: string;
    FRol: TRolUsuario;
    FActivo: Boolean;

  public
    constructor Create;


    //Propiedades de la clase de usuario para
    property Id: Integer read FId write FId;
    property Nombre: string read FNombre write FNombre;
    property Username: string read FUsername write FUsername;
    property Password: string read FPassword write FPassword;
    property Rol: TRolUsuario read FRol write FRol;
    property Activo: Boolean read FActivo write FActivo;
  end;

implementation

constructor TUsuario.Create;
begin
end;

end.
