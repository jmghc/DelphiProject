unit frmModificarCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,uCliente,gClientes,uDB;

type
  TFormModificarCliente = class(TForm)
    lIdCliente: TLabel;
    lNombreCliente: TLabel;
    txtIdCliente: TEdit;
    txtNombreCliente: TEdit;
    lTelefonoCliente: TLabel;
    txtTelefonoCliente: TEdit;
    lEmail: TLabel;
    txtEmailCliente: TEdit;
    bModificarCliente: TButton;
    lEspecieId: TLabel;
    txtEspecieId: TEdit;
    cbActivo: TCheckBox;
    procedure bModificarClienteClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormModificarCliente: TFormModificarCliente;

implementation

{$R *.dfm}

procedure TFormModificarCliente.bModificarClienteClick(Sender: TObject);
var
  NuevoCliente: TCliente;
  ClienteService: TClienteService;
  DB: TDB;
begin
  // Validación de campos obligatorios
  if Trim(txtIdCliente.Text) = '' then
  begin
    ShowMessage('El ID del cliente es obligatorio.');
    txtIdCliente.SetFocus;
    Exit;
  end;

  NuevoCliente   := TCliente.Create;
  DB             := TDB.Create;
  ClienteService := TClienteService.Create(DB);
  try
    try
      // Cargar datos del formulario en el objeto cliente
      NuevoCliente.Id        := StrToInt(txtIdCliente.Text);
      NuevoCliente.Nombre    := Trim(txtNombreCliente.Text);
      NuevoCliente.Telefono  := Trim(txtTelefonoCliente.Text);
      NuevoCliente.Email     := Trim(txtEmailCliente.Text);
      NuevoCliente.EspecieId := StrToInt(txtEspecieId.Text);
      NuevoCliente.Activo    := Integer(cbActivo.Checked);

      if ClienteService.ModificarCliente(NuevoCliente) then
        ShowMessage('Cliente modificado correctamente.')
      else
        ShowMessage('No se encontró el cliente con el ID indicado.');

    except
      on E: EConvertError do
        ShowMessage('Error de formato: verifique que el ID y la especie sean números válidos.');
      on E: Exception do
        ShowMessage('Error: ' + E.Message);
    end;
  finally
    NuevoCliente.Free;
    ClienteService.Free;
    DB.Free;
  end;
end;
end.
