# Intro video: remote settings

The "Living Positively" intro plays once after the login screen (new accounts
and Skip Auth) and from the top of About. Its remote values are Firestore
content in the collection **`IntroVideo`**. Any document name works; one
document is enough.

| Field | Type | Missing or invalid |
|---|---|---|
| `onboardingEnabled` | boolean | `true`: the onboarding step is on |
| `videoIdHebrew` | string, a YouTube ID or link | `jAlcO3xol0c` |
| `videoIdDefault` | string, for every other language | `DudnTRCNONQ` |

**To turn the onboarding step off:** set `onboardingEnabled` to `false`, then
change `version` in `VersionManager`. Installs that already cached the app's
content only download it again when that version changes. About keeps working
with the switch off.

**To replace a video:** set the ID and change `version` in the same way. The
still in About (`assets/images/intro_video_he.jpg`, `intro_video_en.jpg`) is
part of the app, so it changes with the next release.

A person whose step was bypassed doesn't get it later. Each install has one
chance, the first time someone gets past the login screen.
