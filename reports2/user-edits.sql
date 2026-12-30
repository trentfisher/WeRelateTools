-- how many edits has each user made and when was their first edit?
SELECT user.user_name,
       COUNT(*) AS edit_count,
       COUNT(DISTINCT rev_page) as edit_pages,
       MIN(rev_timestamp) AS first_edit,
       MAX(rev_timestamp) AS last_edit,
       DATEDIFF(
           STR_TO_DATE(MAX(rev_timestamp), '%Y%m%d%H%i%s'),
           STR_TO_DATE(MIN(rev_timestamp), '%Y%m%d%H%i%s')
       ) AS days_edit,
       COUNT(*) / DATEDIFF(
           STR_TO_DATE(MAX(rev_timestamp), '%Y%m%d%H%i%s'),
           STR_TO_DATE(MIN(rev_timestamp), '%Y%m%d%H%i%s')
       ) AS edit_rate
FROM revision
JOIN user ON user.user_id = revision.rev_user
WHERE rev_minor_edit != 1 AND NOT EXISTS (
      SELECT 1 FROM user_groups
      WHERE user_groups.ug_user = user.user_id AND user_groups.ug_group = 'bot'
)
GROUP BY user.user_name
ORDER BY edit_count DESC
