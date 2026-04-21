object FormMostrarClientes: TFormMostrarClientes
  Left = 0
  Top = 0
  Caption = 'Form4'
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
  object gridClientes: TStringGrid
    Left = 8
    Top = 96
    Width = 1097
    Height = 473
    TabOrder = 0
    ColWidths = (
      64
      222
      309
      373
      851)
  end
  object cmbFiltro: TComboBox
    Left = 8
    Top = 21
    Width = 507
    Height = 23
    TabOrder = 1
  end
  object bBuscar: TButton
    Left = 897
    Top = 42
    Width = 89
    Height = 40
    Caption = 'Buscar'
    TabOrder = 2
    OnClick = bBuscarClick
  end
  object bMostrarTodos: TButton
    Left = 992
    Top = 42
    Width = 89
    Height = 40
    Caption = 'Mostrar Todos'
    TabOrder = 3
    OnClick = bMostrarTodosClick
  end
  object txtBuscar: TEdit
    Left = 8
    Top = 50
    Width = 833
    Height = 23
    TabOrder = 4
  end
end
