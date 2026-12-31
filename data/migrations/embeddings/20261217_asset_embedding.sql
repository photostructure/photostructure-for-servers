-- One stored image embedding per asset, for natural-language search.
-- See src/library/embedding/AssetEmbedding.ts.
--
-- This database is separate from the models database (decision 47), so
-- assetId can't reference Asset: AssetDao deletes an asset's row with the
-- asset, and the indexing pass sweeps rows whose asset is gone.
--
-- modelVersion names the image model, its input contract and the int8 scale
-- the vector was encoded with. inputKey hashes the preview source the vector
-- was computed from (see embeddingInputKey()). A row whose modelVersion or
-- inputKey differs from the current one is stale and gets re-indexed.
--
-- embedding holds 768 int8 values (EmbeddingCodec). NULL records a
-- deterministic failure for this modelVersion and inputKey, which is not
-- retried until either changes.
--
-- writeSeq is EmbeddingWriteSeq.writeSeq as this row's last write left it.
--
-- A plain table, not a sqlite-vec virtual table: the search service ranks a
-- snapshot of these rows.
CREATE TABLE AssetEmbedding (
  assetId INTEGER NOT NULL PRIMARY KEY,
  modelVersion TEXT NOT NULL,
  inputKey TEXT NOT NULL,
  embedding BLOB,
  writeSeq INTEGER NOT NULL
) STRICT;

-- One row. Every write or delete of AssetEmbedding rows increments writeSeq
-- in its own transaction, so a snapshot that records the writeSeq it was read
-- at is current while writeSeq still has that value, and a row whose writeSeq
-- is newer was written after the snapshot.
CREATE TABLE EmbeddingWriteSeq (
  id INTEGER NOT NULL PRIMARY KEY CHECK (id = 1),
  writeSeq INTEGER NOT NULL
) STRICT;

INSERT INTO EmbeddingWriteSeq (id, writeSeq) VALUES (1, 0);
