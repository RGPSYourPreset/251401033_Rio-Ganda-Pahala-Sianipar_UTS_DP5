Program Tebak_Angka_Rahasia;

Uses Crt;

Const
  ANGKA_RAHASIA = 27; 

Var
  tebakan: Integer;

Begin
  ClrScr;
  Writeln('_____________________________');
  Writeln('  Game Tebak Angka Rahasia ');
  Writeln('_____________________________');
  Writeln('Saya telah memilih sebuah angka. Coba tebak!');
  Writeln;

  REPEAT

    Write('Masukkan Tebakan : ');
    Readln(tebakan);

    If tebakan > ANGKA_RAHASIA Then
    Begin
      Writeln('Terlalu besar!');
      Writeln;
    End
    Else if tebakan < ANGKA_RAHASIA Then
    Begin
      Writeln('Terlalu kecil!');
      Writeln;
    End
    Else
    Begin
      Writeln('Selamat, kamu benar!');
    End;

  Until tebakan = ANGKA_RAHASIA;

  Writeln;
  Writeln('Terima kasih telah bermain!');
  Readln;
End.