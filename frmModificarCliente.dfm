object FormModificarCliente: TFormModificarCliente
  Left = 0
  Top = 0
  Caption = 'Form4'
  ClientHeight = 441
  ClientWidth = 624
  Color = clYellowgreen
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object lIdCliente: TLabel
    Left = 0
    Top = 24
    Width = 136
    Height = 15
    Caption = 'Introduce el id del cliente:'
  end
  object lNombreCliente: TLabel
    Left = 0
    Top = 88
    Width = 165
    Height = 15
    Caption = 'Introduce el nombre del cliente'
  end
  object lTelefonoCliente: TLabel
    Left = 0
    Top = 160
    Width = 170
    Height = 15
    Caption = 'Introduce el tel'#233'fono del cliente:'
  end
  object lEmail: TLabel
    Left = 0
    Top = 232
    Width = 155
    Height = 15
    Caption = 'Introduce el email del cliente:'
  end
  object lEspecieId: TLabel
    Left = 0
    Top = 312
    Width = 149
    Height = 15
    Caption = 'Introduce el id de la especie:'
  end
  object txtIdCliente: TEdit
    Left = 0
    Top = 45
    Width = 593
    Height = 23
    TabOrder = 0
  end
  object txtNombreCliente: TEdit
    Left = 0
    Top = 117
    Width = 593
    Height = 23
    TabOrder = 1
  end
  object txtTelefonoCliente: TEdit
    Left = 0
    Top = 189
    Width = 593
    Height = 23
    TabOrder = 2
  end
  object txtEmailCliente: TEdit
    Left = 0
    Top = 269
    Width = 593
    Height = 23
    TabOrder = 3
  end
  object bModificarCliente: TButton
    Left = 541
    Top = 408
    Width = 75
    Height = 25
    Caption = 'Modifcar'
    TabOrder = 4
    OnClick = bModificarClienteClick
  end
  object txtEspecieId: TEdit
    Left = 0
    Top = 333
    Width = 593
    Height = 23
    TabOrder = 5
  end
  object cbActivo: TCheckBox
    Left = 0
    Top = 376
    Width = 497
    Height = 17
    Caption = 'Activo'
    TabOrder = 6
  end
end
