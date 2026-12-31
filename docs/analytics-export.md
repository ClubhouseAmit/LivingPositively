# Monthly usage data export

This guide exports the app's anonymous usage data from Mixpanel to files that
open in Excel. Run it for every month, a few days after the month ends.

**Before you share a file outside the team,** the project leads must confirm
that sharing it fits what users were told in the app's notice.

## Who may run it

People the project leads approved, using a Mixpanel service account for this
project. Ask the owner of the Mixpanel project for its username and secret, the
project ID, and the region where the data is stored. The service account needs
permission to export data.

Never put the credentials or the exported files in the repository, a chat or a
ticket. Git ignores the default folder and file names, but keep the files in the
team's approved storage and delete your local copies when you are done.

## Steps

You need this repository and the Flutter version from the
[deployment guide](deployment-guide.md#3-validate-the-selected-revision).

1. Open a Bash terminal in the repository folder and run `flutter pub get`.
2. Set the credentials for this terminal only. The secret isn't shown while you
   type it:

   ```bash
   export MIXPANEL_PROJECT_ID='the project ID'
   export MIXPANEL_REGION='us'   # us, eu or in
   export MIXPANEL_SERVICE_ACCOUNT_USERNAME='the username'
   read -rs MIXPANEL_SERVICE_ACCOUNT_SECRET && export MIXPANEL_SERVICE_ACCOUNT_SECRET
   ```

3. Run the export with the first and last day you want. Both are included:

   ```bash
   dart run scripts/export_analytics.dart 2026-12-01 2026-12-31
   ```

4. Read what the command prints: the files, how many events each has, and the
   properties it left out.
5. Open the files from the `analytics-export` folder in Excel. To use another
   folder, add it at the end of the command.
6. Close the terminal, so the credentials are gone.

There is one file per calendar month, such as
`usage_2026-12-01_2026-12-31.csv`. Running the same dates again replaces it.

The last day must be over, in UTC. Phones that were offline send their events
later, so waiting a few days gives a more complete file.

## If it fails

The command says what went wrong and leaves no file that looks complete.

| Message | What to do |
| --- | --- |
| "... must be set in the environment" | Set that variable in the same terminal |
| "Mixpanel rejected the credentials" | Check the username, secret, project ID, region and the account's role |
| "Mixpanel limits how often data can be exported" | Wait an hour. Mixpanel allows 60 exports an hour |
| "the connection to Mixpanel failed or was cut off" | Check the network and run it again |
| "the data may be incomplete" | Run it again |
| "the end date must be over" | Export up to yesterday, or wait |
| "could not write ..." | Check the free space, close the file in Excel and run the whole export again |

## Columns

| Column | Meaning |
| --- | --- |
| `time_utc` | When it happened, in UTC. Israel is 2 hours ahead in winter and 3 in summer |
| `event` | What happened, see below |
| `install_id` | A random ID for one installation. It isn't linked to a person or an account |
| `platform` | Android or iOS |
| `app_version` | The version of the app |
| `country` | Two-letter country code that Mixpanel estimates from the network |
| `property: ...` | Details of the event. Empty when the event doesn't have that detail |

The ID stays the same when a person signs in or out. Reinstalling the app,
resetting its data or deleting the account starts a new one, so one person can
have several IDs, and people who share a phone share an ID.

City, region and device model are left out on purpose. They aren't needed, and
together with an ID they make a person easier to recognize.

## Events

| Event | Meaning | Details |
| --- | --- | --- |
| `Session started`, `Session Ended` | The app came to the foreground, or went to the background or closed | `duration_seconds` on the end |
| `Page opened`, `Page closed` | A visit to a main page | `page`, and `duration_seconds` on the close |
| `Viewed ...` | Older page events. They miss some visits | |
| `Item added to ...` | An item was added. Its text is never sent | |
| `Plan edited` | A section of the Personal Plan was saved | `page`, the section |
| `Plan shared`, `Plan downloaded ...`, `Text shared` | The plan or a text was shared or saved | |
| `Photo Added`, `Photo downloaded`, `Photo looked at` | Use of the photo page. The photos are never sent | `Source`, camera or gallery |
| `Video paused`, `Video unpaused` | Use of the app's videos | `title`, `url` |
| `Inspirational Quotes Refreshed` | Another of the app's quotes was asked for | `Old Quote`, `New Quote` |
| `Google sign-in outcome` | How signing in with Google went | `outcome`, `stage`, `duration_ms`, `error_code`, `platform` |

`page` on the page events is one of `home`, `personal_plan`,
`gratitude_journal`, `qualities_list`, `sos`, `about`, `reminders`, `feel_good`,
`wellness_tools`, `mood_tracker`, `breathing` and `settings`.

The complete list is in
[`approved_events.dart`](../lib/features/usage_analytics/data/approved_events.dart).
The export leaves out every property that isn't on it and prints its name. If
you see a name you don't recognize, ask the developers before sharing the file.

## Visits and time per page

1. In Excel, select all the data and choose **Insert > PivotTable**.
2. Put `platform` in Columns and `property: page` in Rows.
3. For the number of visits, filter `event` to `Page opened` and count `event`.
4. For the total time, filter `event` to `Page closed` and sum
   `property: duration_seconds`.

## Known limits

- **`Page opened` is the complete count of visits.** The older `Viewed ...`
  events are still sent as before, but only from some of the places that open a
  page.
- **Some visits have no `Page closed`.** When the phone's system closes the app
  while a page is open, the time of that visit is unknown. Count visits with
  `Page opened`.
- **Screens inside a page count as that page.** A video counts as
  `wellness_tools`, and the plan editor as `personal_plan`. First-use and sign-in
  screens that follow Settings count as `settings`.
- **A visit can start under one ID and end under another** when a person resets
  their data or deletes their account during it.
- **Older versions of the app** counted too many sessions, with too short a
  duration, and didn't send page events. Use `app_version` to separate them.
- **iPhone data can be missing** for versions released before the Mixpanel token
  was added to the iPhone release.
- **Events can arrive late.** A phone that was offline sends its events when it is
  online again, so a later export of the same month can have a few more.
- **Large files.** Excel shows 1,048,576 rows. The command warns when a month has
  more.

### Times

Mixpanel stores times in UTC for projects created since 2023. For older projects
it may use the project's own timezone. The command can't tell which kind it is,
but it compares the times with the moment Mixpanel received the events, and warns
when "the times do not look like UTC". If you see that warning, the times and the
first and last hours of the range are shifted. Ask the developers before you
share the files.
