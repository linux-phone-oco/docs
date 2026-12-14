-- The tools: one row per tool of a place - what it models and how to ask it, who keeps it. Ask the tool by its
-- row's ask; a tool with no row is a gap to record (ikb tool).
-- --project  string?  the place, with or without its linux-phone-oco/ prefix, or an outside repository's owner/name (all when not given)
SELECT
  project,
  id,
  models,
  ask,
  owner,
  coalesce(about, '') AS about
FROM
  tools
WHERE
  $project IS NULL
  OR project = CASE
    WHEN $project LIKE '%/%' THEN $project
    ELSE 'linux-phone-oco/'
    || $project
  END
ORDER BY
  project,
  id;
