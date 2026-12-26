
import '../localization/app_language.dart';

class WordDetailHelper {
  static List<Map<String, dynamic>> asMaps(dynamic value) {
    if (value is! List) return [];

    return value
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  static List<String> extractTexts(dynamic value) {
    if (value is! List) return [];

    return value
        .map((item) {
          if (item is String) return item;
          if (item is Map) return item['text']?.toString() ?? '';
          return '';
        })
        .map((text) => text.trim())
        .where((text) => text.isNotEmpty)
        .toList();
  }

  static String label(
    AppLanguage language,
    String vi,
    String ja,
    String en,
  ) {
        switch (language) {
      case AppLanguage.vi:
        return vi;
      case AppLanguage.ja:
        return ja;
      case AppLanguage.en:
        return en;
      default:
        return en;
    }
  }

  static List<String> getMeanings(Map<String, dynamic> word) {
    final existing = word['meanings'];

    if (existing is List && existing.isNotEmpty) {
      return existing
          .map((item) {
            if (item is Map) {
              return item['text']?.toString() ?? '';
            }
            return item.toString();
          })
          .map((text) => text.trim())
          .where((text) => text.isNotEmpty)
          .toSet()
          .toList();
    }

    final results = <String>[];

    final senses = asMaps(word['sense'] ?? word['senses']);

    for (final sense in senses) {
      final glosses = sense['gloss'];
      if (glosses is! List) continue;

      for (final gloss in glosses) {
        if (gloss is String && gloss.trim().isNotEmpty) {
          results.add(gloss.trim());
        } else if (gloss is Map) {
          final lang = gloss['lang']?.toString() ?? 'eng';
          final text = gloss['text']?.toString().trim() ?? '';

          if (lang == 'eng' && text.isNotEmpty) {
            results.add(text);
          }
        }
      }
    }

    return results.toSet().toList();
  }

  static List<Map<String, dynamic>> getSenses(
    Map<String, dynamic> word,
  ) {
    final senses = asMaps(word['sense'] ?? word['senses']);

    // Chỉ giữ sense có nghĩa tiếng Anh thực tế.
    return senses.where((sense) {
      final glosses = sense['gloss'];
      if (glosses is! List) return false;

      return glosses.any((gloss) {
        if (gloss is String) return gloss.trim().isNotEmpty;

        if (gloss is Map) {
          final lang = gloss['lang']?.toString() ?? 'eng';
          final text = gloss['text']?.toString() ?? '';
          return lang == 'eng' && text.trim().isNotEmpty;
        }

        return false;
      });
    }).toList();
  }

  static String translateTag(String tag, AppLanguage language) {
    const translations = {
      'n': ['Danh từ', '名詞', 'Noun'],
      'n-adv': ['Danh từ dùng như trạng từ', '副詞的名詞', 'Adverbial noun'],
      'n-suf': ['Danh từ hậu tố', '接尾辞としての名詞', 'Noun suffix'],
      'n-pref': ['Danh từ tiền tố', '接頭辞としての名詞', 'Noun prefix'],
      'v1': ['Động từ nhóm 2', '一段動詞', 'Ichidan verb'],
      'v5u': ['Động từ nhóm 1 kết thúc bằng う', '五段動詞・う', 'Godan verb ending in u'],
      'vs': ['Động từ する', 'サ変動詞', 'Suru verb'],
      'vk': ['Động từ 来る', 'カ変動詞', 'Kuru verb'],
      'adj-i': ['Tính từ đuôi い', 'い形容詞', 'い-adjective'],
      'adj-na': ['Tính từ đuôi な', 'な形容詞', 'な-adjective'],
      'adv': ['Trạng từ', '副詞', 'Adverb'],
      'prt': ['Trợ từ', '助詞', 'Particle'],
      'exp': ['Cụm từ / Thành ngữ', '表現・慣用句', 'Expression / Idiom'],
      'int': ['Thán từ', '感動詞', 'Interjection'],
      'pref': ['Tiền tố', '接頭辞', 'Prefix'],
      'suf': ['Hậu tố', '接尾辞', 'Suffix'],
      'conj': ['Liên từ', '接続詞', 'Conjunction'],
      'cop': ['Động từ liên kết', 'コピュラ', 'Copula'],
      'n-pr': ['Danh từ riêng', '固有名詞', 'Proper noun'],
      'n-t': ['Danh từ chỉ thời gian', '時を表す名詞', 'Temporal noun'],
      'n-unc': ['Danh từ không đếm được', '不可算名詞', 'Uncountable noun'],
      'adj-f': ['Tính từ không biến đổi', '変化しない形容詞', 'Uninflected adjective'],
      'adj-pn': ['Tính từ tiền danh từ', '連体詞', 'Pre-noun adjectival'],
      'adj-t': ['Tính từ chỉ thời gian', '時を表す形容詞', 'Temporal adjective'],
      'adv-to': ['Trạng từ kết thúc bằng と', 'と副詞', 'Adverb taking と'],
      'aux': ['Trợ động từ', '助動詞', 'Auxiliary'],
      'aux-v': ['Trợ động từ', '助動詞', 'Auxiliary verb'],
      'aux-adj': ['Trợ tính từ', '補助形容詞', 'Auxiliary adjective'],
      'ctr': ['Từ đếm', '助数詞', 'Counter'],
      'num': ['Số từ', '数詞', 'Numeric'],
      'vi': ['Tự động từ', '自動詞', 'Intransitive verb'],
      'vt': ['Tha động từ', '他動詞', 'Transitive verb'],
      'v2a-s': ['Động từ nhóm 2', '下二段動詞', 'Nidan verb'],
      'v4': ['Động từ nhóm 4', '四段動詞', 'Yodan verb'],
      'vz': ['Động từ ず', 'ず動詞', 'Zuru verb'],
      'vs-i': ['Động từ する bất quy tắc', '不規則サ変動詞', 'Irregular suru verb'],
      'v5aru': ['Động từ nhóm 1 kết thúc bằng ある', '五段動詞・ある', 'Godan verb ending in aru'],
      'v5b': ['Động từ nhóm 1 kết thúc bằng ぶ', '五段動詞・ぶ', 'Godan verb ending in bu'],
      'v5g': ['Động từ nhóm 1 kết thúc bằng ぐ', '五段動詞・ぐ', 'Godan verb ending in gu'],
      'v5k': ['Động từ nhóm 1 kết thúc bằng く', '五段動詞・く', 'Godan verb ending in ku'],
      'v5m': ['Động từ nhóm 1 kết thúc bằng む', '五段動詞・む', 'Godan verb ending in mu'],
      'v5n': ['Động từ nhóm 1 kết thúc bằng ぬ', '五段動詞・ぬ', 'Godan verb ending in nu'],
      'v5r': ['Động từ nhóm 1 kết thúc bằng る', '五段動詞・る', 'Godan verb ending in ru'],
      'v5s': ['Động từ nhóm 1 kết thúc bằng す', '五段動詞・す', 'Godan verb ending in su'],
      'v5t': ['Động từ nhóm 1 kết thúc bằng つ', '五段動詞・つ', 'Godan verb ending in tsu'],
      'v5u-s': ['Động từ nhóm 1 đặc biệt', '特殊な五段動詞', 'Special godan verb'],
      'v5uru': ['Động từ nhóm 1 kết thúc bằng うる', '五段動詞・うる', 'Godan verb ending in uru'],
    };

    final values = translations[tag];
    if (values == null) return tag;

        switch (language) {
      case AppLanguage.vi:
        return values[0];
      case AppLanguage.ja:
        return values[1];
      case AppLanguage.en:
        return values[2];
      default:
        return values[2];
    }
  }

  static String translateMetadataTag(
    String tag,
    String category,
    AppLanguage language,
  ) {
    const miscTranslations = {
      'arch': ['Cổ / cổ ngữ', '古語', 'Archaic'],
      'obs': ['Lỗi thời', '廃語', 'Obsolete'],
      'sl': ['Tiếng lóng', '俗語', 'Slang'],
      'vulg': ['Thô tục', '卑語', 'Vulgar'],
      'col': ['Khẩu ngữ', '口語', 'Colloquial'],
      'hon': ['Kính ngữ', '敬語', 'Honorific'],
      'hum': ['Khiêm nhường ngữ', '謙譲語', 'Humble language'],
      'pol': ['Lịch sự', '丁寧語', 'Polite'],
      'derog': ['Mang nghĩa xúc phạm', '軽蔑的', 'Derogatory'],
      'fam': ['Thân mật', 'くだけた表現', 'Familiar'],
      'joc': ['Nói đùa', '冗談めいた表現', 'Jocular'],
      'poet': ['Văn phong thơ ca', '詩語', 'Poetic'],
      'rare': ['Hiếm gặp', 'まれ', 'Rare'],
      'dated': ['Cách dùng cũ', '古風な表現', 'Dated'],
      'abbr': ['Viết tắt', '略語', 'Abbreviation'],
      'male': ['Cách nói của nam giới', '男性語', 'Male speech'],
      'fem': ['Cách nói của nữ giới', '女性語', 'Female speech'],
      'on-mim': ['Từ tượng thanh / tượng hình', '擬音語・擬態語', 'Onomatopoeic'],
    };

    const fieldTranslations = {
      'comp': ['Máy tính', 'コンピューター', 'Computing'],
      'math': ['Toán học', '数学', 'Mathematics'],
      'med': ['Y học', '医学', 'Medicine'],
      'ling': ['Ngôn ngữ học', '言語学', 'Linguistics'],
      'econ': ['Kinh tế học', '経済学', 'Economics'],
      'law': ['Luật pháp', '法律', 'Law'],
      'chem': ['Hóa học', '化学', 'Chemistry'],
      'physics': ['Vật lý', '物理学', 'Physics'],
      'biol': ['Sinh học', '生物学', 'Biology'],
      'sports': ['Thể thao', 'スポーツ', 'Sports'],
      'music': ['Âm nhạc', '音楽', 'Music'],
      'geogr': ['Địa lý', '地理', 'Geography'],
      'food': ['Ẩm thực', '食品・料理', 'Food'],
      'bus': ['Kinh doanh', 'ビジネス', 'Business'],
      'mil': ['Quân sự', '軍事', 'Military'],
    };

    final values = category == 'misc'
        ? miscTranslations[tag]
        : fieldTranslations[tag];

    if (values == null) return tag;

        switch (language) {
      case AppLanguage.vi:
        return values[0];
      case AppLanguage.ja:
        return values[1];
      case AppLanguage.en:
        return values[2];
      default:
        return values[2];
    }
  }
}
