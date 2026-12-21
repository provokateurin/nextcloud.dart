import 'package:nextcloud/src/api/deck/deck.openapi.dart';
import 'package:nextcloud/src/nextcloud_client.dart';

export 'package:nextcloud/src/api/deck/deck.openapi.dart';
export 'package:nextcloud/src/api/deck/deck_helpers.dart';

/// ID for the deck app.
const String appID = 'deck';

/// Client for the deck APIs.
extension DeckExtension on NextcloudClient {
  static final _deck = Expando<$Client>();

  /// Client for the deck APIs.
  $Client get deck => _deck[this] ??= $Client.fromClient(this);
}
