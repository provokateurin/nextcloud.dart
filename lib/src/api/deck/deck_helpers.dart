import 'package:built_collection/built_collection.dart';
import 'package:nextcloud/core.dart' as core;
import 'package:nextcloud/src/api/deck/deck.openapi.dart' as deck;
import 'package:nextcloud/src/models/models.dart';
import 'package:version/version.dart';

/// Minimum API version of the deck app supported
final minVersion = Version(1, 0, 0);

// ignore: public_member_api_docs
extension DeckVersionCheck on deck.$Client {
  /// Check if the deck app version is supported by this client
  ///
  /// Also returns the supported API version number
  VersionCheck getVersionCheck(core.OcsGetCapabilitiesResponseApplicationJson_Ocs_Data capabilities) {
    final versions = capabilities.capabilities.deckCapabilities?.deck.apiVersions;
    return VersionCheck(
      versions: versions?.map(Version.parse).toBuiltList(),
      minimumVersion: minVersion,
    );
  }
}
