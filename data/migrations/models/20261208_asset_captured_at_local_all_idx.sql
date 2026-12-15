-- AssetMatcher.capturedAtCandidatesQuery() looks for assets captured near a
-- new file's capture time. Neither of its branches filters on visibility, so
-- the partial Asset_capturedAtLocal_idx cannot serve it, and
-- Asset_captured_at_idx (id, capturedAtLocal) leads with id. Each call
-- scanned every Asset row: 0.4 s on a 598k-asset library, 7,189 calls and 48
-- minutes of sync's main thread in one day. Building this index took 5.2 s
-- on that library.
CREATE INDEX IF NOT EXISTS Asset_capturedAtLocal_all_idx ON Asset (capturedAtLocal);
