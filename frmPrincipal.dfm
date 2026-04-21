object Form3: TForm3
  Left = 0
  Top = 0
  Caption = 'Tienda Mascotas'
  ClientHeight = 633
  ClientWidth = 1120
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  TextHeight = 15
  object panelTop: TPanel
    Left = 0
    Top = 0
    Width = 1120
    Height = 60
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 0
    ExplicitWidth = 1118
    object lBienvenida: TLabel
      Left = 20
      Top = 17
      Width = 305
      Height = 21
      Caption = 'Panel de Gestion de Tienda de Mascotas'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 1193242
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object panelPrincipal: TPanel
    Left = 0
    Top = 60
    Width = 1120
    Height = 573
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    ExplicitWidth = 1118
    ExplicitHeight = 565
  end
  object MainMenu1: TMainMenu
    object ClientesMenu: TMenuItem
      Caption = 'Clientes'
      object GestionarCliente: TMenuItem
        Caption = 'Gestionar clientes'
        OnClick = GestionarClienteClick
      end
      object Consultardatos: TMenuItem
        Caption = 'Consultar datos'
        OnClick = ConsultardatosClick
      end
    end
    object PedidosMenu: TMenuItem
      Caption = 'Pedidos'
      object GestionarPedidos: TMenuItem
        Caption = 'Gestionar pedidos'
        OnClick = GestionarPedidosClick
      end
      object Mostrarpedidos1: TMenuItem
        Caption = 'Mostrar pedidos'
        OnClick = Mostrarpedidos1Click
      end
    end
    object ProductosMenu: TMenuItem
      Caption = 'Productos'
      object GestionarProductos: TMenuItem
        Caption = 'Gestionar productos'
        OnClick = GestionarProductosClick
      end
      object MostrarProducto: TMenuItem
        Caption = 'Mostrar productos'
        OnClick = MostrarProductoClick
      end
    end
  end
end
