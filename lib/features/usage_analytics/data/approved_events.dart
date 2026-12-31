/// Every event the app may send, with the properties it may have.
///
/// A test compares this list with the code, and the monthly export leaves out
/// anything that isn't on it. Before adding an entry, check that it can't
/// contain anything about a person: no names, emails, account IDs, phone
/// numbers, contacts, location, notification tokens, photos, text a person
/// typed, mood, emotions, activities or breathing stress ratings.
///
/// Free of Flutter imports, so that `scripts/export_analytics.dart` can use it.
const Map<String, Set<String>> approvedAnalyticsEvents = <String, Set<String>>{
  'Session started': <String>{},
  'Session Ended': <String>{'duration_seconds'},
  'Page opened': <String>{'page'},
  'Page closed': <String>{'page', 'duration_seconds'},
  'Viewed full Personal Plan': <String>{},
  'Viewed full Qualities List': <String>{},
  'Viewed full Gratitude Journal': <String>{},
  'Viewed Mood Medicine Insights': <String>{},
  'Viewed Feel Good Page': <String>{},
  'Item added to Gratitude Journal': <String>{},
  'Item added to Qualities List': <String>{},
  // The page is one of the app's own plan sections, never a personal one.
  'Plan edited': <String>{'page'},
  'Plan shared': <String>{},
  'Plan downloaded Android': <String>{},
  'Plan downloaded Web': <String>{},
  'Text shared': <String>{},
  // The app's own quotes.
  'Inspirational Quotes Refreshed': <String>{'Old Quote', 'New Quote'},
  'Photo Added': <String>{'Source'},
  'Photo downloaded': <String>{},
  'Photo looked at': <String>{},
  // The app's own videos.
  'Video paused': <String>{'title', 'url'},
  'Video unpaused': <String>{'title', 'url'},
  'Google sign-in outcome': <String>{
    'outcome',
    'platform',
    'stage',
    'duration_ms',
    'error_code',
  },
};
