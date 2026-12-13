# Zebra

A daily medical trivia game where the rarest correct answer wins.

## Put it online (free, about 10 minutes)

1. Create a GitHub account if you don't have one, then make a new **public** repository called `zebra`.
2. Upload `index.html`, `config.js`, `setup.sql` and this README (Add file > Upload files > Commit).
3. In the repo go to **Settings > Pages**, set Source to "Deploy from a branch", branch `main`, folder `/ (root)`, and save.
4. After a minute your game is live at `https://YOUR-USERNAME.github.io/zebra/`.

At this point it works, but every player's rarity comes from the built-in estimates only.

## Turn on shared rarity and the leaderboard

1. Sign up at supabase.com and create a new project (free tier).
2. Open **SQL Editor**, paste everything in `setup.sql`, and click **Run**.
3. Open **Project Settings > API**. Copy the **Project URL** and the **anon public** key.
4. Paste them into `config.js` on GitHub (click the file > pencil icon > Commit).

The anon key is meant to be public, so it is safe in `config.js`. Never paste the `service_role` key anywhere in this project.

## Editing prompts

Prompts live in the `P` list near the top of the script in `index.html`. Each answer is
`[weight, 'Display name|alias|alias']`. Weight 5 = very common answer, 1 = rare. Players' real answers
take over from the weights as more people play.

## Good to know

- Each browser gets an anonymous player id, so clearing browser data lets someone replay a day.
- Anyone could submit fake scores through the API. That's fine for a class game; add Supabase Auth before charging money.
- Supabase pauses free projects after a week with no activity. Open the dashboard to wake it.
