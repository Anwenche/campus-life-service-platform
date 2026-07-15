-- Password encryption support for the employee table.
-- BCrypt hashes are usually 60 characters long. The current varchar(255) column is already safe.
-- Keep this SQL as an explicit course-note migration for teachers to inspect.

ALTER TABLE employee
  MODIFY password varchar(255) NOT NULL COMMENT 'BCrypt password hash';

-- username must be unique because login now queries by username first, then verifies BCrypt password in Java.
-- The original csi_employee.sql already contains a UNIQUE INDEX on username.
