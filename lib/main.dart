import 'package:flutter/material.dart';

void main() => runApp(const DeadCellsWikiApp());

class DeadCellsWikiApp extends StatelessWidget {
  const DeadCellsWikiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.redAccent,
        scaffoldBackgroundColor: const Color(0xFF09090B),
      ),
      home: const AnaEkran(),
    );
  }
}

class OyunIcerik {
  final String isim;
  final String kategori;
  final IconData ikon;
  final String aciklama;
  final String teknikVeri;
  final Color renk;

  OyunIcerik(this.isim, this.kategori, this.ikon, this.aciklama, this.teknikVeri, this.renk);
}

class AnaEkran extends StatefulWidget {
  const AnaEkran({super.key});

  @override
  State<AnaEkran> createState() => _AnaEkranState();
}

class _AnaEkranState extends State<AnaEkran> {
  int _altMenuIndex = 0;
  String seciliKategori = "Hepsi";
  String aramaMetni = "";
  String? seciliBiyom;
  String seciliStrateji = "Hücum (Brutality)";

  final List<OyunIcerik> tumVeriler = [
    // SİLAHLAR
    OyunIcerik("Paslı Kılıç", "Silahlar", Icons.colorize, "Standart başlangıç ekipmanı. Dengeli bir saldırı hızı sunar.", "75 DPS", Colors.red),
    OyunIcerik("Hokuto Yayı", "Silahlar", Icons.architecture, "İşaretlenen hedefler her vuruşta ekstra hasar alır.", "40 DPS", Colors.purple),
    OyunIcerik("Lanetli Kılıç", "Silahlar", Icons.flash_on, "En yüksek hasar çarpanı. Tek vuruşta ölme riski taşır.", "1000 DPS", Colors.deepPurple),
    OyunIcerik("Dev Katili", "Silahlar", Icons.gavel, "Bosslar üzerinde yıkıcı etki bırakan ağır bir silah.", "150 DPS", Colors.orange),
    OyunIcerik("İkiz Hançer", "Silahlar", Icons.handshake, "Hızlı kombolar sağlar, son vuruş kritiktir.", "130 DPS", Colors.yellow),
    OyunIcerik("Kan Kılıcı", "Silahlar", Icons.water_drop, "Vuruş başına kanama (bleed) etkisi uygular.", "85 DPS", Colors.redAccent),
    OyunIcerik("Buz Arbaleti", "Silahlar", Icons.ac_unit, "Hedefleri dondurarak hareket kabiliyetini kısıtlar.", "30 DPS", Colors.cyan),
    OyunIcerik("Piyade Yayı", "Silahlar", Icons.gps_fixed, "Yakın mesafeden kritik hasar vuran etkili bir yay.", "120 DPS", Colors.redAccent),
    OyunIcerik("Geniş Kılıç", "Silahlar", Icons.square_foot, "Yüksek alan hasarı veren ağır bir silahtır.", "150 DPS", Colors.brown),
    OyunIcerik("Mızrak", "Silahlar", Icons.straighten, "Menzil avantajı sağlayan hızlı bir dürtme silahı.", "85 DPS", Colors.blue),

    // BOSSLAR
    OyunIcerik("Concierge", "Bosslar", Icons.security, "Kara Köprü bölgesinde karşılaşılan ilk ana boss.", "Zorluk: 1/5", Colors.red),
    OyunIcerik("Zaman Bekçisi", "Bosslar", Icons.timer, "Saat Kulesi zirvesinde bulunan çevik bir boss.", "Zorluk: 3/5", Colors.cyan),
    OyunIcerik("Kralın Eli", "Bosslar", Icons.shield, "Kalenin son savunucusu ve ana senaryo finali.", "Zorluk: 5/5", Colors.yellowAccent),
    OyunIcerik("Kraliçe", "Bosslar", Icons.auto_awesome, "Deniz fenerinin zirvesindeki hükümdar.", "Zorluk: 5/5", Colors.blue),
    OyunIcerik("Conjunctivius", "Bosslar", Icons.remove_red_eye, "Lağım sisteminde bulunan devasa bir yaratık.", "Zorluk: 2/5", Colors.green),

    // BİYOMLAR
    OyunIcerik("Mahkum Hücreleri", "Biyomlar", Icons.grid_view, "Oyunun başlangıç ve hazırlık bölgesidir.", "Seviye: 1", Colors.white24),
    OyunIcerik("Saat Kulesi", "Biyomlar", Icons.access_time, "Dikey platform elementleri içeren yüksek bölge.", "Seviye: 5", Colors.blueGrey),
    OyunIcerik("Yüksek Şato", "Biyomlar", Icons.fort, "Taht odasına açılan en zorlu normal bölge.", "Seviye: 6", Colors.amber),
    OyunIcerik("Zehirli Kanalizasyon", "Biyomlar", Icons.biotech, "Asit havuzları içeren tehlikeli alt yapı.", "Seviye: 2", Colors.green),
    OyunIcerik("Uyku Mabedi", "Biyomlar", Icons.temple_hindu, "Antik ve gizemli bir yapı.", "Seviye: 4", Colors.indigo),
  ];

  @override
  void initState() {
    super.initState();
    seciliBiyom = "Mahkum Hücreleri";
  }

  @override
  Widget build(BuildContext context) {
    final filtrelenmisListe = tumVeriler.where((oge) {
      final matchesSearch = oge.isim.toLowerCase().contains(aramaMetni.toLowerCase());
      final matchesCategory = seciliKategori == "Hepsi" || oge.kategori == seciliKategori;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("DEAD CELLS WIKI", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)),
      ),
      body: _altMenuIndex == 0 ? _buildWiki(filtrelenmisListe) : _buildStrateji(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _altMenuIndex,
        onTap: (idx) => setState(() => _altMenuIndex = idx),
        selectedItemColor: Colors.redAccent,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Kütüphane"),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: "Strateji"),
        ],
      ),
    );
  }

  Widget _buildWiki(List<OyunIcerik> liste) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            onChanged: (val) => setState(() => aramaMetni = val),
            decoration: InputDecoration(
              hintText: "Kütüphanede ara...",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white10,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(bottom: 10, left: 10),
          child: Row(
            children: ["Hepsi", "Silahlar", "Bosslar", "Biyomlar"].map((kat) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(kat),
                  selected: seciliKategori == kat,
                  onSelected: (s) => setState(() => seciliKategori = kat),
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 1,
            ),
            itemCount: liste.length,
            itemBuilder: (context, index) {
              final oge = liste[index];
              return InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => DetaySayfasi(oge: oge))),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF18181B),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: oge.renk.withOpacity(0.5)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(oge.ikon, size: 50, color: oge.renk),
                      const SizedBox(height: 10),
                      Text(oge.isim, style: const TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                      Text(oge.kategori, style: const TextStyle(fontSize: 10, color: Colors.white54)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStrateji() {
    final biyomlar = tumVeriler.where((e) => e.kategori == "Biyomlar").map((e) => e.isim).toList();
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("STRATEJİ ANALİZÖRÜ", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.redAccent)),
          const SizedBox(height: 20),
          DropdownButton<String>(
            isExpanded: true,
            value: seciliBiyom,
            items: biyomlar.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (v) => setState(() => seciliBiyom = v),
          ),
          const SizedBox(height: 20),
          DropdownButton<String>(
            isExpanded: true,
            value: seciliStrateji,
            items: ["Hücum (Brutality)", "Taktik (Tactics)", "Hayatta Kalma (Survival)"]
                .map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (v) => setState(() => seciliStrateji = v!),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.redAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.redAccent)),
            child: Text(
              "ANALİZ: $seciliBiyom bölgesi için en uygun set $seciliStrateji odaklı ekipmanlardır.",
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class DetaySayfasi extends StatelessWidget {
  final OyunIcerik oge;
  const DetaySayfasi({super.key, required this.oge});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(oge.isim)),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Icon(oge.ikon, size: 120, color: oge.renk),
            const SizedBox(height: 30),
            Text(oge.kategori, style: TextStyle(color: oge.renk, fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(height: 40),
            Text(oge.aciklama, style: const TextStyle(fontSize: 18, height: 1.5), textAlign: TextAlign.center),
            const Spacer(),
            Text("TEKNİK VERİ: ${oge.teknikVeri}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}