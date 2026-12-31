-- Each asset's title and caption, read from its files' metadata at import and
-- on every re-sync or retag (see AssetText.ts). NULL means no file carries one.
--
-- Structural only: existing libraries fill these through the
-- `searchDataRefresh` Operation, which flags every shown asset to be re-read.
ALTER TABLE Asset
ADD COLUMN title TEXT;

ALTER TABLE Asset
ADD COLUMN description TEXT;
