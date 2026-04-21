unit uCliente;

interface

type

//Clase para crear a un cliente
  TCliente = class
  private
    FId: Integer;
    FNombre: string;
    FTelefono: string;
    FEmail: string;
    FActivo: Integer;

  public
    constructor Create; overload;
    constructor Create(AId: Integer; ANombre, ATelefono, AEmail: string;AActivo: Integer); overload;


    //Propiedades de un cliente
    property Id: Integer read FId write FId;
    property Nombre: string read FNombre write FNombre;
    property Telefono: string read FTelefono write FTelefono;
    property Email: string read FEmail write FEmail;
    property Activo:Integer read FActivo write FActivo;
  end;

implementation

constructor TCliente.Create;
begin
end;

//Constructor de la clase del cliente
constructor TCliente.Create(AId: Integer; ANombre, ATelefono, AEmail: string;AActivo: Integer);
begin
  FId := AId;
  FNombre := ANombre;
  FTelefono := ATelefono;
  FEmail := AEmail;
  FActivo := AActivo;
end;

end.
