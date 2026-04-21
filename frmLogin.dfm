object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Tienda Mascotas Login'
  ClientHeight = 480
  ClientWidth = 780
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 17
  object panelIzquierdo: TPanel
    Left = 0
    Top = 0
    Width = 340
    Height = 480
    Align = alLeft
    BevelOuter = bvNone
    Color = clDarkolivegreen
    ParentBackground = False
    TabOrder = 0
    ExplicitHeight = 472
    object lMarca: TLabel
      Left = 32
      Top = 120
      Width = 159
      Height = 28
      Caption = 'Tienda Mascotas'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -20
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lDescripcion: TLabel
      Left = 32
      Top = 158
      Width = 144
      Height = 45
      Caption = 'Gestiona clientes, pedidos'#13#10'y productos desde'#13#10'un solo lugar.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7056044
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Image1: TImage
      Left = 0
      Top = -8
      Width = 340
      Height = 488
    end
  end
  object panelDerecho: TPanel
    Left = 340
    Top = 0
    Width = 440
    Height = 480
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    ExplicitWidth = 438
    ExplicitHeight = 472
    object lLogin: TLabel
      Left = 40
      Top = 80
      Width = 111
      Height = 25
      Caption = 'Iniciar sesi'#243'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 1193242
      Font.Height = -18
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lSubLogin: TLabel
      Left = 40
      Top = 110
      Width = 135
      Height = 13
      Caption = 'Introduce tus credenciales'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGrayText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lUsuario: TLabel
      Left = 40
      Top = 152
      Width = 101
      Height = 13
      Caption = 'Nombre de usuario'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3881787
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lContrasena: TLabel
      Left = 40
      Top = 218
      Width = 59
      Height = 13
      Caption = 'Contrase'#241'a'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3881787
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lSeparador: TLabel
      Left = 40
      Top = 359
      Width = 97
      Height = 13
      Alignment = taCenter
      Caption = #191'No tienes cuenta?'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGrayText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object txtNombreUsuario: TEdit
      Left = 40
      Top = 170
      Width = 350
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object eContrasena: TEdit
      Left = 40
      Top = 236
      Width = 350
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      PasswordChar = '*'
      TabOrder = 1
    end
    object bEntrar: TButton
      Left = 40
      Top = 300
      Width = 350
      Height = 38
      Caption = 'Entrar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = bEntrarClick
    end
    object bRegistro: TButton
      Left = 130
      Top = 378
      Width = 170
      Height = 32
      Caption = 'Crear cuenta nueva'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = bRegistroClick
    end
  end
end
