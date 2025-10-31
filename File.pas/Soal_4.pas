Program Deret_Fibonacci;

Uses Crt;

Var
  n, i : Integer;
  
  a, b, next_term, total_sum : LongInt; 

Begin
  ClrScr;
  Writeln('___________________________________');
  Writeln('    Program Deret Fibonacci 🔢');
  Writeln('___________________________________');
  Writeln;
  
  Write('Input :');
  Writeln;
  Write('N = ');
  Readln(n);
  Writeln;
  

  a := 0;
  b := 1;
  total_sum := 0;
  
  Writeln('Output :');
  Write('Sequence = ');

  For i := 1 to n do
  Begin
    If i = 1 Then
    Begin
      Write(a);
      total_sum := total_sum + a;
    End

    Else if i = 2 Then
    Begin
      Write(', ', b);
      total_sum := total_sum + b;
    End

    Else
    Begin
      next_term := a + b;
    
      a := b;
      b := next_term;
      
      Write(', ', next_term);
      
      total_sum := total_sum + next_term;
    End;
  End;

  Writeln;
  
  Writeln('Total = ', total_sum);
  
  Readln;
End.