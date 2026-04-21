unit frmPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.ExtCtrls, frmGestionarCliente,frmMostrarCliente,frmGestionarProductos,frmMostrarProductos,frmGestionarPedidos,frmMostrarPedidos,
  Vcl.StdCtrls;

type
  TForm3 = class(TForm)
  panelTop: TPanel;
  panelPrincipal: TPanel;
  lBienvenida: TLabel;

  MainMenu1: TMainMenu;

  ClientesMenu: TMenuItem;
  PedidosMenu: TMenuItem;
  ProductosMenu: TMenuItem;

  GestionarCliente: TMenuItem;
  Consultardatos: TMenuItem;
  GestionarPedidos: TMenuItem;
  Mostrarpedidos1: TMenuItem;
  GestionarProductos: TMenuItem;
  MostrarProducto: TMenuItem;

  procedure GestionarClienteClick(Sender: TObject);
  procedure ConsultardatosClick(Sender: TObject);
  procedure GestionarPedidosClick(Sender: TObject);
  procedure Mostrarpedidos1Click(Sender: TObject);
  procedure GestionarProductosClick(Sender: TObject);
  procedure MostrarProductoClick(Sender: TObject);
private
  procedure MostrarFormularioEnPanel(AForm: TForm);
  public
    { Public declarations }
  end;

var
  Form3: TForm3;

implementation

{$R *.dfm}


//Procedimiento para mostrar el formulario en el panel
procedure TForm3.MostrarFormularioEnPanel(AForm: TForm);
begin
  // Limpiar cualquier formulario anterior
  while panelPrincipal.ControlCount > 0 do
    panelPrincipal.Controls[0].Free;

  // Configurar formulario
  AForm.BorderStyle := bsNone;
  AForm.Align := alClient;
  AForm.Parent := panelPrincipal;
  AForm.Show;
end;

//Agrega a un nuevo cliente
procedure TForm3.GestionarClienteClick(Sender: TObject);
var
F: TFormGestionarCliente;
begin
  F := TFormGestionarCliente.Create(Self);
  MostrarFormularioEnPanel(F);
end;


//Mostrar los datos de los clientes en una tabla.
procedure TForm3.ConsultardatosClick(Sender: TObject);
var
F:TFormMostrarClientes;
begin
  F := TFormMostrarClientes.Create(Self);
  MostrarFormularioEnPanel(F);
end;

//Gestiona los pedidos, insertando un nuevo pedido, modificando un pedido o eliminando un pedido
procedure TForm3.GestionarPedidosClick(Sender: TObject);
var
F:TFormGestionarPedidos;
begin
 F:= TFormGestionarPedidos.Create(Self);
 MostrarFormularioEnPanel(F);

end;

//Gestiona los productos, insertando un nuevo producto, modificando un producto o eliminado un producto
procedure TForm3.GestionarProductosClick(Sender: TObject);
var
F:TFormGestionarProductos;
begin
  F := TFormGestionarProductos.Create(Self);
  MostrarFormularioEnPanel(F);
end;


//Muestra los datos de los pedidos
procedure TForm3.Mostrarpedidos1Click(Sender: TObject);
var
F:TFormMostrarPedidos;
begin
  F := TFormMostrarPedidos.Create(Self);
  MostrarFormularioEnPanel(F);

end;

//Muestra los datos de los productos
procedure TForm3.MostrarProductoClick(Sender: TObject);
var
F:TFormMostrarProductos;
begin
  F := TFormMostrarProductos.Create(Self);
  MostrarFormularioEnPanel(F);

end;

end.
