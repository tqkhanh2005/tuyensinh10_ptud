-- One teaching subject per staff member. Existing staff remain unclassified (NULL).
-- Select the destination database before running. Apply once after migrations 001–019.
ALTER TABLE staff
 ADD COLUMN teaching_subject_code VARCHAR(10) NULL AFTER staff_role,
 ADD CONSTRAINT chk_staff_teaching_subject CHECK (teaching_subject_code IS NULL OR teaching_subject_code IN ('VAN','TOAN','NN'));
