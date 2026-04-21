unit frmLogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,gUsuario,uUsuario,uDB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.VCLUI.Wait, FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.Phys.SQLiteDef, FireDAC.Phys.SQLite,
  FireDAC.Comp.Client, frmRegistro,frmPrincipal,uValidacion,Vcl.Imaging.Jpeg;

type
  TForm1 = class(TForm)
  panelIzquierdo: TPanel;
  panelDerecho: TPanel;

  lMarca: TLabel;
  lDescripcion: TLabel;

  lLogin: TLabel;
  lSubLogin: TLabel;
  lUsuario: TLabel;
  lContrasena: TLabel;
  lSeparador: TLabel;

  txtNombreUsuario: TEdit;
  eContrasena: TEdit;

  bEntrar: TButton;
  bRegistro: TButton;
    Image1: TImage;

  procedure bEntrarClick(Sender: TObject);
  procedure bRegistroClick(Sender: TObject);
  procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}


//Procedimiento para logearse en la aplicación
procedure TForm1.bEntrarClick(Sender: TObject);
var
  DB             : TDB;
  UsuarioService : TUsuarioService;
  Usuario        : TUsuario;
  F              : TForm3;
  ErrorUsuario,
  ErrorContrasena,
  Resumen        : string;
begin
  // Validación previa con uValidacion
  ErrorUsuario    := '';
  ErrorContrasena := '';

  if Trim(txtNombreUsuario.Text) = '' then
    ErrorUsuario := 'El usuario es obligatorio.';

  if Trim(eContrasena.Text) = '' then
    ErrorContrasena := 'La contraseña es obligatoria.';

  Resumen := TValidacion.ValidarTodo([ErrorUsuario, ErrorContrasena]);
  if Resumen <> '' then
  begin
    ShowMessage(Resumen);
    Exit;
  end;

  // A partir de aquí, todo igual que antes
  DB             := TDB.Create;
  UsuarioService := TUsuarioService.Create(DB);
  try
    Usuario := UsuarioService.Login(txtNombreUsuario.Text, eContrasena.Text);
    if Assigned(Usuario) then
    begin
      ShowMessage('Bienvenido ' + Usuario.Nombre);
      F := TForm3.Create(nil);
      try
        Self.Hide;
        F.ShowModal;
      finally
        F.Free;
      end;
      Self.Close;
    end
    else
      ShowMessage('Usuario o contraseña incorrectos.');
  finally
    UsuarioService.Free;
    DB.Free;
  end;
end;


//Procedimiento para registrar nuevo usuario en la aplicación
procedure TForm1.bRegistroClick(Sender: TObject);
begin
  Form2 := TForm2.Create(Application);
  try
    Form2.ShowModal; // bloquea hasta que Form2 se cierre
  finally
    Form2.Free;
  end;
end;


//Procedimiento para crear y modificar el formulario
procedure TForm1.FormCreate(Sender: TObject);
var
  imgFondo: TImage;
begin
  // 1. Imagen de fondo
  imgFondo := TImage.Create(Self);
  imgFondo.Parent       := panelIzquierdo;
  imgFondo.Align        := alClient;
  imgFondo.Stretch      := True;
  imgFondo.Proportional := False;
  imgFondo.SendToBack;  // la manda detrás de los labels
  imgFondo.Picture.LoadFromFile('imagentiendamascotas.jpg');

  // 2. Los labels se vuelven transparentes para ver la imagen
  lMarca.Transparent      := True;
  lDescripcion.Transparent := True;

  // 3. Opcional: color de letra blanco para que resalte
  lMarca.Font.Color      := clWhite;
  lDescripcion.Font.Color := clWhite;

  txtNombreUsuario.TextHint := 'Introduce tu nombre de usuario ...';
  eContrasena.PasswordChar  := '*';
end;

end.
