Program Bintang_Idaman_Watashi;

Uses Crt;

Var
  i, j: Integer;
  jumlah_bintang: Integer;

Begin
  ClrScr;
  Writeln('Output :');
  Writeln;

  For i := 1 to 8 do
  Begin
  
    Case i Of
      1: jumlah_bintang := 1;
      2: jumlah_bintang := 2;
      3: jumlah_bintang := 3;
      4: jumlah_bintang := 8;
      5: jumlah_bintang := 7;
      6: jumlah_bintang := 6;
      7: jumlah_bintang := 7;
      8: jumlah_bintang := 8;
    End;

    For j := 1 to jumlah_bintang do
    Begin
      Write('*');
    End;

    Writeln;
    
  End;

  Readln;
End.