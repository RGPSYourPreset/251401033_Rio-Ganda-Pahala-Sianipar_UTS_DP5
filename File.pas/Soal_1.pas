Program Toko_Cici;

Uses Crt; 

Const
  HARGA_BUKU     = 25000;
  HARGA_PULPEN    = 5000;
  HARGA_PENSIL    = 3000;
  HARGA_PENGHAPUS = 2000;
  HARGA_PENGGARIS = 4000;

Var
  jml_buku, jml_pulpen, jml_pensil, jml_penghapus, jml_penggaris : Integer;
  
  metode_bayar : String;
  
  total_awal, diskon_10_persen, potongan_qris, pajak_5_persen, 
  total_diskon_potongan, total_akhir : Real;

Begin
  ClrScr;
  Writeln('___________________________________');
  Writeln('    Program Kasir Cici Punya Toko ');
  Writeln('___________________________________');
  Writeln;
  
  Writeln('Input :');
  Write('Masukkan jumlah Buku     = '); 
  Readln(jml_buku);
  Write('Masukkan jumlah Pulpen   = '); 
  Readln(jml_pulpen);
  Write('Masukkan jumlah Pensil   = '); 
  Readln(jml_pensil);
  Write('Masukkan jumlah Penghapus  = '); 
  Readln(jml_penghapus);
  Write('Masukkan jumlah Penggaris  = '); 
  Readln(jml_penggaris);
  Writeln;
  Write('Metode Pembayaran (QRIS/Tunai) = '); 
  Readln(metode_bayar);
  Writeln;

  
  total_awal := (jml_buku * HARGA_BUKU) + 
                (jml_pulpen * HARGA_PULPEN) + 
                (jml_pensil * HARGA_PENSIL) + 
                (jml_penghapus * HARGA_PENGHAPUS) + 
                (jml_penggaris * HARGA_PENGGARIS);
                
  diskon_10_persen := 0;
  potongan_qris := 0;
  pajak_5_persen := 0;

  If total_awal >= 100000 Then
  Begin
    diskon_10_persen := total_awal * 0.10; // 10% = 0.10
  End;

  If UpCase(metode_bayar) = 'QRIS' Then
  Begin
    potongan_qris := 5000;
  End
  Else if UpCase(metode_bayar) = 'TUNAI' Then
  Begin
    pajak_5_persen := total_awal * 0.05; // 5% = 0.05
  End;
  
  total_diskon_potongan := diskon_10_persen + potongan_qris;
  
  total_akhir := total_awal - total_diskon_potongan + pajak_5_persen;

  Writeln('Output :');
  Writeln('⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡');
  Writeln('Total Harga sebelum discount  = Rp ', total_awal:0:0);
  Writeln('Seluruh potongan dan discount = Rp ', total_diskon_potongan:0:0);
  Writeln('Total Akhir                 = Rp ', total_akhir:0:0);
  Writeln('⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡⚡');

  Readln;
End.