# Independent setup
1. Install Flutter stable (CI targets 3.35.7), Git and a supported browser.
2. Create a **new** Supabase project; run only the migration in this repository in its SQL editor. Never use production credentials or records.
3. Enable email authentication. For disposable local testing only, configure confirmation behavior to permit an immediate session on signup. Production deployments must implement verified signup and supply privacy notices.
4. Run `flutter pub get`, then `flutter run -d chrome --dart-define=SUPABASE_URL=https://YOUR-PROJECT.supabase.co --dart-define=SUPABASE_ANON_KEY=YOUR_PUBLIC_ANON_KEY`.
5. Sign up with a synthetic test account. Select a course and answer the arithmetic questions.
6. Run `flutter analyze`, `flutter test`, and `flutter build web` with the same defines.

The migration is a first-pass schema inferred from client models, not a production export. Deploy the included authenticated delete-user Edge Function to the isolated project using `supabase functions deploy delete-user --project-ref YOUR-DEMO-PROJECT-REF`. The function verifies the caller token and deletes only that account. Verify it with disposable accounts before use. Set administrator role only in server-controlled auth app metadata. Never expose service-role credentials to clients. Do not deploy to real users until setup, authorization and deletion are verified.

CI also checks the migration and anonymous/authenticated profile isolation on disposable PostgreSQL. This emulates Auth claims; it is not an end-to-end Supabase Auth or Edge Function test.
