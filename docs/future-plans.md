# Future plans

Ideas parked for after the closed-testing period. None of these are required
for launch; add them once the app is stable in production.

## TMDB detail page — unused API fields

The detail endpoint already appends 12 resources; these response fields are
parsed-or-available but not surfaced yet:

- `networks` — TV channel/network (NBC, HBO, ...). Show on TV detail pages.
- `last_air_date` — "Son bölüm" date for ongoing series.
- `next_episode_to_air` — "Yeni bölüm yakında" card; fits the release-calendar
  feature nicely.
- `number_of_seasons` / `number_of_episodes` — series stats row.
- `spoken_languages` — original/dubbed language list.
- `in_production` — "still in production" badge.

Suggested first slice: `last_air_date` + `next_episode_to_air` + `networks`
(low risk, high perceived value for series fans).

## OyunRadar — RAWG detail page

- `parents` shelf — show the base game when viewing a DLC/expansion
  (`parents_count` is already parsed; the subresource exists on the proxy).
