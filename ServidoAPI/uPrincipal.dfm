object Form1: TForm1
  Left = 269
  Top = 165
  Width = 661
  Height = 480
  Caption = 'Form1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 27
    Top = 138
    Width = 21
    Height = 13
    Caption = 'Log:'
  end
  object btnIniciar: TButton
    Left = 96
    Top = 80
    Width = 153
    Height = 49
    Caption = 'Iniciar servidor'
    TabOrder = 0
    OnClick = btnIniciarClick
  end
  object btnParar: TButton
    Left = 392
    Top = 80
    Width = 153
    Height = 49
    Caption = 'Parar servidor'
    TabOrder = 1
    OnClick = btnPararClick
  end
  object MemoLog: TMemo
    Left = 24
    Top = 154
    Width = 601
    Height = 217
    TabOrder = 2
  end
  object IdHTTPServer1: TIdHTTPServer
    Bindings = <>
    CommandHandlers = <>
    DefaultPort = 8080
    Greeting.NumericCode = 0
    MaxConnectionReply.NumericCode = 0
    ReplyExceptionCode = 0
    ReplyTexts = <>
    ReplyUnknownCommand.NumericCode = 0
    OnCommandOther = IdHTTPServer1CommandOther
    OnCommandGet = IdHTTPServer1CommandGet
    Left = 176
    Top = 8
  end
end
