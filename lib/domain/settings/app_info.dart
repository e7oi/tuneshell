// The analyser knows no define and calls the arguments of `compiled` redundant.
// ignore_for_file: avoid_redundant_argument_values

/// The version of a local build; a test keeps it equal to the one of
/// `pubspec.yaml` (FR-026.5). A published build shows the version of its tag
/// instead (FR-034.7).
const appVersion = '0.1.0';

/// The Android application id of the published build (ADR-028).
const publishedPackageName = 'net.trtl3.tuneshell';

/// Local builds take another id, so they install next to the published one
/// (ADR-028); Gradle adds the same suffix.
const developmentPackageName = '$publishedPackageName.dev';

/// Where the source code is (FR-026.2); shown as text, never opened: the app
/// has no network and no browser link (D15).
const sourceCodeUrl = 'https://github.com/e7oi/tuneshell';

final _hexCommit = RegExp(r'^[0-9a-fA-F]{7,40}$');
final _isoDay = RegExp(r'^\d{4}-\d{2}-\d{2}$');
// Minor and patch stay under 100: the version code is
// major × 10000 + minor × 100 + patch (ADR-028).
final _tagVersion = RegExp(r'^(0|[1-9]\d{0,2})\.(0|[1-9]\d?)\.(0|[1-9]\d?)$');

/// Which build this is, given at compile time by `tool/build-release.sh`
/// with `--dart-define` (FR-034, ADR-025). Without the values the build is
/// local: no commit is invented.
///
/// @implements FR-034
class BuildInfo {
  const new({
    this.commit = '',
    this.dirty = false,
    this.date = '',
    this.version = '',
  });

  /// Keeps what looks like a commit (seven hexadecimal characters out of a
  /// longer hash) and a day; anything else is dropped, so that no path or
  /// name can reach the screen (FR-034.5).
  /// The version is kept only in the form of a release tag without its `v`
  /// (`0.2.0`).
  factory parse({
    String commit = '',
    bool dirty = false,
    String date = '',
    String version = '',
  }) {
    final hex = _hexCommit.hasMatch(commit);
    return BuildInfo(
      commit: hex ? commit.substring(0, 7).toLowerCase() : '',
      dirty: hex && dirty,
      date: hex && _isoDay.hasMatch(date) ? date : '',
      version: _tagVersion.hasMatch(version) ? version : '',
    );
  }

  /// The values of the running build.
  static final compiled = BuildInfo.parse(
    commit: const String.fromEnvironment('BUILD_COMMIT'),
    dirty: const bool.fromEnvironment('BUILD_DIRTY'),
    date: const String.fromEnvironment('BUILD_DATE'),
    version: const String.fromEnvironment('BUILD_VERSION'),
  );

  /// Seven characters, lower case; empty when unknown.
  final String commit;

  /// The working tree had changes that were not committed.
  final bool dirty;

  /// Day of the compilation, UTC, `YYYY-MM-DD`; empty when unknown.
  final String date;

  /// Version of the release tag, `MAJOR.MINOR.PATCH`; empty unless the
  /// build was published by the release workflow (ADR-028).
  final String version;

  bool get isLocal => commit.isEmpty;

  /// Built from a release tag and signed with the production key.
  bool get isPublished => version.isNotEmpty;

  /// The version to show: the tag's, else the one of `pubspec.yaml`.
  String get shownVersion => isPublished ? version : appVersion;

  /// The Android application id this build was installed under.
  String get packageName =>
      isPublished ? publishedPackageName : developmentPackageName;
}
