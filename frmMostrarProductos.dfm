object FormMostrarProductos: TFormMostrarProductos
  Left = 0
  Top = 0
  Caption = 'Form4'
  ClientHeight = 577
  ClientWidth = 1112
  Color = clDarkolivegreen
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object gridProductos: TStringGrid
    Left = 8
    Top = 104
    Width = 1096
    Height = 465
    TabOrder = 0
    ColWidths = (
      64
      161
      236
      355
      849)
  end
  object txtBuscarProducto: TEdit
    Left = 8
    Top = 58
    Width = 873
    Height = 23
    TabOrder = 1
  end
  object bBuscarProducto: TButton
    Left = 911
    Top = 58
    Width = 75
    Height = 40
    Caption = 'Buscar'
    TabOrder = 2
    OnClick = bBuscarProductoClick
  end
  object bMostrarTodosProductos: TButton
    Left = 992
    Top = 58
    Width = 97
    Height = 40
    Caption = 'Mostrar Todos'
    TabOrder = 3
    OnClick = bMostrarTodosProductosClick
  end
  object cmbFiltroProductos: TComboBox
    Left = 8
    Top = 29
    Width = 385
    Height = 23
    TabOrder = 4
  end
end
