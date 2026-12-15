-- Album properties that no photo's file can hold (_p1/20260403-albums.md,
-- 3D-13): today the cover an Editor picked. Membership stays in the photos'
-- files and their AssetTag rows; see src/library/model/Album.ts for why this
-- is a table keyed by tagId and not columns on Tag.
--
-- Deleting the cover's asset row clears coverAssetId: SQLite reuses the
-- largest deleted rowid, so a kept id could name the next photo added to the
-- album. Its index lets that ON DELETE action find the row without scanning
-- Album. Deleting the album's Tag row deletes this row.
CREATE TABLE Album (
  id INTEGER NOT NULL PRIMARY KEY,
  tagId INTEGER NOT NULL REFERENCES Tag (id) ON DELETE CASCADE,
  coverAssetId INTEGER REFERENCES Asset (id) ON DELETE SET NULL,
  createdAt INTEGER NOT NULL,
  updatedAt INTEGER NOT NULL
) STRICT;

CREATE UNIQUE INDEX Album_tagId_udx ON Album (tagId);

CREATE INDEX Album_coverAssetId_idx ON Album (coverAssetId);
