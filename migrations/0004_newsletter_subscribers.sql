CREATE TABLE newsletter_subscribers (
  email TEXT NOT NULL PRIMARY KEY COLLATE NOCASE,
  subscribed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

UPDATE site_content SET value = 'Newsletter', updated_at = CURRENT_TIMESTAMP
WHERE key = 'footer.extras' AND value = 'Extras';
