class Herbal {
  final String nama;
  final String imagePath;
  final String manfaat;
  final List<String> langkah;

  Herbal({
    required this.nama,
    required this.imagePath,
    required this.manfaat,
    required this.langkah,
  });
}

final Map<String, String> keluhanImages = {
  "Batuk": "assets/images/Batuk.png",
  "Maag": "assets/images/Maag.png",
  "Masuk Angin": "assets/images/MasukAngin.png",
  "Pegal Linu": "assets/images/PegalLinu.png",
  "Sakit Kepala": "assets/images/SakitKepala.png",
  "Hipertensi Ringan": "assets/images/HipertensiRingan.png",
};

final Map<String, List<Herbal>> herbalDatabase = {
  // BATUK
  "Batuk": [
    Herbal(
      nama: "Jahe",
      imagePath: "assets/images/Jahe.png",
      manfaat:
          "Jahe (Zingiber officinale) mengandung gingerol, shogaol, dan zingerone yang memiliki sifat antiinflamasi, antioksidan, dan ekspektoran ringan. Senyawa ini membantu meredakan peradangan saluran napas, mengencerkan dahak, serta memberikan efek hangat yang menenangkan tenggorokan.",
      langkah: [
        "Siapkan 2 ruas jahe segar (±10 gram), kupas dan cuci bersih.",
        "Memarkan jahe agar senyawa aktif lebih mudah larut.",
        "Rebus dalam 400 ml air (2 gelas) selama 15–20 menit dengan api kecil.",
        "Saring air rebusan dan tambahkan 1 sendok makan madu murni.",
        "Konsumsi selagi hangat 2 kali sehari selama 3–5 hari.",
        "Hentikan penggunaan jika muncul nyeri lambung atau reaksi tidak nyaman.",
      ],
    ),
    Herbal(
      nama: "Daun Sirih",
      imagePath: "assets/images/DaunSirih.png",
      manfaat:
          "Daun sirih (Piper betle) mengandung eugenol, chavicol, dan minyak atsiri yang bersifat antibakteri dan antiseptik alami. Membantu mengurangi iritasi tenggorokan serta menghambat pertumbuhan bakteri penyebab infeksi ringan.",
      langkah: [
        "Ambil 5–7 lembar daun sirih segar, cuci hingga bersih.",
        "Rebus dalam 500 ml air selama 10–15 menit.",
        "Biarkan hingga suhu hangat lalu saring.",
        "Minum 1 kali sehari atau gunakan sebagai kumur untuk batuk ringan.",
        "Tidak dianjurkan untuk ibu hamil tanpa konsultasi medis.",
      ],
    ),
  ],

  // MAAG
  "Maag": [
    Herbal(
      nama: "Kunyit",
      imagePath: "assets/images/Kunyit.png",
      manfaat:
          "Kunyit (Curcuma longa) mengandung kurkumin yang bersifat antiinflamasi dan gastroprotektif. Kurkumin membantu melindungi mukosa lambung dan mengurangi produksi asam lambung berlebih pada kondisi maag ringan.",
      langkah: [
        "Siapkan 1 ruas kunyit segar (±5 gram), kupas dan cuci bersih.",
        "Parut atau iris tipis agar senyawa aktif mudah larut.",
        "Rebus dalam 400 ml air selama 15 menit.",
        "Saring dan minum 1 kali sehari sebelum makan.",
        "Konsumsi maksimal 7 hari berturut-turut untuk keluhan ringan.",
        "Hindari jika memiliki riwayat batu empedu.",
      ],
    ),
    Herbal(
      nama: "Temulawak",
      imagePath: "assets/images/Temulawak.png",
      manfaat:
          "Temulawak (Curcuma xanthorrhiza) mengandung kurkuminoid dan xanthorrhizol yang membantu meningkatkan produksi empedu dan mendukung fungsi pencernaan.",
      langkah: [
        "Iris tipis 1 ruas temulawak (±10 gram).",
        "Rebus dalam 600 ml air hingga tersisa 400 ml.",
        "Saring dan minum setelah makan.",
        "Dapat dikonsumsi 1 kali sehari selama 5–7 hari.",
      ],
    ),
  ],

  // MASUK ANGIN
  "Masuk Angin": [
    Herbal(
      nama: "Jahe & Serai",
      imagePath: "assets/images/JaheSerai.png",
      manfaat:
          "Jahe mengandung gingerol dan serai (Cymbopogon citratus) mengandung sitral yang membantu meredakan perut kembung, mual, serta memberikan efek relaksasi pada otot saluran cerna.",
      langkah: [
        "Memarkan 2 ruas jahe dan 2 batang serai.",
        "Rebus dalam 500 ml air selama 15 menit.",
        "Saring dan minum hangat sebelum tidur.",
        "Dapat ditambahkan madu untuk rasa.",
        "Konsumsi maksimal 2 kali sehari.",
      ],
    ),
  ],

  // PEGAL LINU
  "Pegal Linu": [
    Herbal(
      nama: "Jahe",
      imagePath: "assets/images/Jahe.png",
      manfaat:
          "Jahe memiliki efek antiinflamasi alami yang membantu mengurangi nyeri otot ringan dan meningkatkan sirkulasi darah.",
      langkah: [
        "Parut 1 ruas jahe segar.",
        "Rebus dalam 400 ml air selama 15 menit.",
        "Minum hangat 1 kali sehari.",
        "Dapat juga digunakan sebagai kompres hangat pada area pegal.",
      ],
    ),
    Herbal(
      nama: "Temulawak",
      imagePath: "assets/images/Temulawak.png",
      manfaat:
          "Mengandung kurkuminoid yang membantu meredakan peradangan ringan pada sendi.",
      langkah: [
        "Iris tipis temulawak.",
        "Rebus selama 20 menit.",
        "Minum 1 kali sehari setelah makan.",
      ],
    ),
  ],

  // SAKIT KEPALA
  "Sakit Kepala": [
    Herbal(
      nama: "Daun Mint",
      imagePath: "assets/images/DaunMint.png",
      manfaat:
          "Menthol pada daun mint memberikan efek relaksasi pada pembuluh darah di kepala serta membantu mengurangi ketegangan.",
      langkah: [
        "Rebus 5–7 lembar daun mint dalam 300 ml air.",
        "Hirup uapnya selama 5 menit.",
        "Minum air rebusan saat hangat.",
        "Gunakan 1 kali saat gejala muncul.",
      ],
    ),
    Herbal(
      nama: "Jahe",
      imagePath: "assets/images/Jahe.png",
      manfaat:
          "Jahe membantu mengurangi peradangan yang dapat memicu sakit kepala ringan.",
      langkah: [
        "Rebus 1 ruas jahe selama 15 menit.",
        "Minum hangat 1 kali sehari.",
      ],
    ),
  ],

  // HIPERTENSI RINGAN
  "Hipertensi Ringan": [
    Herbal(
      nama: "Seledri",
      imagePath: "assets/images/Seledri.png",
      manfaat:
          "Seledri mengandung apigenin dan phthalides yang membantu relaksasi pembuluh darah dan mendukung tekanan darah stabil pada kondisi ringan.",
      langkah: [
        "Cuci bersih segenggam daun seledri.",
        "Rebus dalam 400 ml air selama 10–15 menit.",
        "Saring dan minum 1 kali sehari.",
        "Pantau tekanan darah secara rutin.",
        "Tidak menggantikan obat dokter.",
      ],
    ),
    Herbal(
      nama: "Bawang Putih",
      imagePath: "assets/images/BawangPutih.png",
      manfaat:
          "Bawang putih mengandung allicin yang membantu meningkatkan elastisitas pembuluh darah dan mendukung sirkulasi.",
      langkah: [
        "Cincang 1 siung bawang putih dan diamkan 5 menit agar allicin aktif.",
        "Konsumsi langsung atau campur dengan madu.",
        "Gunakan 1 kali sehari.",
        "Hindari konsumsi berlebihan karena dapat mengganggu lambung.",
      ],
    ),
  ],
};
