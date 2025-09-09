-- Insert 10 moderators
INSERT INTO users (name, email, password_hash, role) VALUES
('John Moderator', 'john.moderator@helpdesk.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'moderator'),
('Jane Moderator', 'jane.moderator@helpdesk.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'moderator'),
('Bob Moderator', 'bob.moderator@helpdesk.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'moderator');

-- Insert some normal users
INSERT INTO users (name, email, password_hash, role) VALUES
('Normal User 1', 'user1@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'normal'),
('Normal User 2', 'user2@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'normal'),
('Normal User 3', 'user3@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'normal');

-- Insert sample tickets
-- Users 4-6 are normal users (created_by), Users 1-3 are moderators (assignee_id)
INSERT INTO tickets (title, body, status, priority, created_by, assignee_id) VALUES
('Website not loading', 'The main website is not loading properly. Getting 500 error.', 'open', 'high', 4, NULL),
('Login issues', 'Users are reporting they cannot log in to their accounts.', 'in_progress', 'high', 5, 1),
('Database connection slow', 'Database queries are taking too long to execute.', 'open', 'normal', 6, NULL),
('Email notifications not working', 'Users are not receiving email notifications for ticket updates.', 'resolved', 'normal', 4, 2),
('Mobile app crashes', 'The mobile application crashes when opening the dashboard.', 'open', 'high', 5, NULL),
('Password reset not working', 'Password reset functionality is broken.', 'in_progress', 'normal', 6, 3),
('File upload issues', 'Users cannot upload files larger than 1MB.', 'open', 'low', 4, NULL),
('Search functionality broken', 'The search feature is not returning relevant results.', 'closed', 'normal', 5, 1),
('API rate limiting too strict', 'API rate limits are too restrictive for normal usage.', 'open', 'normal', 6, NULL),
('Dashboard not updating', 'The dashboard is not showing real-time updates.', 'in_progress', 'high', 4, 2),
('SSL certificate expired', 'The SSL certificate has expired and needs renewal.', 'open', 'high', 5, NULL),
('User profile images not displaying', 'Profile images are not showing up in user profiles.', 'resolved', 'low', 6, 3),
('Backup system failing', 'Automated backups are failing consistently.', 'open', 'high', 4, NULL),
('Performance issues on homepage', 'The homepage is loading very slowly.', 'in_progress', 'normal', 5, 1),
('Two-factor authentication not working', '2FA is not working for some users.', 'open', 'normal', 6, NULL),
('Database backup corrupted', 'Last night backup appears to be corrupted.', 'open', 'high', 4, NULL),
('User permissions not working', 'Some users have incorrect permissions assigned.', 'resolved', 'normal', 5, 2),
('Email templates broken', 'Email templates are not rendering correctly.', 'open', 'low', 6, NULL),
('API documentation outdated', 'API documentation is missing recent endpoints.', 'open', 'low', 4, NULL),
('Session timeout too short', 'User sessions are expiring too quickly.', 'in_progress', 'normal', 5, 3),
('File storage quota exceeded', 'File storage has reached its limit.', 'open', 'high', 6, NULL),
('Third-party integration failing', 'Integration with external service is not working.', 'open', 'normal', 4, NULL),
('User interface not responsive', 'UI is not responsive on mobile devices.', 'resolved', 'normal', 5, 1),
('Database migration failed', 'Last database migration failed and needs to be rolled back.', 'open', 'high', 6, NULL),
('Email delivery issues', 'Emails are not being delivered to some domains.', 'in_progress', 'normal', 4, 2),
('Cache not clearing', 'Application cache is not clearing properly.', 'open', 'low', 5, NULL),
('User registration broken', 'New user registration is not working.', 'open', 'high', 6, NULL),
('Report generation slow', 'Generating reports takes too long.', 'resolved', 'normal', 4, 3),
('Security vulnerability found', 'Security scan found potential vulnerability.', 'open', 'high', 5, NULL),
('Data export not working', 'Users cannot export their data.', 'in_progress', 'normal', 6, 1);

-- Insert sample comments
-- Comments from moderators (1-3) and normal users (4-6)
INSERT INTO ticket_comments (ticket_id, user_id, body) VALUES
(1, 1, 'I have started investigating this issue. Checking server logs now.'),
(1, 4, 'Thank you for looking into this. The issue started around 2 PM today.'),
(2, 1, 'Found the issue - there is a problem with the authentication service. Working on a fix.'),
(2, 5, 'Great! Let me know if you need any additional information.'),
(3, 2, 'I will look into the database performance issues. This might be related to missing indexes.'),
(4, 2, 'Fixed the email notification system. All users should now receive notifications properly.'),
(4, 4, 'Confirmed! Email notifications are working again. Thank you!'),
(5, 3, 'Investigating the mobile app crash. This appears to be related to memory management.'),
(6, 3, 'Working on the password reset functionality. Found the issue in the email service.'),
(7, 1, 'Looking into file upload restrictions. This might be a server configuration issue.'),
(8, 1, 'Search functionality has been completely rewritten and is now working properly.'),
(9, 2, 'I will review the API rate limiting configuration and adjust as needed.'),
(10, 2, 'Dashboard real-time updates are being implemented. Should be ready by tomorrow.'),
(11, 3, 'SSL certificate has been renewed and is now active.'),
(12, 3, 'Profile image display issue has been resolved. All images should now show correctly.'),
(13, 1, 'Backup system has been fixed. All backups are now running successfully.'),
(14, 1, 'Homepage performance has been optimized. Loading times should be much better now.'),
(15, 2, '2FA system has been updated and should now work for all users.'),
(16, 2, 'Database backup issue has been resolved. New backup system is in place.'),
(17, 2, 'User permissions have been corrected. All users now have appropriate access levels.'),
(18, 3, 'Email templates have been fixed and are now rendering correctly.'),
(19, 3, 'API documentation has been updated with all recent endpoints.'),
(20, 3, 'Session timeout has been adjusted to a more reasonable duration.'),
(21, 1, 'File storage quota has been increased. Users should now have more space available.'),
(22, 1, 'Third-party integration has been fixed and is now working properly.'),
(23, 1, 'Mobile responsiveness has been improved across all pages.'),
(24, 2, 'Database migration has been rolled back successfully.'),
(25, 2, 'Email delivery issues have been resolved. All emails should now be delivered properly.'),
(26, 3, 'Cache clearing mechanism has been fixed.'),
(27, 3, 'User registration system has been restored and is working normally.'),
(28, 3, 'Report generation has been optimized and is now much faster.'),
(29, 1, 'Security vulnerability has been patched. System is now secure.'),
(30, 1, 'Data export functionality has been restored. Users can now export their data again.');
