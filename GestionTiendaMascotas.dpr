program GestionTiendaMascotas;

uses
  Vcl.Forms,
  frmLogin in 'frmLogin.pas' {Form1},
  uUsuario in 'uUsuario.pas',
  uProducto in 'uProducto.pas',
  uPedido in 'uPedido.pas',
  uDB in 'uDB.pas',
  uCliente in 'uCliente.pas',
  gUsuario in 'gUsuario.pas',
  frmRegistro in 'frmRegistro.pas' {Form2},
  frmPrincipal in 'frmPrincipal.pas' {Form3},
  gClientes in 'gClientes.pas',
  frmGestionarCliente in 'frmGestionarCliente.pas' {FormGestionarCliente},
  frmMostrarCliente in 'frmMostrarCliente.pas' {FormMostrarClientes},
  frmMostrarProductos in 'frmMostrarProductos.pas' {FormMostrarProductos},
  frmGestionarProductos in 'frmGestionarProductos.pas' {FormGestionarProductos},
  frmMostrarPedidos in 'frmMostrarPedidos.pas' {FormMostrarPedidos},
  frmGestionarPedidos in 'frmGestionarPedidos.pas' {FormGestionarPedidos},
  gProductos in 'gProductos.pas',
  gPedidos in 'gPedidos.pas',
  uValidacion in 'uValidacion.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(TForm3, Form3);
  Application.CreateForm(TFormGestionarCliente, FormGestionarCliente);
  Application.CreateForm(TFormMostrarClientes, FormMostrarClientes);
  Application.CreateForm(TFormMostrarProductos, FormMostrarProductos);
  Application.CreateForm(TFormGestionarProductos, FormGestionarProductos);
  Application.CreateForm(TFormMostrarPedidos, FormMostrarPedidos);
  Application.CreateForm(TFormGestionarPedidos, FormGestionarPedidos);
  Application.Run;
end.
