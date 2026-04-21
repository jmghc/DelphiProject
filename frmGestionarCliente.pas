unit frmGestionarCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, gClientes, uCliente, uDB,uValidacion;

type
  TFormGestionarCliente = class(TForm)
    lNombreCliente: TLabel;
    lTelefono: TLabel;
    lEmail: TLabel;
    txtEmailCliente: TEdit;
    txtTelefonoCliente: TEdit;
    txtNombreCliente: TEdit;
    bEnviarCliente: TButton;
    bModificar: TButton;
    bEliminar: TButton;
    cbActivo: TCheckBox;
    lTituloClientes: TLabel;

    procedure bEnviarClienteClick(Sender: TObject);
    procedure bModificarClick(Sender: TObject);
    procedure bEliminarClick(Sender: TObject);
  private

  function ValidarCampos: Boolean;
  public
  end;

var
  FormGestionarCliente: TFormGestionarCliente;

implementation

{$R *.dfm}



// Funicion para validar algunos campos del cliente
function TFormGestionarCliente.ValidarCampos: Boolean;
var
  Resumen: string;
begin
  Resumen := TValidacion.ValidarTodo([
    TValidacion.Nombre  (txtNombreCliente.Text),
    TValidacion.Telefono(txtTelefonoCliente.Text),
    TValidacion.Correo  (txtEmailCliente.Text)
  ]);

  if Resumen <> '' then
  begin
    ShowMessage(Resumen);
    Result := False;
  end
  else
    Result := True;
end;


//Procedimiento para enviar los datos de un cliente
procedure TFormGestionarCliente.bEnviarClienteClick(Sender: TObject);
var
  NuevoCliente  : TCliente;
  ClienteService: TClienteService;
  DB            : TDB;
begin
  // Validación antes de tocar nada
  if not ValidarCampos then Exit;

  NuevoCliente   := TCliente.Create;
  DB             := TDB.Create;
  ClienteService := TClienteService.Create(DB);
  try
    NuevoCliente.Nombre   := Trim(txtNombreCliente.Text);
    NuevoCliente.Telefono := Trim(txtTelefonoCliente.Text);
    NuevoCliente.Email    := Trim(txtEmailCliente.Text);
    NuevoCliente.Activo   := Integer(cbActivo.Checked);

    try
      if ClienteService.InsertarCliente(NuevoCliente) then
      begin
        ShowMessage('Cliente agregado correctamente.');
        Close;
      end
      else
        ShowMessage('No se pudo agregar el cliente.');
    except
      on E: Exception do
        ShowMessage('Error: ' + E.Message);
    end;

  finally
    NuevoCliente.Free;
    ClienteService.Free;
    DB.Free;
  end;
end;

//Procedimiento para modificar los datos de un cliente
procedure TFormGestionarCliente.bModificarClick(Sender: TObject);
var
  NuevoCliente: TCliente;
  ClienteService: TClienteService;
  DB: TDB;
  sId: string;
  nId: Integer;
  nEspecie: Integer;
begin
  // Pedir ID
  sId := '';
  if not InputQuery('Modificar Cliente', 'Introduce el ID del cliente:', sId) then
    Exit;

  if not TryStrToInt(Trim(sId), nId) then
  begin
    ShowMessage('El ID debe ser un número válido.');
    Exit;
  end;
  if not ValidarCampos then  Exit;
  DB             := TDB.Create;
  ClienteService := TClienteService.Create(DB);
  NuevoCliente   := TCliente.Create;
  try
    try


      NuevoCliente.Id       := nId;
      NuevoCliente.Nombre   := Trim(txtNombreCliente.Text);
      NuevoCliente.Telefono := Trim(txtTelefonoCliente.Text);
      NuevoCliente.Email    := Trim(txtEmailCliente.Text);
      NuevoCliente.Activo   := Integer(cbActivo.Checked);

      if ClienteService.ModificarCliente(NuevoCliente) then
        ShowMessage('Cliente modificado correctamente.')
      else
        ShowMessage('No se encontró el cliente con ese ID.');

    except
      on E: Exception do
        ShowMessage('Error: ' + E.Message);
    end;

  finally
    NuevoCliente.Free;
    ClienteService.Free;
    DB.Free;
  end;
end;

//Procedeminto para eliminar los datos de un cliente
procedure TFormGestionarCliente.bEliminarClick(Sender: TObject);
var
  ClienteService: TClienteService;
  DB: TDB;
  sId: string;
  nId: Integer;
begin
  // Pedir ID
  sId := '';
  if not InputQuery('Eliminar Cliente', 'Introduce el ID del cliente:', sId) then
    Exit;

  if not TryStrToInt(Trim(sId), nId) then
  begin
    ShowMessage('El ID debe ser un número válido.');
    Exit;
  end;

  // Confirmación
  if MessageDlg('¿Seguro que deseas eliminar este cliente?',
                mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  DB             := TDB.Create;
  ClienteService := TClienteService.Create(DB);
  try
    try
      if ClienteService.EliminarCliente(nId) then
        ShowMessage('Cliente eliminado correctamente.')
      else
        ShowMessage('No se encontró el cliente con ese ID.');

    except
      on E: Exception do
        ShowMessage('Error: ' + E.Message);
    end;

  finally
    ClienteService.Free;
    DB.Free;
  end;
end;

end.
