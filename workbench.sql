-- Find a broken reference
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.tents (id TEXT PRIMARY KEY, site TEXT, parent_site TEXT);

INSERT INTO unishop.tents VALUES ('A', 'Hill', NULL), ('B', 'River', 'Hill'), ('C', 'Dune', 'Wood');

SELECT site, parent_site
FROM unishop.tents
ORDER BY site;

SELECT a.site, a.parent_site
FROM unishop.tents a
JOIN unishop.tents b ON a.parent_site = b.site;
