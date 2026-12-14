-- A tool of a place: what it models and how to ask it (a row of that place and id is replaced). The row keeps only
-- the outline - the things the tool models and the relations between them, and the way to ask it - and points at
-- the tool for the rest, so an instruction never copies a tool's specifics: a session asks tad q tools, then the tool.
-- --project   string        the place: lab-tools, device-template, docs, with or without its linux-phone-oco/ prefix;
--                           a repository outside linux-phone-oco by its owner/name: grenudi/rust-ide-one
-- --id        string        the tool's name as its command or package is called: osfact, lpoco-health
-- --models    string        the things it models and the relations between them, in the words of its own types
-- --ask       string        how to ask it: a library module, a command with structured output (its flag), a query
-- --owner     string        the role that keeps it: builder, orchestration, a lane's coordinator
-- --about     string?       what the tool is, in a line, and where it lives
SELECT
  CASE
    WHEN regexp_matches($models, '^\s*$') THEN error(
      'models names what the tool models (the things and the relations between them): give --models'
    )
  END;

SELECT
  CASE
    WHEN regexp_matches($ask, '^\s*$') THEN error(
      'ask names how to ask the tool (a library module, a command with structured output, a query): give --ask'
    )
  END;

SELECT
  CASE
    WHEN regexp_matches($owner, '^\s*$') THEN error(
      'owner names the role that keeps the tool: give --owner'
    )
  END;

DELETE FROM tools
WHERE
  project = CASE
    WHEN $project LIKE '%/%' THEN $project
    ELSE 'linux-phone-oco/'
    || $project
  END
  AND id = $id;

INSERT INTO
  tools (project, id, models, ask, owner, about)
VALUES
  (
    CASE
      WHEN $project LIKE '%/%' THEN $project
      ELSE 'linux-phone-oco/'
      || $project
    END,
    $id,
    $models,
    $ask,
    $owner,
    $about
  );
