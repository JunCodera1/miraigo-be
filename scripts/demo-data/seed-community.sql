-- Community vocabulary sets ("Từ cộng đồng"), shared by the login-less demo learners that seed.sql creates.
-- Run seed.sql first (it creates minhanh, hoangnam, thuhuong, quocbao, ngocdiep). Idempotent.
-- Remove with unseed.sql (it deletes every set whose id starts with 'demo-set-').
-- Content has not been reviewed by a native speaker; readings were checked by hand only.
BEGIN;

CREATE TEMP TABLE demo_sets (id text, owner text, level text, title text, description text) ON COMMIT DROP;
INSERT INTO demo_sets VALUES
('demo-set-classroom','minhanh','N5','Lớp học & trường học','Những từ cơ bản gặp hằng ngày ở trường.'),
('demo-set-restaurant','hoangnam','N4','Đi nhà hàng','Gọi món, nói về vị và thanh toán.'),
('demo-set-health','thuhuong','N3','Sức khỏe & bệnh viện','Từ cần khi đi khám hoặc mua thuốc.'),
('demo-set-nature','quocbao','N5','Động vật & thiên nhiên','Con vật, cây cối và phong cảnh quen thuộc.'),
('demo-set-personality','ngocdiep','N3','Tính cách & cảm xúc','Từ dùng để tả người và tâm trạng.');

CREATE TEMP TABLE demo_set_words (set_id text, n int, japanese text, reading text, meaning text, example text, example_meaning text) ON COMMIT DROP;
INSERT INTO demo_set_words VALUES
('demo-set-classroom',1,'教室','きょうしつ','phòng học','教室に学生が十人います。','Trong phòng học có mười sinh viên.'),
('demo-set-classroom',2,'先生','せんせい','thầy giáo, cô giáo','先生は毎朝八時に来ます。','Thầy đến lúc tám giờ mỗi sáng.'),
('demo-set-classroom',3,'学生','がくせい','học sinh, sinh viên','私は大学の学生です。','Tôi là sinh viên đại học.'),
('demo-set-classroom',4,'鉛筆','えんぴつ','bút chì','鉛筆で名前を書きます。','Tôi viết tên bằng bút chì.'),
('demo-set-classroom',5,'辞書','じしょ','từ điển','辞書で言葉を調べます。','Tôi tra từ trong từ điển.'),
('demo-set-classroom',6,'黒板','こくばん','bảng đen','先生が黒板に字を書きます。','Cô giáo viết chữ lên bảng.'),
('demo-set-classroom',7,'宿題','しゅくだい','bài tập về nhà','宿題はまだ終わっていません。','Bài tập về nhà vẫn chưa xong.'),
('demo-set-classroom',8,'試験','しけん','kỳ thi','来週、試験があります。','Tuần sau có kỳ thi.'),
('demo-set-classroom',9,'質問','しつもん','câu hỏi','質問がある人は手を上げてください。','Ai có câu hỏi thì xin giơ tay.'),
('demo-set-classroom',10,'休み','やすみ','nghỉ, kỳ nghỉ','明日は学校が休みです。','Ngày mai trường nghỉ.'),

('demo-set-restaurant',1,'注文','ちゅうもん','gọi món','ラーメンを注文します。','Tôi gọi một tô ramen.'),
('demo-set-restaurant',2,'食事','しょくじ','bữa ăn','友達と食事に行きます。','Tôi đi ăn cùng bạn.'),
('demo-set-restaurant',3,'席','せき','chỗ ngồi','窓の近くの席がいいです。','Tôi muốn chỗ ngồi gần cửa sổ.'),
('demo-set-restaurant',4,'会計','かいけい','thanh toán','すみません、会計をお願いします。','Xin lỗi, cho tôi thanh toán.'),
('demo-set-restaurant',5,'辛い','からい','cay','このカレーは辛いです。','Món cà ri này cay.'),
('demo-set-restaurant',6,'甘い','あまい','ngọt','このケーキは甘すぎます。','Cái bánh này ngọt quá.'),
('demo-set-restaurant',7,'味','あじ','vị','この店の味が好きです。','Tôi thích hương vị của quán này.'),
('demo-set-restaurant',8,'箸','はし','đũa','箸の使い方を習いました。','Tôi đã học cách dùng đũa.'),
('demo-set-restaurant',9,'予約','よやく','đặt chỗ','七時に二人で予約しました。','Tôi đã đặt chỗ cho hai người lúc bảy giờ.'),
('demo-set-restaurant',10,'お勧め','おすすめ','món gợi ý','おすすめは何ですか。','Quán có món nào gợi ý không?'),

('demo-set-health',1,'病院','びょういん','bệnh viện','熱があるので病院へ行きます。','Tôi bị sốt nên đi bệnh viện.'),
('demo-set-health',2,'薬','くすり','thuốc','朝と夜に薬を飲みます。','Tôi uống thuốc sáng và tối.'),
('demo-set-health',3,'熱','ねつ','sốt','昨日から熱が下がりません。','Từ hôm qua tôi vẫn chưa hạ sốt.'),
('demo-set-health',4,'咳','せき','ho','咳が止まらなくて困っています。','Tôi ho mãi không dứt nên rất khổ sở.'),
('demo-set-health',5,'症状','しょうじょう','triệu chứng','症状を医者に説明しました。','Tôi đã giải thích triệu chứng cho bác sĩ.'),
('demo-set-health',6,'注射','ちゅうしゃ','tiêm','子どもは注射が嫌いです。','Trẻ con ghét tiêm.'),
('demo-set-health',7,'治る','なおる','khỏi bệnh','薬を飲めばすぐ治ります。','Uống thuốc là sẽ khỏi ngay.'),
('demo-set-health',8,'痛い','いたい','đau','頭が痛いので休みます。','Tôi đau đầu nên nghỉ.'),
('demo-set-health',9,'健康','けんこう','sức khỏe','健康のために毎日歩きます。','Tôi đi bộ mỗi ngày vì sức khỏe.'),
('demo-set-health',10,'予防','よぼう','phòng ngừa','手を洗うことは病気の予防になります。','Rửa tay giúp phòng bệnh.'),

('demo-set-nature',1,'犬','いぬ','con chó','犬と一緒に散歩します。','Tôi đi dạo cùng con chó.'),
('demo-set-nature',2,'猫','ねこ','con mèo','猫が窓のそばで寝ています。','Con mèo đang ngủ cạnh cửa sổ.'),
('demo-set-nature',3,'鳥','とり','con chim','朝、鳥の声が聞こえます。','Buổi sáng nghe thấy tiếng chim.'),
('demo-set-nature',4,'魚','さかな','con cá','魚を焼いて食べます。','Tôi nướng cá để ăn.'),
('demo-set-nature',5,'花','はな','hoa','庭にきれいな花が咲いています。','Trong vườn có hoa đẹp đang nở.'),
('demo-set-nature',6,'木','き','cây','大きい木の下で休みました。','Tôi nghỉ dưới gốc cây lớn.'),
('demo-set-nature',7,'山','やま','núi','夏に山へ行きます。','Mùa hè tôi đi leo núi.'),
('demo-set-nature',8,'川','かわ','sông','川で子どもが遊んでいます。','Trẻ con đang chơi ở sông.'),
('demo-set-nature',9,'海','うみ','biển','海はとても青いです。','Biển rất xanh.'),
('demo-set-nature',10,'空','そら','bầu trời','今日は空が高いです。','Hôm nay bầu trời cao.'),

('demo-set-personality',1,'性格','せいかく','tính cách','彼は明るい性格です。','Anh ấy có tính cách vui vẻ.'),
('demo-set-personality',2,'真面目','まじめ','nghiêm túc, chăm chỉ','彼女は真面目に勉強しています。','Cô ấy học hành rất nghiêm túc.'),
('demo-set-personality',3,'親切','しんせつ','tốt bụng','親切な人に道を教えてもらいました。','Tôi được một người tốt bụng chỉ đường.'),
('demo-set-personality',4,'正直','しょうじき','thật thà','正直に話してください。','Hãy nói thật.'),
('demo-set-personality',5,'我慢','がまん','chịu đựng, kiên nhẫn','痛くても我慢します。','Dù đau tôi vẫn chịu đựng.'),
('demo-set-personality',6,'感動','かんどう','cảm động','その映画に感動しました。','Tôi đã xúc động trước bộ phim đó.'),
('demo-set-personality',7,'緊張','きんちょう','căng thẳng, hồi hộp','面接の前は緊張します。','Trước buổi phỏng vấn tôi rất hồi hộp.'),
('demo-set-personality',8,'不安','ふあん','bất an, lo lắng','将来が少し不安です。','Tôi hơi lo cho tương lai.'),
('demo-set-personality',9,'安心','あんしん','yên tâm','合格を聞いて安心しました。','Nghe tin đỗ tôi đã yên tâm.'),
('demo-set-personality',10,'羨ましい','うらやましい','ghen tị, ngưỡng mộ','あなたの才能が羨ましいです。','Tôi ngưỡng mộ tài năng của bạn.');

INSERT INTO vocabulary_sets (id, community, description, level, title, updated_at, version, owner_id)
SELECT s.id, true, s.description, s.level, s.title, now() - (row_number() OVER (ORDER BY s.id)) * interval '1 day', 0, u.id
FROM demo_sets s JOIN users u ON u.username = s.owner
WHERE NOT EXISTS (SELECT 1 FROM vocabulary_sets x WHERE x.id = s.id);

INSERT INTO vocabulary_set_words (set_id, word_id, japanese, reading, meaning, example, example_meaning)
SELECT w.set_id, 'demo-w-' || lpad(w.n::text, 2, '0'), w.japanese, w.reading, w.meaning, w.example, w.example_meaning
FROM demo_set_words w
WHERE EXISTS (SELECT 1 FROM vocabulary_sets x WHERE x.id = w.set_id)
  AND NOT EXISTS (SELECT 1 FROM vocabulary_set_words y WHERE y.set_id = w.set_id AND y.word_id = 'demo-w-' || lpad(w.n::text, 2, '0'));

COMMIT;
