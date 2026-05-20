class Sentence {
  final String id;
  final String en;
  final String cn;
  final String vocab;
  final String pron;
  final String culture;
  final String note;

  Sentence({
    required this.id,
    required this.en,
    required this.cn,
    this.vocab = '',
    this.pron = '',
    this.culture = '',
    this.note = '',
  });

  factory Sentence.fromJson(Map<String, dynamic> json) {
    return Sentence(
      id: json['id'] as String? ?? '',
      en: json['en'] as String? ?? '',
      cn: json['cn'] as String? ?? '',
      vocab: json['vocab'] as String? ?? '',
      pron: json['pron'] as String? ?? '',
      culture: json['culture'] as String? ?? '',
      note: json['note'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'en': en,
        'cn': cn,
        'vocab': vocab,
        'pron': pron,
        'culture': culture,
        'note': note,
      };

  int get sentenceNumber {
    final match = RegExp(r'\d+').firstMatch(id);
    return match != null ? int.parse(match.group(0)!) : 0;
  }
}
