import 'package:flutter_test/flutter_test.dart';
import 'package:gestion_redacteurs/models/redacteur.dart';

void main() {
  test('toMap contient nom et specialite (sans id)', () {
    const r = Redacteur(id: '1', nom: 'Eric Lamotte', specialite: 'Mode');
    expect(r.toMap(), {'nom': 'Eric Lamotte', 'specialite': 'Mode'});
  });
}
