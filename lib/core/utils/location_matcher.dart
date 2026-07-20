import 'package:hajj_app/features/map/data/hajj_sites.dart';

class LocationMatcher {
  static final Map<String, List<String>> _keywords = {
    'arafat_1': [
      'arfat',
      'irfat',
      'irafat',
      'arfat 1',
      'irfat 1',
      'irafat 1',
      'arafat 1',
      'arafaat 1',
      'arafat one',
      'urfat 1',
      'arfat 1',
      'station 1 arafat',
      'arafat awal',
      'arafat entrance',
      'pahli arafat',
      'arafat start',
    ],
    'arafat_2': [
      'arfat 2',
      'irfat 2',
      'irafat 2',
      'arafat 2',
      'arafaat 2',
      'arafat two',
      'urfat 2',
      'arfat 2',
      'station 2 arafat',
      'arafat middle',
      'arafat center',
      'doosri arafat',
      'arafat beech',
    ],
    'arafat_3': [
      'arfat 3',
      'irfat 3',
      'irafat 3',
      'arafat 3',
      'arafaat 3',
      'arafat three',
      'urfat 3',
      'arfat 3',
      'station 3 arafat',
      'arafat end',
      'arafat exit',
      'teesri arafat',
      'arafat last',
    ],
    'muzdalifah_1': [
      'muzdalifah 1',
      'muzdelifa 1',
      'muzdalifa 1',
      'musdalifa 1',
      'station 1 muzdalifah',
      'muzdelifa awal',
      'pahli muzdalifa',
      'muzdalifa start',
      'mazdalifa 1',
    ],
    'muzdalifah_2': [
      'muzdalifah 2',
      'muzdelifa 2',
      'muzdalifa 2',
      'musdalifa 2',
      'station 2 muzdalifah',
      'muzdelifa middle',
      'doosri muzdalifa',
      'muzdelifa center',
    ],
    'muzdalifah_3': [
      'muzdalifah 3',
      'muzdelifa 3',
      'muzdalifa 3',
      'musdalifa 3',
      'station 3 muzdalifah',
      'muzdelifa last',
      'teesri muzdalifa',
      'muzdalifah end',
    ],
    'mina_1': [
      'mina 1',
      'meen',
      'mana 1',
      'meena 1',
      'mena 1',
      'mina one',
      'mana',
      'station 1 mina',
      'meena awal',
      'pahli meena',
      'mina start',
      'mina entrance',
    ],
    'mina_2': [
      'meen 2',
      'mana 2',
      'mina 2',
      'meena 2',
      'mena 2',
      'mina two',
      'station 2 mina',
      'meena center',
      'doosri meena',
      'mina middle',
      'meena beech',
    ],
    'jamarat': [
      'jamarat',
      'jamaraat',
      'stoning',
      'shaitaan',
      'mina 3',
      'meena 3',
      'jamrat',
      'rami',
      'kankariya',
      'shaitan wali station',
      'jamarat bridge',
      'last mina',
    ],
  };

  static HajjSite? match(String phrase) {
    final input = phrase.toLowerCase().trim();

    final List<MapEntry<String, String>> flatKeywords = [];
    for (final entry in _keywords.entries) {
      for (final keyword in entry.value) {
        flatKeywords.add(MapEntry(keyword, entry.key));
      }
    }
    flatKeywords.sort((a, b) => b.key.length.compareTo(a.key.length));

    for (final flatEntry in flatKeywords) {
      if (input.contains(flatEntry.key)) {
        return kHajjSites.firstWhere((s) => s.id == flatEntry.value);
      }
    }

    if (input.contains('arafat')) {
      if (input.contains('1'))
        return kHajjSites.firstWhere((s) => s.id == 'arafat_1');
      if (input.contains('2'))
        return kHajjSites.firstWhere((s) => s.id == 'arafat_2');
      if (input.contains('3'))
        return kHajjSites.firstWhere((s) => s.id == 'arafat_3');
      return kHajjSites.firstWhere((s) => s.id == 'arafat_1');
    }

    if (input.contains('muzdalifah') || input.contains('muzdalifa')) {
      if (input.contains('1'))
        return kHajjSites.firstWhere((s) => s.id == 'muzdalifah_1');
      if (input.contains('2'))
        return kHajjSites.firstWhere((s) => s.id == 'muzdalifah_2');
      if (input.contains('3'))
        return kHajjSites.firstWhere((s) => s.id == 'muzdalifah_3');
      return kHajjSites.firstWhere((s) => s.id == 'muzdalifah_1');
    }

    if (input.contains('mina') ||
        input.contains('meena') ||
        input.contains('mena')) {
      if (input.contains('jamarat'))
        return kHajjSites.firstWhere((s) => s.id == 'jamarat');
      if (input.contains('1'))
        return kHajjSites.firstWhere((s) => s.id == 'mina_1');
      if (input.contains('2'))
        return kHajjSites.firstWhere((s) => s.id == 'mina_2');
      return kHajjSites.firstWhere((s) => s.id == 'mina_1');
    }

    return null;
  }

  /// Finds all matching HajjSites.
  static List<HajjSite> findMatches(String query) {
    if (query.trim().isEmpty) return [];

    final input = query.toLowerCase().trim();
    final Set<String> matchedIds = {};

    //Check keywords dictionary
    _keywords.forEach((id, keywords) {
      if (keywords.any((k) => k.contains(input) || input.contains(k))) {
        matchedIds.add(id);
      }
    });

    //Check site names
    for (final site in kHajjSites) {
      if (site.name.toLowerCase().contains(input)) {
        matchedIds.add(site.id);
      }
    }

    return kHajjSites.where((s) => matchedIds.contains(s.id)).toList();
  }
}
