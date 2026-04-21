object FormBorrarCliente: TFormBorrarCliente
  Left = 0
  Top = 0
  Caption = 'Form4'
  ClientHeight = 169
  ClientWidth = 624
  Color = clYellowgreen
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object lIdClienteBorrar: TLabel
    Left = 0
    Top = 16
    Width = 235
    Height = 15
    Caption = 'Introduce el id del cliente que quieres borrar:'
  end
  object txtIdClienteBorrar: TEdit
    Left = 0
    Top = 40
    Width = 521
    Height = 23
    TabOrder = 0
  end
  object cbSeguro: TCheckBox
    Left = 0
    Top = 88
    Width = 521
    Height = 17
    Caption = #191'Seguro que quieres borrarlo?'
    TabOrder = 1
  end
  object bBorrarCliente: TButton
    Left = 528
    Top = 136
    Width = 75
    Height = 25
    Caption = 'Borrar'
    TabOrder = 2
    OnClick = bBorrarClienteClick
  end
end
