ALTER TABLE books ADD COLUMN kindle_only INTEGER NOT NULL DEFAULT 0 CHECK (kindle_only IN (0, 1));

UPDATE books SET description = 'Chris and Tina arrive at the Refuge for boot camp, where they meet other Tartarians like themselves. As friendships and rivalries grow, the two begin to see how their pasts might shape their future.', updated_at = CURRENT_TIMESTAMP
WHERE id = 'refuge' AND description = 'Aric and his allies find shelter in a hidden stronghold, but safety comes at a cost. As old enemies close in and buried truths rise to the surface, the fight for freedom becomes more dangerous than ever.';

UPDATE books SET description = 'The next generation of Tartarian royals faces enemies from its past. An act of treason brings tragedy, and the royals must reckon with what it will take to free those still held captive.', updated_at = CURRENT_TIMESTAMP
WHERE id = 'darkness' AND description = 'As the shadows of the past rise, the truth becomes more dangerous than the lies. He was never meant to lead. Now he must. The fight for freedom begins where the light ends.';

UPDATE books SET description = 'The brothers travel to the kingdom their ancestors called home. There they discover a new kind of magic and learn why secrets kept for generations still matter to the people they must trust.', updated_at = CURRENT_TIMESTAMP
WHERE id = 'brotherhood' AND description = 'In a world where ancient power stirs and empires collide, loyalty is the sharpest weapon-and brotherhood is the only thing worth fighting for.';

UPDATE books SET description = 'The Turning draws the Seen and Unseen realms together. As new kings take their thrones, alliances form for the coming war against the Powers of Darkness.', updated_at = CURRENT_TIMESTAMP
WHERE id = 'silver' AND description = 'A long-hidden truth comes to light. As ancient forces awaken, hope becomes the final key to a future worth fighting for.';

-- Leave an empty catalog to the normal seven-book seed.
INSERT INTO books
  (id, slug, number, title, tagline, description, image_url, price_cents, currency,
   active, kindle_only, created_at, updated_at)
SELECT 'turning', 'turning', '6', 'End of a Turning',
       'The Winter Solstice War approaches.',
       'The Red Tartarians face a devastating loss. As the Sixteen Kingdoms rally behind a High King for the first time in a thousand years, followers of the Light in both realms prepare to confront the powers of Darkness.',
       '/images/opt/turning-thumb.jpg', 699, 'usd', 1, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE EXISTS (SELECT 1 FROM books)
UNION ALL
SELECT 'silent-running', 'silent-running', '7', 'Silent Running',
       'More than four years after the Turning.',
       'Zach and Spencer are ready for a sabbatical. Their story is followed by a bonus novel in this edition, The Red Headed Slaves.',
       '/images/opt/silent-running.jpg', 699, 'usd', 1, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE EXISTS (SELECT 1 FROM books)
ON CONFLICT(id) DO NOTHING;

UPDATE site_content SET value = 'Browse the series', updated_at = CURRENT_TIMESTAMP
WHERE key = 'hero.learnMore' AND value = 'Learn More';
