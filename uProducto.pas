unit uProducto;

interface

uses
  System.Generics.Collections,
  System.SysUtils;

type

//Clase de Producto
  TProducto = class
  private
    FId           : Integer;
    FNombre       : string;
    FDescripcion  : string;
    FCategoriaID  : Integer;
    FEspecieId    : Integer;
    FPrecio       : Double;
    FStock        : Integer;
    FStockMinimo  : Integer;
    FActivo       : Integer;
    FFechaRegistro: TDateTime;
  public
    constructor Create(AId: Integer; ANombre, ADescripcion: string;
                       ACategoriaId, AEspecieId: Integer;
                       APrecio: Double;
                       AStock, AStockMinimo, AActivo: Integer;
                       AFechaRegistro: TDateTime);

    //Propiedades de un producto
    property Id            : Integer   read FId            write FId;
    property Nombre        : string    read FNombre        write FNombre;
    property Descripcion   : string    read FDescripcion   write FDescripcion;
    property CategoriaId   : Integer   read FCategoriaID   write FCategoriaID;
    property EspecieId     : Integer   read FEspecieId     write FEspecieId;
    property Precio        : Double    read FPrecio        write FPrecio;
    property Stock         : Integer   read FStock         write FStock;
    property StockMinimo   : Integer   read FStockMinimo   write FStockMinimo;
    property Activo        : Integer   read FActivo        write FActivo;
    property FechaRegistro : TDateTime read FFechaRegistro write FFechaRegistro;
  end;

implementation

constructor TProducto.Create(AId: Integer; ANombre, ADescripcion: string;
                              ACategoriaId, AEspecieId: Integer;
                              APrecio: Double;
                              AStock, AStockMinimo, AActivo: Integer;
                              AFechaRegistro: TDateTime);
begin
  FId            := AId;
  FNombre        := ANombre;
  FDescripcion   := ADescripcion;
  FCategoriaID   := ACategoriaId;
  FEspecieId     := AEspecieId;
  FPrecio        := APrecio;
  FStock         := AStock;
  FStockMinimo   := AStockMinimo;
  FActivo        := AActivo;
  FFechaRegistro := AFechaRegistro;
end;

end.
