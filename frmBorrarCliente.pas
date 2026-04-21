unit frmBorrarCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,uCliente,gClientes,uDB;

type
  TFormBorrarCliente = class(TForm)
    lIdClienteBorrar: TLabel;
    txtIdClienteBorrar: TEdit;
    cbSeguro: TCheckBox;
    bBorrarCliente: TButton;
    procedure bBorrarClienteClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormBorrarCliente: TFormBorrarCliente;

implementation

{$R *.dfm}



procedure TFormBorrarCliente.bBorrarClienteClick(Sender: TObject);
var
  ClienteService: TClienteService;
  DB: TDB;
  IdCliente:Integer;
begin
  // Validación de campos obligatorios
  if Trim(txtIdClienteBorrar.Text) = '' then
  begin
    ShowMessage('El ID del cliente es obligatorio.');
    txtIdClienteBorrar.SetFocus;
    Exit;
  end;

  if NOT cbSeguro.checked then
  begin
    ShowMessage('Marca la casilla si estás seguro de que quieres borrar al cliente');
    cbSeguro.SetFocus;
    Exit;
  end;
  IdCliente      := StrToInt(txtIDClienteBorrar.Text);
  DB             := TDB.Create;
  ClienteService := TClienteService.Create(DB);
  try
    try
      if ClienteService.EliminarCliente(IdCliente) then
        ShowMessage('Cliente borrado correctamente.')
      else
        ShowMessage('No se encontró el cliente con el ID indicado.');

    except
      on E: EConvertError do
        ShowMessage('Error de formato: verifique que el ID sea un número válido.');
      on E: Exception do
        ShowMessage('Error: ' + E.Message);
    end;
  finally
    ClienteService.Free;
    DB.Free;
  end;
end;
end.
