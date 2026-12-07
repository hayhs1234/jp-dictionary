-- ========================================================
-- Migration V23: Fix malformed part_of_speech values on N5-101 & N5-119
-- ========================================================

SET NAMES utf8mb4;

UPDATE dictionary_senses ds
INNER JOIN dictionary_entries e ON e.id = ds.entry_id
SET ds.part_of_speech = 'exp (Cụm từ chào hỏi)'
WHERE e.source_code = 'CURATED'
  AND e.source_entry_id = 'N5-101'
  AND ds.sense_order = 1;

UPDATE dictionary_senses ds
INNER JOIN dictionary_entries e ON e.id = ds.entry_id
SET ds.part_of_speech = 'n (Danh từ thời gian)'
WHERE e.source_code = 'CURATED'
  AND e.source_entry_id = 'N5-119'
  AND ds.sense_order = 1;

