-- Migration: add email and contact_number to users table
ALTER TABLE `users`
  ADD COLUMN `email`          VARCHAR(191) NULL DEFAULT NULL AFTER `role`,
  ADD COLUMN `contact_number` VARCHAR(30)  NULL DEFAULT NULL AFTER `email`;
