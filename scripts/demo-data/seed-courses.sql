-- Extra system vocabulary courses: three N3 courses and one N4 course (12 words each).
-- Idempotent. Remove with unseed.sql (it deletes every course titled 'N3 – %').
-- Content has not been reviewed by a native speaker; readings were checked by hand only.
BEGIN;

CREATE TEMP TABLE demo_words (course text, level text, term text, reading text, meaning text, example text) ON COMMIT DROP;
INSERT INTO demo_words VALUES
('N3 – Công việc & công ty','N3','会議','かいぎ','cuộc họp','会議は三時に始まります。'),
('N3 – Công việc & công ty','N3','資料','しりょう','tài liệu','会議の資料を準備します。'),
('N3 – Công việc & công ty','N3','締め切り','しめきり','hạn chót','レポートの締め切りは金曜日です。'),
('N3 – Công việc & công ty','N3','残業','ざんぎょう','làm thêm giờ','今日は残業があります。'),
('N3 – Công việc & công ty','N3','出張','しゅっちょう','đi công tác','来週、大阪へ出張します。'),
('N3 – Công việc & công ty','N3','契約','けいやく','hợp đồng','新しい契約を結びました。'),
('N3 – Công việc & công ty','N3','担当','たんとう','phụ trách','この仕事は私が担当しています。'),
('N3 – Công việc & công ty','N3','経験','けいけん','kinh nghiệm','海外で働いた経験があります。'),
('N3 – Công việc & công ty','N3','面接','めんせつ','phỏng vấn','明日、会社で面接があります。'),
('N3 – Công việc & công ty','N3','給料','きゅうりょう','lương','給料は毎月二十五日に出ます。'),
('N3 – Công việc & công ty','N3','転職','てんしょく','chuyển việc','来年、転職するつもりです。'),
('N3 – Công việc & công ty','N3','責任','せきにん','trách nhiệm','自分の言葉に責任を持ちます。'),

('N3 – Xã hội & tin tức','N3','政治','せいじ','chính trị','政治のニュースを見ます。'),
('N3 – Xã hội & tin tức','N3','経済','けいざい','kinh tế','日本の経済について調べます。'),
('N3 – Xã hội & tin tức','N3','環境','かんきょう','môi trường','環境を守ることは大切です。'),
('N3 – Xã hội & tin tức','N3','事故','じこ','tai nạn','駅の近くで事故がありました。'),
('N3 – Xã hội & tin tức','N3','事件','じけん','vụ việc, vụ án','昨日、近所で事件がありました。'),
('N3 – Xã hội & tin tức','N3','情報','じょうほう','thông tin','インターネットで情報を集めます。'),
('N3 – Xã hội & tin tức','N3','社会','しゃかい','xã hội','社会の問題を考えます。'),
('N3 – Xã hội & tin tức','N3','文化','ぶんか','văn hóa','日本の文化に興味があります。'),
('N3 – Xã hội & tin tức','N3','習慣','しゅうかん','thói quen, tập quán','早く起きる習慣をつけました。'),
('N3 – Xã hội & tin tức','N3','規則','きそく','quy tắc','学校の規則を守ります。'),
('N3 – Xã hội & tin tức','N3','警察','けいさつ','cảnh sát','警察に連絡しました。'),
('N3 – Xã hội & tin tức','N3','地震','じしん','động đất','昨夜、大きな地震がありました。'),

('N3 – Động từ & phó từ','N3','決める','きめる','quyết định','旅行の日を決めましょう。'),
('N3 – Động từ & phó từ','N3','続ける','つづける','tiếp tục','毎日、日本語の勉強を続けています。'),
('N3 – Động từ & phó từ','N3','集める','あつめる','thu thập, sưu tầm','切手を集めるのが趣味です。'),
('N3 – Động từ & phó từ','N3','伝える','つたえる','truyền đạt','先生にこの話を伝えてください。'),
('N3 – Động từ & phó từ','N3','比べる','くらべる','so sánh','去年と今年を比べます。'),
('N3 – Động từ & phó từ','N3','見つける','みつける','tìm thấy','鍵をやっと見つけました。'),
('N3 – Động từ & phó từ','N3','諦める','あきらめる','từ bỏ','最後まで諦めないでください。'),
('N3 – Động từ & phó từ','N3','確かめる','たしかめる','kiểm tra lại, xác nhận','時間をもう一度確かめます。'),
('N3 – Động từ & phó từ','N3','やっと','やっと','cuối cùng thì, mãi mới','やっと宿題が終わりました。'),
('N3 – Động từ & phó từ','N3','急に','きゅうに','đột nhiên','急に雨が降ってきました。'),
('N3 – Động từ & phó từ','N3','必ず','かならず','nhất định','明日は必ず来てください。'),
('N3 – Động từ & phó từ','N3','特に','とくに','đặc biệt là','特に辛い料理が好きです。'),

('N4 – Du lịch & mua sắm','N4','旅行','りょこう','du lịch','夏休みに旅行します。'),
('N4 – Du lịch & mua sắm','N4','予約','よやく','đặt trước','ホテルを予約しました。'),
('N4 – Du lịch & mua sắm','N4','荷物','にもつ','hành lý','荷物が重いです。'),
('N4 – Du lịch & mua sắm','N4','切符','きっぷ','vé (tàu, xe)','切符を買います。'),
('N4 – Du lịch & mua sắm','N4','空港','くうこう','sân bay','空港まで電車で行きます。'),
('N4 – Du lịch & mua sắm','N4','乗り換える','のりかえる','đổi tàu, đổi xe','新宿で電車を乗り換えます。'),
('N4 – Du lịch & mua sắm','N4','値段','ねだん','giá cả','この靴の値段は高いです。'),
('N4 – Du lịch & mua sắm','N4','割引','わりびき','giảm giá','今日は割引があります。'),
('N4 – Du lịch & mua sắm','N4','客','きゃく','khách','店に客が大勢います。'),
('N4 – Du lịch & mua sắm','N4','案内','あんない','hướng dẫn, dẫn đường','町を案内します。'),
('N4 – Du lịch & mua sắm','N4','地図','ちず','bản đồ','地図を見て歩きます。'),
('N4 – Du lịch & mua sắm','N4','お土産','おみやげ','quà lưu niệm','友達にお土産を買いました。');

INSERT INTO vocab_courses (created_at, level, title, type, total_words)
SELECT now(), max(level), course, 'SYSTEM', count(*)
FROM demo_words w
WHERE NOT EXISTS (SELECT 1 FROM vocab_courses c WHERE c.title = w.course)
GROUP BY course;

INSERT INTO vocab_entries (created_at, level, term, reading, meaning, example, random_key, course_id)
SELECT now(), w.level, w.term, w.reading, w.meaning, w.example, random(), c.id
FROM demo_words w JOIN vocab_courses c ON c.title = w.course
WHERE NOT EXISTS (SELECT 1 FROM vocab_entries e WHERE e.course_id = c.id AND e.term = w.term);

COMMIT;
