object FormMostrarPedidos: TFormMostrarPedidos
  Left = 0
  Top = 0
  Caption = 'Form6'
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
  object tablaPedidos: TStringGrid
    Left = 8
    Top = 88
    Width = 1097
    Height = 481
    TabOrder = 0
  end
  object txtBuscarPedido: TEdit
    Left = 8
    Top = 42
    Width = 809
    Height = 23
    TabOrder = 1
  end
  object bBuscarPedido: TButton
    Left = 887
    Top = 42
    Width = 75
    Height = 40
    Caption = 'Buscar'
    TabOrder = 2
    OnClick = bBuscarPedidoClick
  end
  object bMostrarTodosPedido: TButton
    Left = 968
    Top = 42
    Width = 113
    Height = 40
    Caption = 'Mostrar Todos'
    TabOrder = 3
    OnClick = bMostrarTodosPedidoClick
  end
  object cmbFiltrarPedido: TComboBox
    Left = 8
    Top = 13
    Width = 321
    Height = 23
    TabOrder = 4
  end
end
