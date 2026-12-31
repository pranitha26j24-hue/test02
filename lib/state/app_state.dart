import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../data/seed_classes.dart';
import '../data/seed_notices.dart';
import '../models/app_language.dart';
import '../models/community_class.dart';
import '../models/notice.dart';
import '../models/translation_record.dart';
import '../models/user_profile.dart';
import '../services/storage_service.dart';
import '../services/translator_service.dart';

class AppState extends ChangeNotifier {
  AppState({
    StorageService? storage,
    TranslatorService? translator,
  })  : _storage = storage ?? StorageService(),
        _translator = translator ?? const TranslatorService() {
    _notices = buildSeedNotices();
    _classes = buildSeedClasses();
    _seedInitialRegistration();
  }

  final StorageService _storage;
  final TranslatorService _translator;

  late List<CommunityNotice> _notices;
  late List<CommunityClass> _classes;
  final Set<String> _bookmarkedNoticeIds = {'notice-water-01'};
  final Set<String> _readNoticeIds = {};
  final Map<String, ClassRegistration> _registrations = {};
  final List<TranslationRecord> _translationHistory = [];

  bool _isAdminMode = false;
  UserProfile _profile = const UserProfile();
  String _selectedNeighbourhoodFilter = Neighbourhoods.all;
  NoticeCategory? _selectedNoticeCategory;
  bool _isHydrated = false;
  int _activeTabIndex = 0;

  // Getters
  bool get isHydrated => _isHydrated;
  int get activeTabIndex => _activeTabIndex;
  bool get isAdminMode => _isAdminMode;
  UserProfile get profile => _profile;
  AppLanguage get preferredLanguage => _profile.preferredLanguage;
  String get selectedNeighbourhoodFilter => _selectedNeighbourhoodFilter;
  NoticeCategory? get selectedNoticeCategory => _selectedNoticeCategory;
  TranslatorService get translator => _translator;

  int countNoticesByCategory(NoticeCategory category) =>
      _notices.where((n) => n.category == category).length;

  List<CommunityNotice> get notices => List.unmodifiable(_notices);
  List<CommunityClass> get classes => List.unmodifiable(_classes);
  Set<String> get bookmarkedNoticeIds => Set.unmodifiable(_bookmarkedNoticeIds);
  Set<String> get readNoticeIds => Set.unmodifiable(_readNoticeIds);
  List<ClassRegistration> get registrations =>
      _registrations.values.toList()
        ..sort((a, b) => b.registeredAt.compareTo(a.registeredAt));
  List<TranslationRecord> get translationHistory =>
      List.unmodifiable(_translationHistory);

  int get confirmedClassCount => _registrations.values
      .where((r) => r.status == RegistrationStatus.confirmed)
      .length;

  int get waitlistedClassCount => _registrations.values
      .where((r) => r.status == RegistrationStatus.waitlisted)
      .length;

  List<CommunityNotice> get bookmarkedNotices =>
      _notices.where((n) => _bookmarkedNoticeIds.contains(n.id)).toList();

  CommunityNotice? get pinnedUrgentNotice {
    final matching = _notices.where((n) {
      final matchesArea =
          _selectedNeighbourhoodFilter == Neighbourhoods.all ||
              n.neighbourhood == _selectedNeighbourhoodFilter;
      return matchesArea && n.isPinned && n.urgency == NoticeUrgency.urgent;
    });
    return matching.isEmpty ? null : matching.first;
  }

  bool isBookmarked(String noticeId) => _bookmarkedNoticeIds.contains(noticeId);
  bool isRead(String noticeId) => _readNoticeIds.contains(noticeId);
  ClassRegistration? registrationFor(String classId) => _registrations[classId];

  CommunityNotice? findNoticeById(String id) {
    for (final n in _notices) {
      if (n.id == id) return n;
    }
    return null;
  }

  CommunityClass? findClassById(String id) {
    for (final c in _classes) {
      if (c.id == id) return c;
    }
    return null;
  }

  void _seedInitialRegistration() {
    // Seed one example confirmed class so "My Schedule" and Profile feel alive out of the box.
    final engClass = findClassById('class-eng-01');
    if (engClass != null) {
      _registrations[engClass.id] = ClassRegistration(
        classId: engClass.id,
        passCode: 'NL-2026-4182',
        attendeeName: _profile.displayName,
        contactInfo: '555-0199',
        seats: 1,
        supportLanguage: AppLanguage.ta,
        status: RegistrationStatus.confirmed,
        registeredAt: DateTime(2026, 12, 29, 18, 20),
        notes: 'Looking forward to practicing clinic dialogues.',
      );
    }
  }

  Future<void> hydrate() async {
    final data = await _storage.readState();
    if (data != null) {
      try {
        if (data['profile'] is Map<String, dynamic>) {
          _profile =
              UserProfile.fromJson(data['profile'] as Map<String, dynamic>);
        }
        if (data['notices'] is List<dynamic>) {
          final parsedNotices = (data['notices'] as List<dynamic>)
              .whereType<Map<String, dynamic>>()
              .map(CommunityNotice.fromJson)
              .toList();
          if (parsedNotices.isNotEmpty) {
            _notices = parsedNotices;
          }
        }
        if (data['classes'] is List<dynamic>) {
          final parsedClasses = (data['classes'] as List<dynamic>)
              .whereType<Map<String, dynamic>>()
              .map(CommunityClass.fromJson)
              .toList();
          if (parsedClasses.isNotEmpty) {
            _classes = parsedClasses;
          }
        }
        if (data['bookmarks'] is List<dynamic>) {
          _bookmarkedNoticeIds
            ..clear()
            ..addAll((data['bookmarks'] as List<dynamic>).map((e) => '$e'));
        }
        if (data['reads'] is List<dynamic>) {
          _readNoticeIds
            ..clear()
            ..addAll((data['reads'] as List<dynamic>).map((e) => '$e'));
        }
        if (data['registrations'] is List<dynamic>) {
          _registrations.clear();
          for (final item in data['registrations'] as List<dynamic>) {
            if (item is Map<String, dynamic>) {
              final reg = ClassRegistration.fromJson(item);
              _registrations[reg.classId] = reg;
            }
          }
        }
        if (data['history'] is List<dynamic>) {
          _translationHistory
            ..clear()
            ..addAll(
              (data['history'] as List<dynamic>)
                  .whereType<Map<String, dynamic>>()
                  .map(TranslationRecord.fromJson),
            );
        }
      } catch (_) {
        // Keep healthy seed defaults if stored schema is malformed.
      }
    }
    _isHydrated = true;
    notifyListeners();
  }

  void _persist() {
    unawaited(
      _storage.writeState({
        'profile': _profile.toJson(),
        'notices': _notices.map((n) => n.toJson()).toList(),
        'classes': _classes.map((c) => c.toJson()).toList(),
        'bookmarks': _bookmarkedNoticeIds.toList(),
        'reads': _readNoticeIds.toList(),
        'registrations': _registrations.values.map((r) => r.toJson()).toList(),
        'history': _translationHistory.map((h) => h.toJson()).toList(),
      }),
    );
  }

  // Navigation & Preferences
  void setTab(int index) {
    if (_activeTabIndex == index) return;
    _activeTabIndex = index;
    notifyListeners();
  }

  void setAdminMode(bool enabled) {
    if (_isAdminMode == enabled) return;
    _isAdminMode = enabled;
    notifyListeners();
  }

  void setPreferredLanguage(AppLanguage language) {
    if (_profile.preferredLanguage == language) return;
    _profile = _profile.copyWith(preferredLanguage: language);
    notifyListeners();
    _persist();
  }

  void setNeighbourhoodFilter(String area) {
    if (_selectedNeighbourhoodFilter == area) return;
    _selectedNeighbourhoodFilter = area;
    notifyListeners();
  }

  void setNoticeCategoryFilter(NoticeCategory? category) {
    if (_selectedNoticeCategory == category) return;
    _selectedNoticeCategory = category;
    notifyListeners();
  }

  void openNoticesForCategory(NoticeCategory category) {
    _selectedNoticeCategory = category;
    _activeTabIndex = 1;
    notifyListeners();
  }

  void updateProfile({
    String? displayName,
    String? email,
    String? mobileNumber,
    String? neighbourhood,
    AppLanguage? preferredLanguage,
    double? textScale,
    ThemeMode? themeMode,
    bool? autoTranslate,
    bool? isRegistered,
  }) {
    _profile = _profile.copyWith(
      displayName: displayName,
      email: email,
      mobileNumber: mobileNumber,
      neighbourhood: neighbourhood,
      preferredLanguage: preferredLanguage,
      textScale: textScale,
      themeMode: themeMode,
      autoTranslate: autoTranslate,
      isRegistered: isRegistered,
    );
    notifyListeners();
    _persist();
  }

  /// Persists a newly registered resident's details locally.
  void registerUser({
    required String name,
    required String email,
    required String mobileNumber,
    required AppLanguage preferredLanguage,
    String? neighbourhood,
  }) {
    _profile = _profile.copyWith(
      displayName: name.trim(),
      email: email.trim(),
      mobileNumber: mobileNumber.trim(),
      preferredLanguage: preferredLanguage,
      neighbourhood: neighbourhood ?? _profile.neighbourhood,
      isRegistered: true,
    );
    notifyListeners();
    _persist();
  }

  // Notices Actions
  void toggleBookmark(String noticeId) {
    if (_bookmarkedNoticeIds.contains(noticeId)) {
      _bookmarkedNoticeIds.remove(noticeId);
    } else {
      _bookmarkedNoticeIds.add(noticeId);
    }
    notifyListeners();
    _persist();
  }

  void toggleReadAcknowledgement(String noticeId) {
    final idx = _notices.indexWhere((n) => n.id == noticeId);
    if (idx == -1) return;

    final alreadyRead = _readNoticeIds.contains(noticeId);
    final notice = _notices[idx];
    if (alreadyRead) {
      _readNoticeIds.remove(noticeId);
      _notices[idx] = notice.copyWith(
        acknowledgedCount: (notice.acknowledgedCount - 1).clamp(0, 99999),
      );
    } else {
      _readNoticeIds.add(noticeId);
      _notices[idx] = notice.copyWith(
        acknowledgedCount: notice.acknowledgedCount + 1,
      );
    }
    notifyListeners();
    _persist();
  }

  void suggestNoticeTranslation({
    required String noticeId,
    required AppLanguage language,
    required String title,
    required String body,
  }) {
    final idx = _notices.indexWhere((n) => n.id == noticeId);
    if (idx == -1) return;
    final notice = _notices[idx];
    final current = notice.translationFor(language);
    final updatedMap = Map<AppLanguage, NoticeTranslation>.from(notice.translations);
    updatedMap[language] = current.copyWith(
      title: title.trim().isEmpty ? current.title : title.trim(),
      body: body.trim().isEmpty ? current.body : body.trim(),
      summary: body.trim().isEmpty
          ? current.summary
          : _makeSummary(body.trim()),
      isCommunityImproved: true,
      qualityLabel: 'Community Improved',
    );
    _notices[idx] = notice.copyWith(translations: updatedMap);
    notifyListeners();
    _persist();
  }

  CommunityNotice postNotice({
    required String title,
    required String body,
    required NoticeCategory category,
    required NoticeUrgency urgency,
    required String neighbourhood,
    required AppLanguage sourceLanguage,
    required String effectiveDate,
    required String timeWindow,
    required String location,
    required String contact,
    String actionNeeded = '',
    String? issuer,
    bool isAdminUpload = false,
    NoticeAttachment? attachment,
  }) {
    final translatedTitles =
        _translator.generateQuickSummaryMap(title, sourceLanguage);
    final translatedBodies =
        _translator.generateQuickSummaryMap(body, sourceLanguage);

    final translations = <AppLanguage, NoticeTranslation>{};
    for (final lang in AppLanguage.values) {
      final tTitle = lang == sourceLanguage
          ? title
          : translatedTitles[lang] ?? title;
      final tBody = lang == sourceLanguage
          ? body
          : translatedBodies[lang] ?? body;
      translations[lang] = NoticeTranslation(
        title: _compactTitle(tTitle),
        summary: _makeSummary(tBody),
        body: tBody,
        actionNeeded: actionNeeded.trim().isEmpty
            ? 'Check full notice details for timing & location.'
            : actionNeeded.trim(),
        qualityLabel: lang == sourceLanguage
            ? 'Original'
            : 'Offline Phrase Assist',
      );
    }

    final notice = CommunityNotice(
      id: 'notice-user-${DateTime.now().millisecondsSinceEpoch}',
      category: category,
      urgency: urgency,
      neighbourhood: neighbourhood,
      issuer: (issuer == null || issuer.trim().isEmpty)
          ? (isAdminUpload ? 'Neighbourhood Admin Office' : _profile.displayName)
          : issuer.trim(),
      isVerifiedIssuer: isAdminUpload,
      postedAt: DateTime.now(),
      originalLanguage: sourceLanguage,
      effectiveDate: effectiveDate.trim().isEmpty ? 'Today' : effectiveDate.trim(),
      timeWindow: timeWindow.trim().isEmpty ? 'Check notice' : timeWindow.trim(),
      location: location.trim().isEmpty ? neighbourhood : location.trim(),
      contact: contact.trim().isEmpty ? 'Community Board' : contact.trim(),
      translations: translations,
      acknowledgedCount: 1,
      isPinned: urgency == NoticeUrgency.urgent,
      isUserPosted: true,
      isAdminUpload: isAdminUpload,
      attachment: attachment,
    );

    _notices.insert(0, notice);
    _readNoticeIds.add(notice.id);
    notifyListeners();
    _persist();
    return notice;
  }

  // Classes & Registration Actions
  ClassRegistration registerForClass({
    required String classId,
    required String attendeeName,
    required String contactInfo,
    required int seats,
    required AppLanguage supportLanguage,
    String notes = '',
    DateTime? registrationDate,
  }) {
    final idx = _classes.indexWhere((c) => c.id == classId);
    if (idx == -1) {
      throw StateError('Class not found: $classId');
    }

    final communityClass = _classes[idx];
    final canConfirm = communityClass.seatsRemaining >= seats;
    final status = canConfirm
        ? RegistrationStatus.confirmed
        : RegistrationStatus.waitlisted;

    final random = Random();
    final passDigits = 1000 + random.nextInt(8999);
    final registration = ClassRegistration(
      classId: classId,
      passCode: 'NL-2026-$passDigits',
      attendeeName: attendeeName.trim(),
      contactInfo: contactInfo.trim(),
      seats: seats,
      supportLanguage: supportLanguage,
      status: status,
      registeredAt: registrationDate ?? DateTime.now(),
      notes: notes.trim(),
    );

    // If re-registering, remove previous seat allocation first.
    final prev = _registrations[classId];
    var enrolled = communityClass.enrolledCount;
    if (prev != null && prev.status == RegistrationStatus.confirmed) {
      enrolled = (enrolled - prev.seats).clamp(0, communityClass.capacity);
    }

    if (status == RegistrationStatus.confirmed) {
      enrolled = (enrolled + seats).clamp(0, communityClass.capacity);
    }

    _classes[idx] = communityClass.copyWith(enrolledCount: enrolled);
    _registrations[classId] = registration;
    notifyListeners();
    _persist();
    return registration;
  }

  void cancelRegistration(String classId) {
    final removed = _registrations.remove(classId);
    if (removed == null) return;

    if (removed.status == RegistrationStatus.confirmed) {
      final idx = _classes.indexWhere((c) => c.id == classId);
      if (idx != -1) {
        final cls = _classes[idx];
        _classes[idx] = cls.copyWith(
          enrolledCount: (cls.enrolledCount - removed.seats).clamp(0, cls.capacity),
        );
      }
    }
    notifyListeners();
    _persist();
  }

  CommunityClass hostClass({
    required String title,
    required String subtitle,
    required String description,
    required ClassCategory category,
    required String neighbourhood,
    required String scheduleDay,
    required String scheduleTime,
    required String duration,
    required String venue,
    required int capacity,
    required String feeLabel,
    required List<AppLanguage> teachingLanguages,
  }) {
    final translations = <AppLanguage, ClassTranslation>{
      AppLanguage.en: ClassTranslation(
        title: title.trim(),
        subtitle: subtitle.trim().isEmpty
            ? 'Hosted by ${_profile.displayName}'
            : subtitle.trim(),
        description: description.trim(),
      ),
    };

    final newClass = CommunityClass(
      id: 'class-user-${DateTime.now().millisecondsSinceEpoch}',
      category: category,
      neighbourhood: neighbourhood,
      instructor: _profile.displayName,
      instructorRole: 'Neighbour Host',
      isVerifiedHost: false,
      scheduleDay: scheduleDay.trim().isEmpty ? 'Saturday' : scheduleDay.trim(),
      scheduleTime: scheduleTime.trim().isEmpty ? '10:00 AM' : scheduleTime.trim(),
      duration: duration.trim().isEmpty ? '60 min' : duration.trim(),
      venue: venue.trim().isEmpty ? '$neighbourhood Hall' : venue.trim(),
      capacity: capacity.clamp(4, 100),
      enrolledCount: 1,
      feeLabel: feeLabel.trim().isEmpty ? 'Free' : feeLabel.trim(),
      teachingLanguages:
          teachingLanguages.isEmpty ? [AppLanguage.en] : teachingLanguages,
      level: 'All Levels',
      accessibilityTags: const ['Community Hosted', 'Beginner Friendly'],
      whatToBring: const ['Notebook & water bottle'],
      translations: translations,
      isUserHosted: true,
    );

    _classes.insert(0, newClass);
    notifyListeners();
    _persist();
    return newClass;
  }

  // Translation History
  TranslationRecord runAndSaveTranslation({
    required String sourceText,
    required AppLanguage targetLanguage,
    AppLanguage? explicitSource,
  }) {
    final result = _translator.translate(
      input: sourceText,
      target: targetLanguage,
      explicitSource: explicitSource,
    );

    final record = TranslationRecord(
      id: 'tr-${DateTime.now().millisecondsSinceEpoch}',
      sourceText: sourceText.trim(),
      translatedText: result.translatedText,
      sourceLanguage: result.detectedSource,
      targetLanguage: targetLanguage,
      qualityLabel: result.qualityLabel,
      extractedFacts: result.extractedFacts,
      createdAt: DateTime.now(),
    );

    _translationHistory.removeWhere(
      (item) =>
          item.sourceText == record.sourceText &&
          item.targetLanguage == record.targetLanguage,
    );
    _translationHistory.insert(0, record);
    if (_translationHistory.length > 20) {
      _translationHistory.removeLast();
    }
    notifyListeners();
    _persist();
    return record;
  }

  void deleteTranslationRecord(String id) {
    _translationHistory.removeWhere((item) => item.id == id);
    notifyListeners();
    _persist();
  }

  void clearTranslationHistory() {
    _translationHistory.clear();
    notifyListeners();
    _persist();
  }

  Future<void> resetDemoData() async {
    await _storage.clearState();
    _notices = buildSeedNotices();
    _classes = buildSeedClasses();
    _bookmarkedNoticeIds
      ..clear()
      ..add('notice-water-01');
    _readNoticeIds.clear();
    _registrations.clear();
    _translationHistory.clear();
    _profile = const UserProfile();
    _selectedNeighbourhoodFilter = Neighbourhoods.all;
    _seedInitialRegistration();
    notifyListeners();
  }

  String _makeSummary(String body) {
    if (body.length <= 120) return body;
    return '${body.substring(0, 117).trimRight()}...';
  }

  String _compactTitle(String text) {
    final singleLine = text.replaceAll('\n', ' ').trim();
    if (singleLine.length <= 72) return singleLine;
    return '${singleLine.substring(0, 69).trimRight()}...';
  }
}
