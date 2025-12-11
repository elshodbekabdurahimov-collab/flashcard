import 'package:flutter/material.dart';


void main() => runApp(const FlashcardApp());

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FlashcardHome(),
    );
  }
}

class FlashcardHome extends StatefulWidget {
  const FlashcardHome({super.key});

  @override
  State<FlashcardHome> createState() => _FlashcardHomeState();
}

class _FlashcardHomeState extends State<FlashcardHome> {
  final List<Map<String, String>> _words = [
    {"en": "DIY store", "uz": "O‘z qo‘lingiz bilan do‘kon"},
    {"en": "end up", "uz": "oxir-oqibat bo‘lmoq"},
    {"en": "enjoy", "uz": "zavqlanmoq"},
    {"en": "entrepreneur", "uz": "tadbirkor"},
    {"en": "estate agent's", "uz": "ko‘chmas mulk agentligi"},
    {"en": "expect", "uz": "kutmoq"},
    {"en": "fail", "uz": "muvaffaqiyatsizlikka uchramoq"},
    {"en": "fancy", "uz": "yoqtirmoq, havas qilmoq"},
    {"en": "florist's", "uz": "gul do‘koni"},
    {"en": "funding", "uz": "mablag‘, moliyalashtirish"},
    {"en": "garden centre", "uz": "bog‘ markazi"},
    {"en": "get a refund", "uz": "pulni qaytarib olmoq"},
    {"en": "give a refund", "uz": "pulni qaytarib bermoq"},
    {"en": "greengrocer's", "uz": "sabzavotchi do‘koni"},
    {"en": "hairdresser’s", "uz": "sartaroshxona"},
    {"en": "income", "uz": "daromad"},
    {"en": "investor", "uz": "sarmoyador"},
    {"en": "jeweller’s", "uz": "zargarlik do‘koni"},
    {"en": "keep", "uz": "saqlamoq"},
    {"en": "launderette", "uz": "kir yuvish joyi"},
    {"en": "lend", "uz": "qarzga bermoq"},
    {"en": "lose", "uz": "yo‘qotmoq"},
    {"en": "mind", "uz": "e’tibor qilmoq"},
    {"en": "newsagent’s", "uz": "gazeta-jurnal do‘koni"},
    {"en": "offer", "uz": "taklif qilmoq"},
    {"en": "optician’s", "uz": "ko‘zoynak do‘koni"},
    {"en": "owe", "uz": "qarz bo‘lmoq"},
    {"en": "pay (for sth)", "uz": "pul to‘lamoq"},
    {"en": "post-office", "uz": "pochta bo‘limi"},
    {"en": "prefer", "uz": "afzal ko‘rmoq"},
    {"en": "pretend", "uz": "o‘zini qilmoq"},
    {"en": "price tag", "uz": "narx yorlig‘i"},
    {"en": "profits", "uz": "foyda"},
    {"en": "promise", "uz": "va’da bermoq"},
    {"en": "receipt", "uz": "chek, kvitansiya"},
    {"en": "refund", "uz": "pulni qaytarish"},
    {"en": "refuse", "uz": "rad etmoq"},
    {"en": "run out (of sth)", "uz": "tugamoq"},
    {"en": "salary", "uz": "ish haqi"},
    {"en": "sale", "uz": "sotuv, chegirma"},
    {"en": "save", "uz": "tejamoq"},
    {"en": "save up (for sth)", "uz": "pul yig‘moq"},
    {"en": "sell", "uz": "sotmoq"},
    {"en": "admit", "uz": "tan olmoq"},
    {"en": "afford", "uz": "qodir bo‘lmoq"},
    {"en": "agree", "uz": "rozi bo‘lmoq"},
    {"en": "avoid", "uz": "saqlanmoq"},
    {"en": "baker’s", "uz": "nonvoyxona"},
    {"en": "bank", "uz": "bank"},
    {"en": "bargain", "uz": "arzon narxda sotib olish"},
    {"en": "be short of", "uz": "kam bo‘lmoq"},
    {"en": "borrow", "uz": "qarz olmoq"},
    {"en": "butcher’s", "uz": "go‘sht do‘koni"},
    {"en": "buy", "uz": "sotib olmoq"},
    {"en": "CEO", "uz": "bosh direktor"},
    {"en": "charge", "uz": "to‘lov qilmoq"},
    {"en": "charity shop", "uz": "xayriya do‘koni"},
    {"en": "chemist’s", "uz": "dorixona"},
    {"en": "choose", "uz": "tanlamoq"},
    {"en": "clothes shop", "uz": "kiyim-kechak do‘koni"},
    {"en": "coffee shop", "uz": "qahvaxona"},
    {"en": "contract", "uz": "shartnoma"},
    {"en": "cosmetics store", "uz": "kosmetika do‘koni"},
    {"en": "cost", "uz": "narx, xarajat"},
    {"en": "coupon", "uz": "kupon"},
    {"en": "decide", "uz": "qaror qilmoq"},
    {"en": "deli", "uz": "tayyor ovqatlar do‘koni"},
    {"en": "discount", "uz": "chegirma"},
  ];

  int _currentIndex = 0;
  bool _showTranslation = false;

  void _nextWord() {
    setState(() {
      _showTranslation = false;
      if (_currentIndex < _words.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final word = _words[_currentIndex];
    final total = _words.length;
    final number = _currentIndex + 1;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Elshodbek Flashcards 🇬🇧🇺🇿"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              _showTranslation = !_showTranslation;
            });
          },
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            color: Colors.white,
            child: Container(
              width: 320,
              height: 300,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Word $number / $total",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    _showTranslation ? word["uz"]! : word["en"]!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: _showTranslation ? 22 : 26,
                      fontWeight: FontWeight.bold,
                      color: _showTranslation
                          ? Colors.green[700]
                          : Colors.blue[700],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _nextWord,
        label: const Text("Next"),
        icon: const Icon(Icons.arrow_forward),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }
}
