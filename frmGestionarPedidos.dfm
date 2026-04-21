object FormGestionarPedidos: TFormGestionarPedidos
  Left = 0
  Top = 0
  Caption = 'Form7'
  ClientHeight = 577
  ClientWidth = 1113
  Color = clDarkolivegreen
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object lFechaPedido: TLabel
    Left = 40
    Top = 144
    Width = 232
    Height = 15
    Caption = 'Introduce la fecha de realizaci'#243'n del pedido:'
  end
  object lEstadoPedido: TLabel
    Left = 40
    Top = 211
    Width = 163
    Height = 15
    Caption = 'Introduce el estado del pedido:'
  end
  object lObservacionPedido: TLabel
    Left = 39
    Top = 291
    Width = 203
    Height = 15
    Caption = 'Introduce una observaci'#243'n del pedido:'
  end
  object lClientePedido: TLabel
    Left = 40
    Top = 81
    Width = 133
    Height = 15
    Caption = 'Asignar pedido al cliente:'
  end
  object lCantidadProducto: TLabel
    Left = 779
    Top = 131
    Width = 203
    Height = 15
    Caption = 'Introduce la cantidad de ese producto:'
  end
  object lTituloGestionPedidos: TLabel
    Left = 39
    Top = 8
    Width = 310
    Height = 45
    Caption = 'Gestionar los pedidos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -32
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lSeleccionProducto: TLabel
    Left = 779
    Top = 81
    Width = 128
    Height = 15
    Caption = 'Selecciona un producto:'
  end
  object cmbClientePedido: TComboBox
    Left = 39
    Top = 102
    Width = 690
    Height = 23
    TabOrder = 0
  end
  object txtFechaPedido: TEdit
    Left = 39
    Top = 165
    Width = 690
    Height = 23
    TabOrder = 1
  end
  object txtEstadoPedio: TEdit
    Left = 39
    Top = 245
    Width = 690
    Height = 23
    TabOrder = 2
  end
  object txtObservacionPedido: TEdit
    Left = 40
    Top = 312
    Width = 689
    Height = 23
    TabOrder = 3
  end
  object txtCantidadProducto: TEdit
    Left = 782
    Top = 152
    Width = 307
    Height = 23
    TabOrder = 4
  end
  object bInsertarPedido: TButton
    Left = 868
    Top = 529
    Width = 75
    Height = 40
    Caption = 'Insertar'
    TabOrder = 5
    OnClick = bInsertarPedidoClick
  end
  object bModificarPedido: TButton
    Left = 949
    Top = 529
    Width = 75
    Height = 40
    Caption = 'Modificar'
    TabOrder = 6
    OnClick = bModificarPedidoClick
  end
  object bEliminarPedido: TButton
    Left = 1030
    Top = 529
    Width = 75
    Height = 40
    Caption = 'Eliminar'
    TabOrder = 7
    OnClick = bEliminarPedidoClick
  end
  object cmbSeleccionarProducto: TComboBox
    Left = 782
    Top = 102
    Width = 307
    Height = 23
    TabOrder = 8
  end
  object bInsertarProducto: TButton
    Left = 933
    Top = 211
    Width = 75
    Height = 40
    Caption = 'Insertar'
    TabOrder = 9
    OnClick = bInsertarProductoClick
  end
  object bBorrarProducto: TButton
    Left = 1014
    Top = 211
    Width = 75
    Height = 40
    Caption = 'Borrar'
    TabOrder = 10
  end
end
