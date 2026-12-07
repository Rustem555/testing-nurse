# Independent setup
1. Install Flutter stable (CI targets 3.32.8), Git and a supported browser.
2. Create a **new** Supabase project; run only the migration in this repository in its SQL editor. Never use production credentials or records.
3. Enable email authentication. For disposable local testing only, configure confirmation behavior to permit an immediate session on signup. Production deployments must implement verified signup and supply privacy notices.
4. Run `flutter pub get`, then `flutter run -d chrome --dart-define=SUPABASE_URL=https://YOUR-PROJECT.supabase.co --dart-define=SUPABASE_ANON_KEY=YOUR_PUBLIC_ANON_KEY`.
5. Sign up with a synthetic test account. Select a course and answer the arithmetic questions.
6. Run `flutter analyze`, `flutter test`, and `flutter build web` with the same defines.

The migration is a first-pass schema inferred from client models, not a production export. Account deletion requires an independently implemented authenticated delete-user Edge Function; the original server function is not in this repository. Never expose service-role credentials to clients. Do not deploy to real users until setup, authorization and deletion are verified.
