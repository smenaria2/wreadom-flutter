import 'package:flutter_test/flutter_test.dart';
import 'package:librebook_flutter/src/domain/models/comment.dart';
import 'package:librebook_flutter/src/domain/models/message.dart';
import 'package:librebook_flutter/src/utils/user_name_formatter.dart';

void main() {
  test('public name is pen name, then display name, then username', () {
    expect(
      const ParticipantDetail(username: 'u', displayName: 'Real', penName: 'Pen').publicName,
      'Pen',
    );
    expect(
      const ParticipantDetail(username: 'u', displayName: 'Real').publicName,
      'Real',
    );
    expect(const ParticipantDetail(username: 'u').publicName, 'u');
  });

  test('blank names are skipped', () {
    expect(
      const ParticipantDetail(username: 'u', displayName: ' ', penName: '').publicName,
      'u',
    );
  });

  test('replies use the same order', () {
    const reply = CommentReply(
      userId: '1',
      username: 'u',
      displayName: 'Real',
      penName: 'Pen',
      text: 'hi',
      timestamp: 1,
    );
    expect(reply.publicName, 'Pen');
  });
}
