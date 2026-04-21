unit frmRegistro;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Dialogs,
  uUsuario, gUsuario, uDB,uValidacion;

type
  TForm2 = class(TForm)
  pTituloRegistro   : TPanel;
  pRegistro         : TPanel;

  lTituloRegistro   : TLabel;
  lSubRegistro      : TLabel;

  lNombre           : TLabel;
  lUsuario          : TLabel;
  lContrasena       : TLabel;
  lRepetirContrasena: TLabel;

  lblError          : TLabel;

  txtNombre         : TEdit;
  txtUsuario        : TEdit;
  txtContrasena     : TEdit;
  txtContrasenaDos  : TEdit;

  Bevel1            : TBevel;

  bEnviarRegistro   : TButton;
  bCancelar         : TButton;

  procedure FormCreate(Sender: TObject);
  procedure bEnviarRegistroClick(Sender: TObject);
  procedure bVolverInicioClick(Sender: TObject);
private
  FDB             : TDB;
  FUsuarioService : TUsuarioService;
  function ValidarCampos: Boolean;
  procedure LimpiarCampos;
  public
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

uses
  frmLogin;

// Procedimiento para manejar el formulario de registro
procedure TForm2.FormCreate(Sender: TObject);
begin
  FDB             := TDB.Create;
  FUsuarioService := TUsuarioService.Create(FDB);

  txtNombre.TextHint  := 'Introduce tu nombre completo...';
  txtUsuario.TextHint := 'Introduce tu nombre de usuario ...';
  txtContrasena.PasswordChar    := '*';
  txtContrasenaDos.PasswordChar := '*';
  lblError.Caption              := '';
  lblError.Font.Color           := clRed;
end;

//Funcion para validar los campos de registro
function TForm2.ValidarCampos: Boolean;
var
  ErrorNombre, ErrorUsuario, ErrorContrasena, Resumen: string;
begin
  Result           := False;
  lblError.Caption := '';

  // Validaciones con la clase uValidacion
  ErrorNombre    := TValidacion.Nombre(txtNombre.Text);
  ErrorContrasena := TValidacion.Contrasenna(txtContrasena.Text);

  // Validación manual del usuario (no está en uValidacion)
  ErrorUsuario := '';
  if Trim(txtUsuario.Text) = '' then
    ErrorUsuario := 'El usuario es obligatorio.'
  else if Length(Trim(txtUsuario.Text)) < 4 then
    ErrorUsuario := 'El usuario debe tener al menos 4 caracteres.';

  // Acumula todos los errores
  Resumen := TValidacion.ValidarTodo([ErrorNombre, ErrorUsuario, ErrorContrasena]);

  if Resumen <> '' then
  begin
    lblError.Caption := Resumen;
    Exit;
  end;

  // Comprobación de contraseñas coincidentes (siempre al final)
  if txtContrasena.Text <> txtContrasenaDos.Text then
  begin
    lblError.Caption := 'Las contraseñas no coinciden.';
    txtContrasenaDos.Clear;
    txtContrasenaDos.SetFocus;
    Exit;
  end;

  Result := True;
end;

//Procedimiento para enviar el registro
procedure TForm2.bEnviarRegistroClick(Sender: TObject);
var
  NuevoUsuario: TUsuario;
begin
  if not ValidarCampos then Exit;

  //Crear un nuevo usuario
  NuevoUsuario          := TUsuario.Create;
  try
    NuevoUsuario.Nombre   := Trim(txtNombre.Text);
    NuevoUsuario.Username := Trim(txtUsuario.Text);
    NuevoUsuario.Password := Trim(txtContrasena.Text);
    NuevoUsuario.Rol      := ruCajero; // rol por defecto
    NuevoUsuario.Activo   := True;

    try
      if FUsuarioService.Registrar(NuevoUsuario) then
      begin
        ShowMessage('Usuario registrado correctamente.');
        LimpiarCampos;
        Form1.Show;   // volver al login
        Close;
      end
      else
        lblError.Caption := 'No se pudo registrar el usuario.';
    except
      on E: Exception do
        lblError.Caption := 'Error: ' + E.Message;
    end;
  finally
    NuevoUsuario.Free;
  end;
end;

//Procedimiento para volver a la página de login
procedure TForm2.bVolverInicioClick(Sender: TObject);
begin
  Form1.Show;
  Self.Hide;
end;

//Procedimiento para limpiar los campos
procedure TForm2.LimpiarCampos;
begin
  txtNombre.Clear;
  txtUsuario.Clear;
  txtContrasena.Clear;
  txtContrasenaDos.Clear;
  lblError.Caption := '';
  txtNombre.SetFocus;
end;

end.
