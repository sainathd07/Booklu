INSERT INTO home_sections (title, type, order_index, is_active)
SELECT 'Booklu Promotions', 'manual_promotion', COALESCE(MAX(order_index), 0) + 1, true
FROM home_sections
WHERE NOT EXISTS (
  SELECT 1 FROM home_sections WHERE type = 'manual_promotion'
);
