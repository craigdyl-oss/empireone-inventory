USE `inventory_db`;
ALTER TABLE `assignments`
  ADD COLUMN IF NOT EXISTS `employee_id` VARCHAR(100) DEFAULT NULL AFTER `assignee_name`,
  ADD COLUMN IF NOT EXISTS `email`       VARCHAR(150) DEFAULT NULL AFTER `employee_id`;
