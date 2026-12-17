-- Demo data for the dev database: extra vocabulary courses, spaced-repetition progress and XP for the
-- `giangvien` account, and a few login-less demo learners so the weekly leaderboard is not empty.
-- Idempotent. Remove everything it adds with unseed.sql.
BEGIN;

CREATE TEMP TABLE demo_words (course text, level text, term text, reading text, meaning text, example text) ON COMMIT DROP;
INSERT INTO demo_words VALUES
('N5 – Chào hỏi & giao tiếp','N5','こんにちは','こんにちは','xin chào (ban ngày)','こんにちは、はじめまして。'),
('N5 – Chào hỏi & giao tiếp','N5','ありがとう','ありがとう','cảm ơn','手伝ってくれてありがとう。'),
('N5 – Chào hỏi & giao tiếp','N5','すみません','すみません','xin lỗi; xin phép','すみません、駅はどこですか。'),
('N5 – Chào hỏi & giao tiếp','N5','お願いします','おねがいします','làm ơn; nhờ bạn','コーヒーをお願いします。'),
('N5 – Chào hỏi & giao tiếp','N5','はい','はい','vâng, dạ','はい、そうです。'),
('N5 – Chào hỏi & giao tiếp','N5','いいえ','いいえ','không','いいえ、学生ではありません。'),
('N5 – Chào hỏi & giao tiếp','N5','名前','なまえ','tên','お名前は何ですか。'),
('N5 – Chào hỏi & giao tiếp','N5','友達','ともだち','bạn bè','友達と映画を見ます。'),
('N5 – Chào hỏi & giao tiếp','N5','日本語','にほんご','tiếng Nhật','日本語を勉強しています。'),
('N5 – Chào hỏi & giao tiếp','N5','質問','しつもん','câu hỏi','先生に質問があります。'),
('N5 – Chào hỏi & giao tiếp','N5','手紙','てがみ','thư','友達に手紙を書きます。'),
('N5 – Chào hỏi & giao tiếp','N5','電話','でんわ','điện thoại','母に電話をかけます。'),
('N5 – Gia đình & con người','N5','家族','かぞく','gia đình','私の家族は四人です。'),
('N5 – Gia đình & con người','N5','父','ちち','bố (của mình)','父は会社員です。'),
('N5 – Gia đình & con người','N5','母','はは','mẹ (của mình)','母は料理が上手です。'),
('N5 – Gia đình & con người','N5','兄','あに','anh trai (của mình)','兄は大学生です。'),
('N5 – Gia đình & con người','N5','姉','あね','chị gái (của mình)','姉は東京に住んでいます。'),
('N5 – Gia đình & con người','N5','弟','おとうと','em trai','弟はサッカーが好きです。'),
('N5 – Gia đình & con người','N5','妹','いもうと','em gái','妹は七歳です。'),
('N5 – Gia đình & con người','N5','子ども','こども','trẻ em; con cái','子どもが公園で遊んでいます。'),
('N5 – Gia đình & con người','N5','男の人','おとこのひと','người đàn ông','あの男の人は誰ですか。'),
('N5 – Gia đình & con người','N5','女の人','おんなのひと','người phụ nữ','女の人が本を読んでいます。'),
('N5 – Gia đình & con người','N5','医者','いしゃ','bác sĩ','医者になりたいです。'),
('N5 – Gia đình & con người','N5','会社員','かいしゃいん','nhân viên công ty','私は会社員ではありません。'),
('N5 – Đồ ăn & thức uống','N5','ご飯','ごはん','cơm; bữa ăn','朝ご飯を食べます。'),
('N5 – Đồ ăn & thức uống','N5','肉','にく','thịt','肉が好きです。'),
('N5 – Đồ ăn & thức uống','N5','魚','さかな','cá','魚を焼きます。'),
('N5 – Đồ ăn & thức uống','N5','野菜','やさい','rau','野菜をたくさん食べます。'),
('N5 – Đồ ăn & thức uống','N5','果物','くだもの','trái cây','果物は体にいいです。'),
('N5 – Đồ ăn & thức uống','N5','卵','たまご','trứng','卵を二つ買いました。'),
('N5 – Đồ ăn & thức uống','N5','お茶','おちゃ','trà','お茶を飲みませんか。'),
('N5 – Đồ ăn & thức uống','N5','牛乳','ぎゅうにゅう','sữa bò','毎朝牛乳を飲みます。'),
('N5 – Đồ ăn & thức uống','N5','パン','パン','bánh mì','朝はパンを食べます。'),
('N5 – Đồ ăn & thức uống','N5','料理','りょうり','món ăn; việc nấu ăn','日本の料理を作ります。'),
('N5 – Đồ ăn & thức uống','N5','美味しい','おいしい','ngon','このラーメンはおいしいです。'),
('N5 – Đồ ăn & thức uống','N5','飲み物','のみもの','đồ uống','飲み物は何がいいですか。'),
('N5 – Thời gian & số đếm','N5','明日','あした','ngày mai','明日は休みです。'),
('N5 – Thời gian & số đếm','N5','昨日','きのう','hôm qua','昨日、映画を見ました。'),
('N5 – Thời gian & số đếm','N5','今','いま','bây giờ','今、何時ですか。'),
('N5 – Thời gian & số đếm','N5','毎日','まいにち','mỗi ngày','毎日日本語を勉強します。'),
('N5 – Thời gian & số đếm','N5','朝','あさ','buổi sáng','朝六時に起きます。'),
('N5 – Thời gian & số đếm','N5','昼','ひる','buổi trưa','昼は学校で食べます。'),
('N5 – Thời gian & số đếm','N5','夜','よる','buổi tối','夜は早く寝ます。'),
('N5 – Thời gian & số đếm','N5','時間','じかん','thời gian; giờ','時間がありません。'),
('N5 – Thời gian & số đếm','N5','午前','ごぜん','buổi sáng (AM)','午前九時に始まります。'),
('N5 – Thời gian & số đếm','N5','来週','らいしゅう','tuần sau','来週、試験があります。'),
('N5 – Thời gian & số đếm','N5','去年','きょねん','năm ngoái','去年、日本へ行きました。'),
('N5 – Thời gian & số đếm','N5','誕生日','たんじょうび','sinh nhật','今日は私の誕生日です。'),
('N5 – Địa điểm & di chuyển','N5','学校','がっこう','trường học','学校まで歩いて行きます。'),
('N5 – Địa điểm & di chuyển','N5','駅','えき','nhà ga','駅で友達を待ちます。'),
('N5 – Địa điểm & di chuyển','N5','銀行','ぎんこう','ngân hàng','銀行は九時に開きます。'),
('N5 – Địa điểm & di chuyển','N5','病院','びょういん','bệnh viện','病院に行きました。'),
('N5 – Địa điểm & di chuyển','N5','図書館','としょかん','thư viện','図書館で本を借ります。'),
('N5 – Địa điểm & di chuyển','N5','店','みせ','cửa hàng','あの店は安いです。'),
('N5 – Địa điểm & di chuyển','N5','電車','でんしゃ','tàu điện','電車で会社へ行きます。'),
('N5 – Địa điểm & di chuyển','N5','自転車','じてんしゃ','xe đạp','自転車に乗ります。'),
('N5 – Địa điểm & di chuyển','N5','道','みち','đường','道がわかりません。'),
('N5 – Địa điểm & di chuyển','N5','右','みぎ','bên phải','右に曲がってください。'),
('N5 – Địa điểm & di chuyển','N5','左','ひだり','bên trái','銀行は左にあります。'),
('N5 – Địa điểm & di chuyển','N5','空港','くうこう','sân bay','空港まで迎えに行きます。'),
('N4 – Động từ thường gặp','N4','始める','はじめる','bắt đầu','授業を始めます。'),
('N4 – Động từ thường gặp','N4','続ける','つづける','tiếp tục','毎日練習を続けています。'),
('N4 – Động từ thường gặp','N4','忘れる','わすれる','quên','かさを忘れました。'),
('N4 – Động từ thường gặp','N4','覚える','おぼえる','nhớ, ghi nhớ','新しい言葉を覚えます。'),
('N4 – Động từ thường gặp','N4','教える','おしえる','dạy; chỉ cho','日本語を教えています。'),
('N4 – Động từ thường gặp','N4','調べる','しらべる','tra cứu; tìm hiểu','辞書で調べます。'),
('N4 – Động từ thường gặp','N4','準備する','じゅんびする','chuẩn bị','旅行の準備をします。'),
('N4 – Động từ thường gặp','N4','約束する','やくそくする','hứa; hẹn','友達と土曜日に会う約束をしました。'),
('N4 – Động từ thường gặp','N4','決める','きめる','quyết định','行く場所を決めましょう。'),
('N4 – Động từ thường gặp','N4','集まる','あつまる','tập trung, tụ họp','駅の前に集まってください。'),
('N4 – Động từ thường gặp','N4','間に合う','まにあう','kịp giờ','電車に間に合いました。'),
('N4 – Động từ thường gặp','N4','答える','こたえる','trả lời','先生の質問に答えます。'),
('N4 – Tính từ & cảm xúc','N4','嬉しい','うれしい','vui mừng','合格して嬉しいです。'),
('N4 – Tính từ & cảm xúc','N4','悲しい','かなしい','buồn','悲しい映画を見ました。'),
('N4 – Tính từ & cảm xúc','N4','寂しい','さびしい','cô đơn, buồn','一人で寂しいです。'),
('N4 – Tính từ & cảm xúc','N4','恥ずかしい','はずかしい','xấu hổ, ngại','人前で話すのは恥ずかしいです。'),
('N4 – Tính từ & cảm xúc','N4','心配','しんぱい','lo lắng','試験が心配です。'),
('N4 – Tính từ & cảm xúc','N4','大切','たいせつ','quan trọng, quý giá','家族は大切です。'),
('N4 – Tính từ & cảm xúc','N4','丁寧','ていねい','lịch sự; cẩn thận','丁寧に説明してくれました。'),
('N4 – Tính từ & cảm xúc','N4','簡単','かんたん','đơn giản','この問題は簡単です。'),
('N4 – Tính từ & cảm xúc','N4','複雑','ふくざつ','phức tạp','複雑な話はわかりません。'),
('N4 – Tính từ & cảm xúc','N4','危ない','あぶない','nguy hiểm','道が危ないので気をつけてください。'),
('N4 – Tính từ & cảm xúc','N4','眠い','ねむい','buồn ngủ','昼ご飯のあとは眠いです。'),
('N4 – Tính từ & cảm xúc','N4','優しい','やさしい','hiền, tốt bụng','先生はとても優しいです。');

INSERT INTO vocab_courses (created_at, level, title, type, total_words)
SELECT now(), max(level), course, 'SYSTEM', count(*)
FROM demo_words w
WHERE NOT EXISTS (SELECT 1 FROM vocab_courses c WHERE c.title = w.course)
GROUP BY course;

INSERT INTO vocab_entries (created_at, level, term, reading, meaning, example, random_key, course_id)
SELECT now(), w.level, w.term, w.reading, w.meaning, w.example, random(), c.id
FROM demo_words w JOIN vocab_courses c ON c.title = w.course
WHERE NOT EXISTS (SELECT 1 FROM vocab_entries e WHERE e.course_id = c.id AND e.term = w.term);

-- Spaced-repetition progress for `giangvien`: some words due now, some due soon, some mastered, a few weak.
WITH ranked AS (
  SELECT e.id AS vocab_id, row_number() OVER (ORDER BY md5(e.id::text)) AS rn
  FROM vocab_entries e JOIN vocab_courses c ON c.id = e.course_id
  WHERE c.title IN (SELECT DISTINCT course FROM demo_words)
), me AS (SELECT id FROM users WHERE username = 'giangvien')
INSERT INTO user_learning_progress (created_at, updated_at, ease_factor, interval_days, last_reviewed_at, next_review_at, repetitions, user_id, vocab_id)
SELECT now(), now(),
  CASE WHEN rn <= 9 THEN 2.30 + (rn % 3) * 0.10 WHEN rn <= 24 THEN 2.40 + (rn % 4) * 0.05 WHEN rn <= 36 THEN 2.50 + (rn % 3) * 0.10 ELSE 2.30 END,
  CASE WHEN rn <= 9 THEN 1 + rn % 2 WHEN rn <= 24 THEN 2 + rn % 4 WHEN rn <= 36 THEN 14 + (rn % 5) * 4 ELSE 0 END,
  now() - CASE WHEN rn <= 9 THEN (1 + rn % 3) * interval '1 day' WHEN rn <= 24 THEN (1 + rn % 2) * interval '1 day' WHEN rn <= 36 THEN (3 + rn % 5) * interval '1 day' ELSE interval '2 hours' END,
  now() + CASE WHEN rn <= 9 THEN -(rn * interval '40 minutes') WHEN rn <= 24 THEN (1 + rn % 4) * interval '1 day' + interval '3 hours'
               WHEN rn <= 36 THEN (10 + (rn % 5) * 3) * interval '1 day' ELSE interval '15 minutes' END,
  CASE WHEN rn <= 9 THEN 1 + rn % 2 WHEN rn <= 24 THEN 2 + rn % 3 WHEN rn <= 36 THEN 5 + rn % 3 ELSE 0 END,
  me.id, vocab_id
FROM ranked, me WHERE rn <= 40
ON CONFLICT (user_id, vocab_id) DO NOTHING;

-- Demo learners: no usable password, so nobody can sign in as them.
INSERT INTO users (created_at, updated_at, email, email_verified, email_verified_at, password_hash, role, username)
SELECT now(), now(), u || '@demo.miraigo.local', true, now(), '!demo-learner-no-login', 'USER', u
FROM unnest(ARRAY['minhanh','hoangnam','thuhuong','quocbao','ngocdiep','giahuy']) AS u
ON CONFLICT (username) DO NOTHING;

-- Weekly XP for the demo learners (this week, up to today) so the ranking has company.
WITH weekly(username, source, amount, n) AS (VALUES
  ('minhanh','VOCAB_REVIEW',50,1),('minhanh','VOCAB_NEW',45,2),('minhanh','TASK_BONUS',60,3),('minhanh','JLPT_SUBMIT',15,4),('minhanh','TASK_BONUS',55,5),
  ('hoangnam','VOCAB_REVIEW',50,1),('hoangnam','VOCAB_NEW',45,2),('hoangnam','TASK_BONUS',60,3),('hoangnam','TASK_BONUS',50,4),('hoangnam','JLPT_SUBMIT',15,5),
  ('thuhuong','VOCAB_REVIEW',50,1),('thuhuong','VOCAB_NEW',45,2),('thuhuong','TASK_BONUS',60,3),('thuhuong','TASK_BONUS',50,4),
  ('quocbao','VOCAB_REVIEW',40,1),('quocbao','VOCAB_NEW',45,2),('quocbao','TASK_BONUS',60,3),('quocbao','JLPT_SUBMIT',15,4),
  ('ngocdiep','VOCAB_REVIEW',40,1),('ngocdiep','VOCAB_NEW',30,2),('ngocdiep','TASK_BONUS',50,3),
  ('giahuy','VOCAB_REVIEW',35,1),('giahuy','VOCAB_NEW',24,2),('giahuy','TASK_BONUS',26,3))
INSERT INTO xp_events (amount, awarded_on, created_at, ref_key, source, user_id)
SELECT w.amount, current_date - ((w.n + length(w.username)) % 3), now(), 'demo:' || w.username || ':' || w.n, w.source, u.id
FROM weekly w JOIN users u ON u.username = w.username
ON CONFLICT (user_id, ref_key) DO NOTHING;

-- Ten days of study history for `giangvien` (rest days on 4 and 8 days ago); today is left half-done on purpose.
WITH me AS (SELECT id FROM users WHERE username = 'giangvien'),
days AS (
  SELECT d AS ago, (ARRAY[0,12,14,10,0,18,11,15,0,12])[d + 1] AS reviews, (ARRAY[3,4,5,3,0,6,4,5,0,3])[d + 1] AS fresh
  FROM generate_series(0, 9) AS d
), review_rows AS (
  SELECT me.id AS user_id, (current_date - ago) AS day, ago, g AS i
  FROM me, days, LATERAL generate_series(1, reviews) AS g WHERE ago > 0 AND reviews > 0
), fresh_rows AS (
  SELECT me.id AS user_id, (current_date - ago) AS day, ago, g AS i
  FROM me, days, LATERAL generate_series(1, fresh) AS g WHERE fresh > 0
)
INSERT INTO xp_events (amount, awarded_on, created_at, ref_key, source, user_id)
SELECT 2, day, day + time '19:00', 'demo:review:' || ago || ':' || i, 'VOCAB_REVIEW', user_id FROM review_rows
UNION ALL
SELECT 3, day, day + time '19:30', 'demo:new:' || ago || ':' || i, 'VOCAB_NEW', user_id FROM fresh_rows
UNION ALL
SELECT 20, current_date - ago, (current_date - ago) + time '20:00', 'demo:task:REVIEW_WORDS:' || ago, 'TASK_BONUS', me.id
FROM me, days WHERE reviews >= 10 AND ago > 0
UNION ALL
SELECT 20, current_date - ago, (current_date - ago) + time '20:05', 'demo:task:LEARN_WORDS:' || ago, 'TASK_BONUS', me.id
FROM me, days WHERE fresh >= 5 AND ago > 0
ON CONFLICT (user_id, ref_key) DO NOTHING;

-- Today: 6 more reviews and 3 more new words on top of what is already recorded (task progress shows partway).
WITH me AS (SELECT id FROM users WHERE username = 'giangvien')
INSERT INTO xp_events (amount, awarded_on, created_at, ref_key, source, user_id)
SELECT 2, current_date, now(), 'demo:review:0:' || g, 'VOCAB_REVIEW', me.id FROM me, generate_series(1, 6) g
UNION ALL
SELECT 3, current_date, now(), 'demo:new:0:' || g, 'VOCAB_NEW', me.id FROM me, generate_series(1, 3) g
ON CONFLICT (user_id, ref_key) DO NOTHING;

COMMIT;
