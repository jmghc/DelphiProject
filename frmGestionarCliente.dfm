object FormGestionarCliente: TFormGestionarCliente
  Left = 0
  Top = 0
  Caption = 'Gestionar clientes'
  ClientHeight = 538
  ClientWidth = 1113
  Color = clDarkolivegreen
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object lNombreCliente: TLabel
    Left = 38
    Top = 101
    Width = 168
    Height = 15
    Caption = 'Introduce el nombre del cliente:'
  end
  object lTelefono: TLabel
    Left = 38
    Top = 176
    Width = 170
    Height = 15
    Caption = 'Introduce el tel'#233'fono del cliente:'
  end
  object lEmail: TLabel
    Left = 36
    Top = 251
    Width = 155
    Height = 15
    Caption = 'Introduce el email del cliente:'
  end
  object lTituloClientes: TLabel
    Left = 36
    Top = 8
    Width = 258
    Height = 45
    Caption = 'Gestionar Clientes'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -32
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object txtEmailCliente: TEdit
    Left = 36
    Top = 272
    Width = 1029
    Height = 23
    TabOrder = 0
  end
  object txtTelefonoCliente: TEdit
    Left = 36
    Top = 205
    Width = 1029
    Height = 23
    TabOrder = 1
  end
  object txtNombreCliente: TEdit
    Left = 40
    Top = 122
    Width = 1025
    Height = 23
    TabOrder = 2
  end
  object bEnviarCliente: TButton
    Left = 824
    Top = 448
    Width = 75
    Height = 40
    Caption = 'Enviar'
    TabOrder = 3
    OnClick = bEnviarClienteClick
  end
  object bModificar: TButton
    Left = 919
    Top = 448
    Width = 75
    Height = 40
    Caption = 'Modificar'
    TabOrder = 4
    OnClick = bModificarClick
  end
  object bEliminar: TButton
    Left = 1016
    Top = 448
    Width = 75
    Height = 40
    Caption = 'Eliminar'
    TabOrder = 5
    OnClick = bEliminarClick
  end
  object cbActivo: TCheckBox
    Left = 36
    Top = 312
    Width = 1029
    Height = 17
    Caption = 'Activo'
    TabOrder = 6
  end
end
