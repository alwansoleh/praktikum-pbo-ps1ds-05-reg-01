var a;
var nama = 'Nur Tsalits Alwan Mubarok';
nama = 1;
console.log("nama:", nama);

var data = ['satu', 2, true];
var arr2 = [[1, 2], ['satu', 'dua']];

console.log("data[2]:", data[2]);
console.log("arr2[1][0]:", arr2[1][0]);
console.log("data[10]:", data[10]);

data.push('d');
data.pop();
console.log("length:", data.length);

var objek_kosong = {}; 
var mobil = {  
    "warna-badan": "merah",  
    "nomor-polisi": "BK1234AB" 
};

var jadwal = { 
  platform: 34, 
  telah_berangkat: false, 
  tujuan: "Medan", 
  asal: "Jakarta"  
};

var jadwal = {     
    platform: 34,      
    telah_berangkat: false,      
    asal: { 
            kode_kota: "MDN", 
            nama_kota: "Medan", 
            waktu: "2013-12-29 14:00"  
        },      
    tujuan: { 
            kode_kota: "JKT", 
            nama_kota: "Jakarta", 
            waktu: "2013-12-29 17.30"  
            }  
}; 

console.log("warna awal:", mobil["warna-badan"]);
console.log("platform:", jadwal.platform);

mobil["warna-badan"] = "pink";
console.log("warna setelah diubah:", mobil["warna-badan"]);