object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Tienda Mascotas Registro'
  ClientHeight = 420
  ClientWidth = 640
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 17
  object pRegistro: TPanel
    Left = 0
    Top = 0
    Width = 640
    Height = 60
    Align = alTop
    BevelOuter = bvNone
    Color = clDarkolivegreen
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 638
    object lTituloRegistro: TLabel
      Left = 24
      Top = 10
      Width = 85
      Height = 19
      Caption = 'Crear cuenta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lSubRegistro: TLabel
      Left = 24
      Top = 32
      Width = 170
      Height = 13
      Caption = 'Rellena los datos para registrarte'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7056044
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
  end
  object pTituloRegistro: TPanel
    Left = 0
    Top = 60
    Width = 640
    Height = 360
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    ExplicitWidth = 638
    ExplicitHeight = 352
    object lNombre: TLabel
      Left = 24
      Top = 24
      Width = 95
      Height = 13
      Caption = 'Nombre completo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lContrasena: TLabel
      Left = 24
      Top = 92
      Width = 59
      Height = 13
      Caption = 'Contrase'#241'a'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lUsuario: TLabel
      Left = 328
      Top = 24
      Width = 40
      Height = 13
      Caption = 'Usuario'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lRepetirContrasena: TLabel
      Left = 328
      Top = 92
      Width = 105
      Height = 13
      Caption = 'Repite la contrase'#241'a'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel1: TBevel
      Left = 24
      Top = 162
      Width = 584
      Height = 2
      Shape = bsTopLine
    end
    object lblError: TLabel
      Left = 24
      Top = 174
      Width = 3
      Height = 15
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object txtNombre: TEdit
      Left = 24
      Top = 42
      Width = 280
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object txtContrasena: TEdit
      Left = 24
      Top = 110
      Width = 280
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      PasswordChar = '*'
      TabOrder = 2
    end
    object txtUsuario: TEdit
      Left = 328
      Top = 42
      Width = 280
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object txtContrasenaDos: TEdit
      Left = 328
      Top = 110
      Width = 280
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      PasswordChar = '*'
      TabOrder = 3
    end
    object bCancelar: TButton
      Left = 424
      Top = 298
      Width = 90
      Height = 36
      Caption = 'Cancelar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = bVolverInicioClick
    end
    object bEnviarRegistro: TButton
      Left = 524
      Top = 298
      Width = 90
      Height = 36
      Caption = 'Crear cuenta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = bEnviarRegistroClick
    end
  end
end
