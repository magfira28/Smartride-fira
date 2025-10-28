//kelas abstrak sebagai induk semua transportasi
abstract class Transportasi {
    String id, nama;
    double _tarif;
    int Kapasitas;

    Transportasi(this.id, this.nama, this._tarif, this.Kapasitas);

    //getter untuk tarif (enkapsulasi)
    double get tarif => _tarif;
    //method abstrak yg dioveride pada kelas turunan
    double hitung(int jml);
}
// kelas turunan (intheritence + polimorfisme)
// taksi: tarif = tarifDasar * jarak
class Taksi extends Transportasi {
    double jarak;
    Taksi(super.id, super.nama, super._tarif, super.Kapasitas, this.jarak);

    @override
    double hitung(int jml) => tarif * jarak;
 
}
//Bus : tarif = (tarifDasar * jmlpenumpang) + (wifi ? 5000 : 0)
class Bus extends Transportasi {
    bool wifi;
    Bus(super.id, super.nama, super._tarif, super.Kapasitas, this.wifi);
    @override
    double hitung(int jml) => (tarif * jml) + (wifi ? 5000 : 0);
  
} 
//pesawat : tarif = tarifDasar * jmlpenumpang * faktor kelas
class Pesawat extends Transportasi {
    String kelas;
    Pesawat(super.id, super.nama, super._tarif, super.Kapasitas, this.kelas);
    @override
    double hitung(int jml) => tarif * jml * (kelas == "Bisnis" ? 1.5 : 1.0);
}

//kelas pemesanan
class Pemesanan {
    String id, nama;
    Transportasi t;
    int jml;
    double total;

    Pemesanan(this.id, this.nama, this.t, this.jml, this.total);

    //menampilkan struk pemesanan
    void struck() => print("$id - $nama | ${t.nama} | $jml org | Rp$total");
}
//fungsi global 
//membuat objek pemesanan  baru
Pemesanan pesan(Transportasi t, String nama, int jml, String id) =>
   Pemesanan(id, nama, t, jml, t.hitung(jml));

   //menampilkan semua daftar pemesanan
   void tampil(List<Pemesanan> List) {
    print("\n=== DAFTAR PEMESANAN ===");
    for (var p in List) { p.struck(); }

   }
   //fungsi main () (program utama)
   void main() {
    //membuat beberapa objek transportasi
    var taksi = Taksi("T01", "Bluebird", 7500, 4, 10);
    var bus = Bus("B01", "TransJakarta", 3000, 40, true);
    var pesawat = Pesawat("P01", "Garuda", 1200000, 150, "bisnis");

    //membuat daftar pemesanan menggunakan fungsi global
    var daftar = [
        pesan(taksi, "fira", 2, "PM01"),
        pesan(bus, "cici", 5, "PM02"),
        pesan(pesawat, "amel", 1, "PM03")
    ];

    //menampilkan semua pemesanan
    tampil(daftar);
   }
