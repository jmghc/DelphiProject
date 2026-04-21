object FormGestionarProductos: TFormGestionarProductos
  Left = 0
  Top = 0
  Caption = 'Form5'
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
  object lNombreProducto: TLabel
    Left = 40
    Top = 53
    Width = 182
    Height = 15
    Caption = 'Introduce el nombre del producto:'
  end
  object lDescripcionProducto: TLabel
    Left = 40
    Top = 119
    Width = 244
    Height = 15
    Caption = 'Introduce una breve descripci'#243'n del producto:'
  end
  object lPrecio: TLabel
    Left = 40
    Top = 188
    Width = 170
    Height = 15
    Caption = 'Introduce el precio del producto'
  end
  object lStock: TLabel
    Left = 40
    Top = 259
    Width = 168
    Height = 15
    Caption = 'Introduce el stock del producto:'
  end
  object lTituloGestionarProductos: TLabel
    Left = 40
    Top = 2
    Width = 290
    Height = 45
    Caption = 'Gestionar productos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -32
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lStockMinimo: TLabel
    Left = 40
    Top = 328
    Width = 213
    Height = 15
    Caption = 'Introduce el stock m'#237'nimo del producto:'
  end
  object lCategoriaProducto: TLabel
    Left = 40
    Top = 397
    Width = 131
    Height = 15
    Caption = 'Selecciona una categoria'
  end
  object lEspecie: TLabel
    Left = 40
    Top = 447
    Width = 215
    Height = 15
    Caption = 'Selecciona la especie a la que va dirigida:'
  end
  object txtNombreProducto: TEdit
    Left = 40
    Top = 73
    Width = 947
    Height = 23
    TabOrder = 0
  end
  object txtDescripcionProducto: TEdit
    Left = 40
    Top = 142
    Width = 947
    Height = 23
    TabOrder = 1
  end
  object txtPrecioProducto: TEdit
    Left = 40
    Top = 213
    Width = 947
    Height = 23
    TabOrder = 2
  end
  object txtStockProducto: TEdit
    Left = 40
    Top = 282
    Width = 947
    Height = 23
    TabOrder = 3
  end
  object bInsertarProducto: TButton
    Left = 846
    Top = 521
    Width = 75
    Height = 40
    Caption = 'Insertar'
    TabOrder = 4
    OnClick = bInsertarProductoClick
  end
  object bModificarProducto: TButton
    Left = 927
    Top = 521
    Width = 75
    Height = 40
    Caption = 'Modificar'
    TabOrder = 5
    OnClick = bModificarProductoClick
  end
  object bEliminar: TButton
    Left = 1008
    Top = 521
    Width = 75
    Height = 40
    Caption = 'Eliminar'
    TabOrder = 6
    OnClick = bEliminarClick
  end
  object txtStockMinimo: TEdit
    Left = 40
    Top = 351
    Width = 947
    Height = 23
    TabOrder = 7
  end
  object cmbCategoriaProducto: TComboBox
    Left = 40
    Top = 418
    Width = 947
    Height = 23
    TabOrder = 8
  end
  object cmbEspecie: TComboBox
    Left = 40
    Top = 468
    Width = 947
    Height = 23
    TabOrder = 9
  end
end
