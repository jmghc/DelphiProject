unit uPedido;

interface

uses
  System.SysUtils;

type

//Clase de pedido
  TPedido = class
  private
    FId         : Integer;
    FClienteId  : Integer;
    FUsuarioId  : Integer;
    FFecha      : TDateTime;
    FEstado     : string;
    FTotal      : Double;
    FObservacion: string;
  public
    constructor Create; overload;
    constructor Create(AId, AClienteId, AUsuarioId: Integer;
                       AFecha: TDateTime; AEstado: string;
                       ATotal: Double; AObservacion: string); overload;

    // Propiedades de un pedido
    property Id         : Integer   read FId          write FId;
    property ClienteId  : Integer   read FClienteId   write FClienteId;
    property UsuarioId  : Integer   read FUsuarioId   write FUsuarioId;
    property Fecha      : TDateTime read FFecha       write FFecha;
    property Estado     : string    read FEstado      write FEstado;
    property Total      : Double    read FTotal       write FTotal;
    property Observacion: string    read FObservacion write FObservacion;
  end;

implementation

constructor TPedido.Create;
begin
  FId          := 0;
  FClienteId   := 0;
  FUsuarioId   := 0;
  FFecha       := Now;
  FEstado      := 'pendiente';
  FTotal       := 0.0;
  FObservacion := '';
end;

constructor TPedido.Create(AId, AClienteId, AUsuarioId: Integer;
                            AFecha: TDateTime; AEstado: string;
                            ATotal: Double; AObservacion: string);
begin
  FId          := AId;
  FClienteId   := AClienteId;
  FUsuarioId   := AUsuarioId;
  FFecha       := AFecha;
  FEstado      := AEstado;
  FTotal       := ATotal;
  FObservacion := AObservacion;
end;

end.
