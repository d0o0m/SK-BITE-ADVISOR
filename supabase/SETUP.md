# Supabase setup for SK Bite Advisor

This is a one-time setup, about 15 minutes. It creates the free online
database that will hold everyone's catches, podiums and contests. Nothing in
the app uses it yet. The app starts using it in the next phases.

Supabase's menus get renamed now and then. If a label below doesn't match
exactly, look for the closest one.

## 1. Create the account and project
1. Go to supabase.com and sign up. Signing in with your GitHub account is the
   easiest.
2. If asked to **create an organization** first, do so (it's just a folder for
   projects): any name, type **Personal**, plan **Free**.
3. Click **New project**.
   - **Name:** `sk-bite-advisor`
   - **Database password:** let it generate one and save it in your password
     manager. You won't need it for the app. **Never** share it or paste it
     into chat or the repo.
   - **Region:** Canada (Central) if it's offered, otherwise the closest US
     region.
   - **Plan:** Free.
   - **Data access:** keep **Enable Data API** on, leave **Grant API access to
     new tables automatically** off, and turn **Enable RLS on new tables
     automatically** on.
   - Skip **Connect GitHub**.
4. Wait a minute or two while it sets up.

## 2. Create the tables and security rules
1. Optional: if you want a display name other than **Kirk**, open
   `supabase/schema.sql` and change `'Kirk'` in the last few lines first.
2. In Supabase, open **SQL Editor** → **New query**.
3. Paste the **entire** contents of `supabase/schema.sql` and click **Run**.
4. Supabase may warn about "destructive operations". That's expected: the
   script removes old copies of its own security rules before recreating
   them, and never deletes tables or data. Click **Run query**.
5. You should see "Success. No rows returned". Running it again later is
   safe: it won't duplicate anything.

## 3. Turn on anonymous sign-in
The app signs each phone in quietly, with no email or phone number, and then
asks for name + PIN.
1. Open **Authentication** → **Sign In / Providers** (sometimes just
   **Providers**).
2. Turn on **Allow anonymous sign-ins** and save.

No email settings are needed: the app never sends email.

## 4. Send me the two public values
Open **Project Settings** → **API** (or **API Keys**) and copy:
- the **Project URL** (looks like `https://abcdefgh.supabase.co`)
- the **publishable** key (older projects call it the **anon public** key)

These two are designed to be public. The security rules from step 2 are
what protect the data. **Do not** copy the `service_role` / **secret** key.
That one must never leave the Supabase dashboard.

## 5. When the sign-in phase goes live
Open the app → Trophies → tap **Kirk** → choose your 4-digit PIN. Do this
right away, before sharing the app link, so nobody else can claim your
organizer name. Then add your family and friends from the Anglers box.

## Everyday admin (all in the app, once phase 2 is live)
- **Add someone:** Anglers box → type their name → Add. Tell them to open
  the app, tap their name and pick a PIN.
- **Forgotten PIN:** Anglers box → Reset PIN. They pick a new one next time.
  Their catches are kept.
- **Remove someone:** Anglers box → Remove. They can't sign in, and they
  drop off leaderboards. Their catches are kept, and adding the same name
  again brings them back.
- **5 wrong PINs** lock a name for 15 minutes, which stops guessing.
- **End a contest early:** Contests (Organizer) box → **End today** next to a
  running contest. Catches logged today still count; after midnight
  (Saskatchewan time) the results are final and the champions are set.
  **Delete** removes a contest and its leaderboard; nobody's catches are
  deleted.

## Adding tallies (Log a Tally), Dec 2026
"Log a Tally" needs a new table (`tallies`) in your Supabase project. Do this
**before** merging the app change, or saving a tally will fail:

1. Supabase dashboard → your project → **SQL Editor** → **New query**.
2. Paste the **entire, current** `supabase/schema.sql` (from the Log a Tally
   pull request) and click **Run**. Accept the "destructive operations"
   warning as in step 2 above: it only recreates its own security rules.
3. You should see "Success. No rows returned". Catches, contests, anglers
   and PINs are untouched.
4. Check: **Table Editor** now lists `tallies` (empty).

## Skunked days (tally with no fish), Dec 2026
A tally can now be a day fished with no fish (`counts` = `{}`). The database
rule needs one small update. Do this **before** merging the app change (if
you merge first, a skunked tally just waits on the phone with ⏳ until this
is run; nothing is lost):

1. Supabase dashboard → your project → **SQL Editor** → **New query**.
2. Paste this and click **Run**:
   ```sql
   create or replace function public.valid_tally_counts(c jsonb) returns boolean
   language plpgsql immutable set search_path = public as $$
   declare e record; n int := 0;
   begin
     if c is null or jsonb_typeof(c) <> 'object' then return false; end if;
     for e in select * from jsonb_each(c) loop
       n := n + 1;
       if e.key not in ('Walleye','Northern Pike','Yellow Perch','Lake Trout','Lake Whitefish',
                        'Burbot','Arctic Grayling','Brook Trout','Brown Trout','Rainbow Trout',
                        'Sauger','Splake','Lake Sturgeon','Channel Catfish','Cutthroat Trout',
                        'Tiger Trout','Largemouth Bass','Common Carp')
          or jsonb_typeof(e.value) <> 'number'
          or (e.value)::numeric <> trunc((e.value)::numeric)
          or (e.value)::numeric < 1 or (e.value)::numeric > 999 then
         return false;
       end if;
     end loop;
     return n between 0 and 18;   -- {} = a skunked day (fished, no fish)
   end $$;
   ```
3. You should see "Success. No rows returned". Nothing else changes: the
   other checks (only the 18 species, whole numbers 1–999) and every
   security rule stay as they were.

## Starting fresh: clearing test catches before you share the app
This deletes **every catch and photo for everyone** and can't be undone.
Angler names, PINs and the group are kept, so nobody has to sign in again.

1. **Empty the phones' waiting lists first.** Anyone who logged test catches
   with no signal should open the app once with signal, so nothing uploads
   after the reset.
2. **Delete the catches:** Supabase dashboard → your project → **SQL
   Editor** → **New query** → paste this and click **Run**:
   ```sql
   delete from public.catches;
   ```
   It says how many rows were deleted. To also remove the test contests
   (or do it one by one with Delete in the app):
   ```sql
   delete from public.contests;
   ```
   To also clear test tallies (Log a Tally day counts):
   ```sql
   delete from public.tallies;
   ```
3. **Delete the photos:** **Storage** → **catch-photos** → tick the folder
   (one per group) → **Delete**. Use the Storage screen, not SQL: deleting
   photo records with SQL leaves the actual photo files behind.
4. Open the app and refresh: podiums and leaderboards are now empty. Then
   start the real season (Contests (Organizer) → **Start <year> Season**).

## How the protection works (plain language)
- Before signing in, the app can only see the list of names.
- After signing in with name + PIN, people can see the group's catches,
  photos, GPS, contests and tallies, but can only add, edit or delete their
  **own** catches, photos and tallies. The database itself enforces this, not just the app.
- Only the organizer can add/remove people, reset PINs, run contests, and
  hide (never edit or delete) a catch.
- PINs are stored scrambled (bcrypt hash) and can't be read back by anyone,
  including through the app.
- Accepted limits for a trusted group: someone could claim a name before its
  owner does (you can reset it), and a very patient person who knows a name
  could keep guessing PINs at 5 tries per 15 minutes.

## Free plan notes
- Free projects pause after about a week without any use. The GitHub
  workflow `.github/workflows/supabase-keepalive.yml` ("Supabase keep-awake")
  prevents that: every 3 days it asks Supabase for the angler name list
  using the public key that is already in `index.html`. Nothing to set up.
  - **Run it by hand:** GitHub repo → **Actions** → **Supabase keep-awake** →
    **Run workflow**. A green tick means Supabase answered.
  - **If it fails** (red cross), GitHub emails you. Open the Supabase
    dashboard; if the project is paused, click **Restore**. Data is kept.
  - GitHub switches off scheduled workflows in public repos after 60 days
    with no commits. It emails you first. To turn it back on: **Actions** →
    **Supabase keep-awake** → **Enable workflow**.
- **Second pinger: cron-job.org (set up December 2026).** A free cron-job.org
  job makes the same request once a day. It doesn't depend on GitHub, so
  Supabase stays awake even if the GitHub job gets switched off. To set it
  up again (new account, or if it's ever deleted):
  1. Sign in at cron-job.org → **Create cronjob**.
  2. Tap **Import from cURL** and paste:
     ```bash
     curl -X POST "https://awfvpsvvgvrtecbzlrlh.supabase.co/rest/v1/rpc/list_anglers" -H "apikey: sb_publishable_HgSzzlLkFAnbvs5wMqQXKg_SiDQ1KHz" -H "Content-Type: application/json" -d "{}"
     ```
  3. **Common** tab: give it a title (e.g. "SK BITE POST") and set the
     schedule to **Every day at 9 : 00**. The import can reset the schedule,
     so check it.
  4. **Advanced** tab: check method **POST**, the headers `apikey` (ends in
     `…SiDQ1KHz`) and `Content-Type: application/json`, body `{}`, time zone
     America/Regina.
  5. **Notifications** tab: turn on emails when the job fails and when it's
     disabled (cron-job.org switches off a job that keeps failing).
  6. **Test run** should show **200 OK** with the angler names. Then
     **Create**.

  Only ever use the public `sb_publishable_…` key here, never the secret /
  service_role key. If cron-job.org emails a failure, open the Supabase
  dashboard; if the project is paused, click **Restore**.
- Supabase recommends a CAPTCHA for anonymous sign-ins on public sites. For a
  small trusted group we're skipping it; it can be added later if needed.
- Check **Authentication** → **Rate Limits** if many people sign in from the
  same place (for example a shared Wi-Fi at a fishing derby). Anonymous
  sign-ins are limited per hour per internet address.

## Re-running the security tests (for developers)
The tests in `supabase/tests/` run against a local PostgreSQL database, never
against Supabase:

```bash
createdb sktest
psql -d sktest -f supabase/tests/local-supabase-stub.sql -f supabase/schema.sql
psql -d sktest -f supabase/tests/security-tests.sql
```

Each line of output names a check and its result. Look for "permission
denied" or "row-level security" where access should be refused, and for
`not_organizer` on admin actions by non-organizers.
