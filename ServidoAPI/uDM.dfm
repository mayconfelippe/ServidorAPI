object DM: TDM
  OldCreateOrder = False
  Left = 192
  Top = 125
  Height = 150
  Width = 215
  object zCon: TZConnection
    Protocol = 'mysql'
    HostName = 'localhost'
    Database = 'teste_tecnico'
    User = 'root'
    Connected = True
    Left = 32
    Top = 8
  end
  object ZQuery1: TZQuery
    Connection = zCon
    SQL.Strings = (
      'SELECT * FROM CLIENTES')
    Params = <>
    Left = 112
    Top = 32
  end
end
