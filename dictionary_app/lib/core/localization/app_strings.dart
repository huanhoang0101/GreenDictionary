import 'app_language.dart';

class AppStrings {
  final AppLanguage language;

  AppStrings(this.language);

  String get appName => _get('Nihongo', '日本語辞典', 'Nihongo Dictionary');

  String get dictionary => _get('Từ điển', '辞書', 'Dictionary');
  String get kanji => _get('Kanji', '漢字', 'Kanji');
  String get grammar => _get('Ngữ pháp', '文法', 'Grammar');
  String get practice => _get('Luyện tập', '練習', 'Practice');
  String get login => _get('Đăng nhập', 'ログイン', 'Login');
  String get register => _get('Đăng ký', '新規登録', 'Register');

  String get email => _get('Email', 'メールアドレス', 'Email');

  String get password => _get('Mật khẩu', 'パスワード', 'Password');

  // Header / Navigation
  String get searchWords => _get('Tra cứu từ', '単語検索', 'Search Words');

  String get savedWords => _get('Từ đã lưu', '保存した単語', 'Saved Words');

  String get translate => _get('Dịch', '翻訳', 'Translate');

  String get mockExam => _get('Thi thử', '模擬試験', 'Mock Exam');

  String get account => _get('Tài khoản', 'アカウント', 'Account');

  String get dashboard => _get('Bảng điều khiển', 'ダッシュボード', 'Dashboard');

  String get profile => _get('Hồ sơ cá nhân', 'プロフィール', 'Profile');

  String get logoutSuccess => _get(
    'Đã đăng xuất thành công.',
    'ログアウトしました。',
    'Logged out successfully.',
  );

  String get logoutFailed => _get(
    'Đăng xuất thất bại. Vui lòng thử lại.',
    'ログアウトに失敗しました。もう一度お試しください。',
    'Logout failed. Please try again.',
  );

  // Profile
  String get personalProfile =>
      _get('Hồ sơ cá nhân', 'プロフィール', 'Personal Profile');

  String get accountInformation =>
      _get('Thông tin tài khoản', 'アカウント情報', 'Account Information');

  String get fullNameHint =>
      _get('Nhập họ và tên', '氏名を入力してください', 'Enter your full name');

  String get saveChanges => _get('Lưu thay đổi', '変更を保存', 'Save Changes');

  String get enterFullName => _get(
    'Vui lòng nhập họ và tên.',
    '氏名を入力してください。',
    'Please enter your full name.',
  );

  String get profileUpdated => _get(
    'Cập nhật hồ sơ thành công!',
    'プロフィールを更新しました！',
    'Profile updated successfully!',
  );

  String get profileUpdateFailed =>
      _get('Cập nhật thất bại:', '更新に失敗しました：', 'Update failed:');

  String get avatarUpdated => _get(
    'Cập nhật ảnh đại diện thành công!',
    'プロフィール画像を更新しました！',
    'Profile picture updated!',
  );

  String get avatarUploadFailed => _get(
    'Không thể tải ảnh lên:',
    '画像をアップロードできません：',
    'Could not upload image:',
  );

  String get profileLoadFailed => _get(
    'Không thể tải hồ sơ:',
    'プロフィールを読み込めません：',
    'Could not load profile:',
  );

  String get logoutFailedShort =>
      _get('Đăng xuất thất bại.', 'ログアウトに失敗しました。', 'Logout failed.');

  // Dashboard
  String get welcomeBack =>
      _get('Chào mừng trở lại', 'おかえりなさい', 'Welcome back');

  String get helloUser => _get('Xin chào', 'こんにちは', 'Welcome');

  String get learningOverview =>
      _get('Tổng quan học tập', '学習の概要', 'Learning overview');

  String get savedVocabulary =>
      _get('Từ vựng đã lưu', '保存した単語', 'Saved vocabulary');

  String get loginToView =>
      _get('Đăng nhập để xem', 'ログインして確認', 'Log in to view');

  String get vocabularyUnit => _get('từ vựng', '語', 'words');

  String get studyStreak => _get('Chuỗi ngày học', '連続学習日数', 'Study streak');

  String get consecutiveDays =>
      _get('ngày liên tiếp', '日連続', 'consecutive days');

  String get jlptProgress => _get('Tiến độ JLPT', 'JLPTの進捗', 'JLPT progress');

  String get completed => _get('đã hoàn thành', '完了', 'completed');

  String get learningTools =>
      _get('Công cụ học tập', '学習ツール', 'Learning tools');

  String get manageAccountDescription => _get(
    'Quản lý tên, ảnh đại diện và thông tin cá nhân',
    '名前、プロフィール画像、個人情報を管理',
    'Manage your name, profile picture and personal information',
  );

  String get dictionaryFeature => _get('Từ điển', '辞書', 'Dictionary');

  String get flashcardFeature => _get('Flashcard', '単語カード', 'Flashcards');

  String get comingSoon =>
      _get(' sẽ được phát triển sau.', 'は今後追加予定です。', ' is coming soon.');

  String get loginToManageSavedWords => _get(
    'Đăng nhập để quản lý từ đã lưu',
    'ログインして保存した単語を管理',
    'Log in to manage saved words',
  );

  String get jlptMockExam => _get('Thi thử JLPT', 'JLPT模擬試験', 'JLPT mock test');

  String get jlptMockExamDescription => _get(
    'Trang thi thử JLPT sẽ được phát triển sau.',
    'JLPT模擬試験機能は今後追加予定です。',
    'The JLPT mock test page is coming soon.',
  );

  String get confirmPassword =>
      _get('Xác nhận mật khẩu', 'パスワードの確認', 'Confirm password');

  String get forgotPassword =>
      _get('Quên mật khẩu?', 'パスワードを忘れた場合', 'Forgot password?');

  String get noAccount =>
      _get('Chưa có tài khoản?', 'アカウントをお持ちでない方', "Don't have an account?");

  String get haveAccount =>
      _get('Đã có tài khoản?', 'アカウントをお持ちの方', 'Already have an account?');

  String get logout => _get('Đăng xuất', 'ログアウト', 'Logout');

  String get loginSubtitle => _get(
    'Đăng nhập để tiếp tục học tiếng Nhật',
    'ログインして日本語学習を続けましょう',
    'Sign in to continue learning Japanese',
  );

  String get registerSubtitle => _get(
    'Tạo tài khoản để lưu tiến trình học tập',
    '学習記録を保存するためにアカウントを作成しましょう',
    'Create an account to save your learning progress',
  );

  String get fullName => _get('Họ và tên', '氏名', 'Full name');

  String get loginSuccess =>
      _get('Đăng nhập thành công', 'ログインしました', 'Login successful');

  String get registerSuccess =>
      _get('Đăng ký thành công', '登録が完了しました', 'Registration successful');

  String get authError => _get(
    'Đã xảy ra lỗi. Vui lòng thử lại.',
    'エラーが発生しました。もう一度お試しください。',
    'Something went wrong. Please try again.',
  );

  String get invalidEmail =>
      _get('Email không hợp lệ', 'メールアドレスが正しくありません', 'Invalid email address');

  String get passwordTooShort => _get(
    'Mật khẩu cần ít nhất 6 ký tự',
    'パスワードは6文字以上必要です',
    'Password must be at least 6 characters',
  );

  String get passwordMismatch => _get(
    'Mật khẩu xác nhận không khớp',
    'パスワードが一致しません',
    'Passwords do not match',
  );

  String get invalidCredentials => _get(
    'Email hoặc mật khẩu không chính xác.',
    'メールアドレスまたはパスワードが正しくありません。',
    'Invalid email or password.',
  );

  String get heroTitle => _get(
    'Cùng bạn chinh phục tiếng Nhật',
    '日本語学習を一緒に頑張りましょう',
    'Master Japanese with Us',
  );

  String get heroSubtitle => _get(
    'Tra cứu từ vựng, học Kanji và luyện thi JLPT',
    '単語検索、漢字学習、JLPT対策',
    'Look up words, learn Kanji and prepare for JLPT',
  );

  String get searchHint => _get(
    'Nhập từ tiếng Nhật hoặc tiếng Anh...',
    '日本語または英語を入力してください...',
    'Enter Japanese or English...',
  );

  String get searchButton => _get('Tra cứu', '検索', 'Search');

  String get featuresTitle =>
      _get('Khám phá các tính năng', '学習機能', 'Explore Learning Features');

  String get dailyVocabulary =>
      _get('Từ vựng mỗi ngày', '今日の単語', 'Words of the Day');

  String get footerDescription => _get(
    'Người bạn đồng hành trên hành trình học tiếng Nhật',
    '日本語学習をサポートする辞書アプリ',
    'Your companion for learning Japanese',
  );

  String get footerCopyright => _get(
    '© 2026 Nihongo Dictionary. All rights reserved.',
    '© 2026 Nihongo Dictionary. All rights reserved.',
    '© 2026 Nihongo Dictionary. All rights reserved.',
  );

  String get featureDictionaryTitle => _get('Từ điển', '辞書', 'Dictionary');

  String get featureDictionaryDescription => _get(
    'Tra cứu từ vựng Nhật - Anh',
    '日本語・英語の単語を検索',
    'Search Japanese and English words',
  );

  String get featureKanjiTitle => _get('Kanji', '漢字', 'Kanji');

  String get featureKanjiDescription =>
      _get('Học chữ Hán và cách đọc', '漢字と読み方を学ぶ', 'Learn Kanji and readings');

  String get featureGrammarTitle => _get('Ngữ pháp', '文法', 'Grammar');

  String get featureGrammarDescription =>
      _get('Học cấu trúc ngữ pháp Nhật', '日本語の文法を学ぶ', 'Learn Japanese grammar');

  String get featureJlptTitle => _get('JLPT', 'JLPT', 'JLPT');

  String get featureJlptDescription => _get(
    'Luyện thi từ N5 đến N1',
    'N5からN1までの試験対策',
    'Prepare for JLPT N5 to N1',
  );

  String get featureFlashcardTitle => _get('Flashcard', '単語カード', 'Flashcards');

  String get featureFlashcardDescription => _get(
    'Ghi nhớ từ vựng hiệu quả',
    '単語を効率よく覚える',
    'Memorize vocabulary effectively',
  );

  String get featureVocabularyTitle =>
      _get('Sổ từ vựng', '単語帳', 'My Vocabulary');

  String get featureVocabularyDescription => _get(
    'Lưu từ yêu thích của bạn',
    'お気に入りの単語を保存',
    'Save your favorite words',
  );

  String get vocabularyMeaning1 => _get('Học tập', '勉強すること', 'Study');

  String get vocabularyMeaning2 => _get('Kinh nghiệm', '経験', 'Experience');

  String get vocabularyMeaning3 => _get('Thử thách', '挑戦', 'Challenge');

  String get vocabularyExample1 => _get(
    'Tôi đang học tiếng Nhật.',
    '日本語を勉強しています。',
    'I am studying Japanese.',
  );

  String get vocabularyExample2 => _get(
    'Đó là một kinh nghiệm tốt.',
    'いい経験になりました。',
    'It was a good experience.',
  );

  String get vocabularyExample3 => _get(
    'Tôi sẽ thử thách bản thân với những điều mới.',
    '新しいことに挑戦します。',
    'I will challenge myself with new things.',
  );

  // Grammar page
  String get grammarSearchTitle => _get(
    'Tra cứu ngữ pháp tiếng Nhật',
    '日本語文法を検索',
    'Japanese Grammar Search',
  );

  String get grammarSearchDescription => _get(
    'Tìm kiếm và học các mẫu ngữ pháp theo cấp độ JLPT N5–N1.',
    'JLPT N5〜N1の文法項目を検索して学習できます。',
    'Search and study grammar patterns from JLPT N5 to N1.',
  );

  String get grammarSearchHint => _get(
    'Nhập mẫu ngữ pháp, ý nghĩa hoặc cách đọc...',
    '文法、意味、読み方を入力してください...',
    'Enter a grammar pattern, meaning, or reading...',
  );

  String get search => _get('Tìm kiếm', '検索', 'Search');
  String get clear => _get('Xóa', 'クリア', 'Clear');

  String get grammarSuggestionError => _get(
    'Không thể tải gợi ý:',
    '候補を読み込めません：',
    'Could not load suggestions:',
  );

  String get noGrammarSuggestions => _get(
    'Không tìm thấy gợi ý phù hợp.',
    '該当する候補が見つかりません。',
    'No matching suggestions found.',
  );

  String get jlptLevelFilter =>
      _get('Lọc theo cấp độ JLPT', 'JLPTレベルで絞り込む', 'Filter by JLPT level');

  // Grammar detail page
  String get grammarDetailTitle =>
      _get('Chi tiết ngữ pháp', '文法の詳細', 'Grammar Details');

  String get grammarSaveToGroup =>
      _get('Lưu vào nhóm', 'グループに保存', 'Save to Group');

  String get grammarLoadError =>
      _get('Không thể tải dữ liệu:', 'データを読み込めません：', 'Could not load data:');

  String get grammarNotFound => _get(
    'Không tìm thấy dữ liệu ngữ pháp.',
    '文法データが見つかりません。',
    'Grammar data not found.',
  );

  String get grammarMeaning => _get('Ý nghĩa', '意味', 'Meaning');

  String get grammarFormation => _get('Cấu trúc', '接続・形', 'Formation');

  String get grammarExamples => _get('Ví dụ', '例文', 'Examples');

  String get grammarNotes => _get('Ghi chú', '注意点', 'Notes');

  String get grammarTags => _get('Thẻ', 'タグ', 'Tags');

  // Save Grammar Dialog

  String get manageSavedGroups =>
      _get('Quản lý nhóm đã lưu', '保存済みグループの管理', 'Manage Saved Groups');

  String get createNewGroup =>
      _get('Tạo nhóm mới', '新しいグループを作成', 'Create New Group');

  String get groupName => _get('Tên nhóm', 'グループ名', 'Group Name');

  String get groupNameHint =>
      _get('Ví dụ: JLPT N2', '例：JLPT N2', 'Example: JLPT N2');

  String get cancel => _get('Hủy', 'キャンセル', 'Cancel');

  String get create => _get('Tạo', '作成', 'Create');

  String get close => _get('Đóng', '閉じる', 'Close');

  String get save => _get('Lưu', '保存', 'Save');

  String get removeFromGroups =>
      _get('Gỡ khỏi nhóm', 'グループから削除', 'Remove from Groups');

  String get selectGroupsToSaveGrammar => _get(
    'Chọn nhóm muốn lưu ngữ pháp:',
    '文法を保存するグループを選択してください：',
    'Select groups to save this grammar:',
  );

  String get noGroupsYet => _get(
    'Bạn chưa có nhóm nào. Hãy tạo nhóm mới.',
    'グループがまだありません。新しいグループを作成してください。',
    'You have no groups yet. Create a new group.',
  );

  String get groupsUpdated => _get(
    'Đã cập nhật các nhóm thành công!',
    'グループを更新しました！',
    'Groups updated successfully!',
  );

  String get grammarRemovedFromGroups => _get(
    'Đã gỡ ngữ pháp khỏi nhóm thành công!',
    '文法をグループから削除しました！',
    'Grammar removed from groups successfully!',
  );

  String get grammarSavedToGroups => _get(
    'Đã lưu ngữ pháp vào nhóm thành công!',
    '文法をグループに保存しました！',
    'Grammar saved to groups successfully!',
  );

  String get grammarSaveError => _get(
    'Không thể tải dữ liệu nhóm ngữ pháp',
    '文法グループのデータを読み込めません',
    'Could not load grammar group data',
  );

  // Vocabulary words page
  String get review => _get('Ôn tập', '復習', 'Review');
  String get refresh => _get('Làm mới', '更新', 'Refresh');
  String get noSavedItems => _get(
    'Chưa có mục nào được lưu.',
    '保存された項目はありません。',
    'No saved items yet.',
  );
  String get noData => _get('Không có dữ liệu', 'データがありません', 'No data');
  String get noMeaning =>
      _get('Chưa có nghĩa', '意味がありません', 'No meaning available');
  String get grammarTitle => _get('Ngữ pháp', '文法', 'Grammar');
  String get vocabularyTitle => _get('Từ vựng', '単語', 'Vocabulary');
  String get removeFromGroupSuccess => _get(
    'Đã xóa mục khỏi nhóm.',
    'グループから項目を削除しました。',
    'Item removed from group.',
  );
  String get manageGroups => _get('Quản lý nhóm', 'グループを管理', 'Manage groups');
  String get reviewTitle => _get('Ôn tập', '復習', 'Review');

  String get allLevels => _get('Tất cả', 'すべて', 'All');

  // Flashcard Result Page
  String get flashcardResultTitle =>
      _get('Kết quả ôn tập', '復習結果', 'Review Results');

  String get reviewCompleted =>
      _get('Hoàn thành ôn tập!', '復習完了！', 'Review Completed!');

  String get reviewedCards =>
      _get('Bạn đã ôn tập', '復習したカード数：', 'You reviewed');

  String get yourResult => _get('Kết quả của bạn', 'あなたの結果', 'Your Results');

  String get notRemembered => _get('Chưa thuộc', 'まだ覚えていない', 'Not Remembered');

  String get rememberedVaguely =>
      _get('Thuộc lơ mơ', '少し覚えている', 'Remembered Vaguely');

  String get remembered => _get('Đã thuộc', '覚えた', 'Remembered');

  String get cardsUnit => _get('thẻ', '枚', 'cards');

  String get finish => _get('Hoàn thành', '完了', 'Finish');

  String get reviewAgain => _get('Ôn tập lại', 'もう一度復習', 'Review Again');

  // Vocabulary groups page
  String get savedData => _get('Dữ liệu đã lưu', '保存したデータ', 'Saved Data');

  String get allSavedItems =>
      _get('Tất cả mục đã lưu', '保存したすべての項目', 'All Saved Items');

  String get myGroups => _get('Nhóm của tôi', 'マイグループ', 'My Groups');

  String get createGroup => _get('Tạo nhóm', 'グループを作成', 'Create Group');

  String get createVocabularyGroup =>
      _get('Tạo nhóm từ vựng', '単語グループを作成', 'Create Vocabulary Group');

  String get groupDescription =>
      _get('Mô tả (không bắt buộc)', '説明（任意）', 'Description (optional)');

  String get enterGroupName => _get(
    'Vui lòng nhập tên nhóm.',
    'グループ名を入力してください。',
    'Please enter a group name.',
  );

  String get renameGroup => _get('Đổi tên nhóm', 'グループ名を変更', 'Rename Group');

  String get newGroupName => _get('Tên nhóm mới', '新しいグループ名', 'New Group Name');

  String get groupNameRequired => _get(
    'Tên nhóm không được để trống.',
    'グループ名を空にすることはできません。',
    'Group name cannot be empty.',
  );

  String get deleteGroup => _get('Xóa nhóm', 'グループを削除', 'Delete Group');

  String get deleteGroupQuestion =>
      _get('Xóa nhóm?', 'グループを削除しますか？', 'Delete Group?');

  String get confirmDeleteGroup => _get(
    'Bạn có chắc muốn xóa nhóm',
    '次のグループを削除してもよろしいですか：',
    'Are you sure you want to delete the group',
  );

  String get groupNotNamed =>
      _get('Nhóm chưa đặt tên', '名前のないグループ', 'Unnamed Group');

  String get options => _get('Tùy chọn', 'オプション', 'Options');

  String get rename => _get('Đổi tên', '名前を変更', 'Rename');

  String get delete => _get('Xóa', '削除', 'Delete');

  String get saveCount => _get('mục đã lưu', '件保存済み', 'items saved');

  String get itemCount => _get('mục', '件', 'items');

  String get noVocabularyGroups => _get(
    'Bạn chưa có nhóm từ vựng nào.',
    '単語グループはまだありません。',
    'You have no vocabulary groups yet.',
  );

  String get createFirstGroup => _get(
    'Hãy tạo nhóm đầu tiên!',
    '最初のグループを作成しましょう！',
    'Create your first group!',
  );

  String get dateUnavailable => _get('--/--/----', '--/--/----', '--/--/----');

  // Lookup history
  String get lookupHistory => _get('Lịch sử tra cứu', '検索履歴', 'Search History');

  String get loginToViewHistory => _get(
    'Đăng nhập để xem lịch sử tra cứu.',
    'ログインして検索履歴を確認してください。',
    'Log in to view your search history.',
  );

  String get historyLoadFailed => _get(
    'Không thể tải lịch sử tra cứu.',
    '検索履歴を読み込めません。',
    'Could not load search history.',
  );

  String get noSearchHistory => _get(
    'Bạn chưa có lịch sử tra cứu.',
    '検索履歴はまだありません。',
    'You have no search history yet.',
  );

  String get recentSearches =>
      _get('Tra cứu gần đây', '最近の検索', 'Recent Searches');

  String get viewMore => _get('Xem thêm', 'もっと見る', 'View More');

  String get noSuggestions =>
      _get('Không tìm thấy gợi ý.', '候補が見つかりません。', 'No suggestions found.');

  // Lookup history

  String get retry => _get('Thử lại', '再試行', 'Retry');

  // Save Vocabulary Dialog
  // Vocabulary Section
  String get changeVocabulary =>
      _get('Đổi từ vựng', '単語を変更', 'Change vocabulary');

  String get vocabularyLoadError => _get(
    'Không thể tải từ vựng.',
    '単語を読み込めません。',
    'Could not load vocabulary.',
  );

  String get noVocabularyToDisplay => _get(
    'Chưa có từ vựng để hiển thị.',
    '表示できる単語がありません。',
    'No vocabulary to display.',
  );
  String get manageVocabularyGroups =>
      _get('Quản lý nhóm từ vựng', '単語グループを管理', 'Manage Vocabulary Groups');

  String get selectGroupsToSaveVocabulary => _get(
    'Chọn nhóm muốn lưu từ:',
    '単語を保存するグループを選択してください：',
    'Select groups to save this word:',
  );

  String get vocabularySavedToGroups => _get(
    'Đã lưu từ vào nhóm thành công!',
    '単語をグループに保存しました！',
    'Word saved to groups successfully!',
  );

  String get vocabularyRemovedFromGroups => _get(
    'Đã gỡ từ khỏi nhóm thành công!',
    '単語をグループから削除しました！',
    'Word removed from groups successfully!',
  );

  String get vocabularyGroupsUpdated => _get(
    'Đã cập nhật các nhóm thành công!',
    'グループを更新しました！',
    'Groups updated successfully!',
  );

  String get invalidVocabularyId => _get(
    'Từ vựng không có ID hợp lệ.',
    '単語のIDが無効です。',
    'The vocabulary ID is invalid.',
  );

  String get vocabularyGroupsSaved => _get(
    'Đã cập nhật nhóm từ vựng!',
    '単語グループを更新しました！',
    'Vocabulary groups updated!',
  );

  // Flashcard
  String get noFlashcards => _get(
    'Không có thẻ nào để ôn tập.',
    '復習するカードがありません。',
    'No flashcards to review.',
  );

  String get noGrammarPattern =>
      _get('Không có mẫu ngữ pháp', '文法パターンがありません', 'No grammar pattern');

  String get noWord => _get('Không có từ', '単語がありません', 'No word available');

  String get grammarFormationLabel => _get('Cấu trúc:', '接続・形：', 'Formation:');

  String get cardMeaning => _get('Ý nghĩa', '意味', 'Meaning');

  String get rememberThisWord =>
      _get('Hãy nhớ từ này', 'この単語を覚えましょう', 'Remember this word');

  String get tapToSeeFront =>
      _get('Chạm để xem mặt trước', 'タップして表面を見る', 'Tap to see the front');

  String get tapToSeeMeaning => _get(
    'Chạm vào thẻ để xem nghĩa',
    'タップして意味を見る',
    'Tap the card to see the meaning',
  );

  String get goBack => _get('Quay lại', '戻る', 'Back');

  String get howWellRemember => _get(
    'Bạn nhớ được thẻ này đến mức nào?',
    'このカードをどのくらい覚えていますか？',
    'How well do you remember this card?',
  );

  // Translation Page
  String get autoDetect => _get('Tự động nhận diện', '自動検出', 'Auto Detect');

  String get unknownLanguage => _get('Không xác định', '不明', 'Unknown');

  String get vietnamese => _get('Tiếng Việt', 'ベトナム語', 'Vietnamese');

  String get english => _get('Tiếng Anh', '英語', 'English');

  String get originalText => _get('Văn bản gốc', '原文', 'Original Text');

  String get translatedText => _get('Bản dịch', '翻訳', 'Translation');

  String get detectedLanguage => _get('Đã nhận diện:', '検出された言語：', 'Detected:');

  String get enterTextToTranslate => _get(
    'Nhập văn bản cần dịch...',
    '翻訳する文章を入力してください...',
    'Enter text to translate...',
  );

  String get translateText => _get('Dịch văn bản', '翻訳する', 'Translate Text');

  String get translationPlaceholder => _get(
    'Bản dịch sẽ xuất hiện ở đây...',
    'ここに翻訳が表示されます...',
    'Translation will appear here...',
  );

  String get changeLanguage =>
      _get('Đổi ngôn ngữ', '言語を切り替える', 'Swap Languages');

  String get copy => _get('Sao chép', 'コピー', 'Copy');

  String get copiedText =>
      _get('Đã sao chép văn bản.', 'テキストをコピーしました。', 'Text copied.');

  String get translationPageTitle =>
      _get('Dịch văn bản', 'テキスト翻訳', 'Text Translation');

  String get translationPageDescription => _get(
    'Dịch nhanh giữa tiếng Nhật, tiếng Anh và tiếng Việt.',
    '日本語・英語・ベトナム語をすばやく翻訳できます。',
    'Translate quickly between Japanese, English, and Vietnamese.',
  );

  String get enterTextError => _get(
    'Vui lòng nhập nội dung cần dịch.',
    '翻訳する文章を入力してください。',
    'Please enter text to translate.',
  );

  String get sameLanguageError => _get(
    'Ngôn ngữ nguồn và đích không được giống nhau.',
    '翻訳元と翻訳先の言語を同じにすることはできません。',
    'Source and target languages must be different.',
  );

  String get translationResultError => _get(
    'Không nhận được kết quả dịch.',
    '翻訳結果を取得できませんでした。',
    'Could not receive the translation result.',
  );

  String get translating =>
      _get('Đang dịch văn bản...', '翻訳中...', 'Translating...');

  //Search
  String get searching => _get('Đang tìm kiếm...', '検索中...', 'Searching...');

  String get searchError => _get(
    'Đã xảy ra lỗi khi tìm kiếm.',
    '検索中にエラーが発生しました。',
    'An error occurred while searching.',
  );

  String get noSearchResults =>
      _get('Không tìm thấy kết quả.', '検索結果が見つかりませんでした。', 'No results found.');

  String get filterByJlpt =>
      _get('Lọc theo cấp độ JLPT', 'JLPTレベルで絞り込む', 'Filter by JLPT level');

      String get loadGroupsFailed => _get(
  'Không thể tải danh sách nhóm. Vui lòng thử lại.',
  'グループ一覧を読み込めませんでした。もう一度お試しください。',
  'Could not load groups. Please try again.',
);

String get createGroupFailed => _get(
  'Không thể tạo nhóm. Vui lòng thử lại.',
  'グループを作成できませんでした。もう一度お試しください。',
  'Could not create the group. Please try again.',
);

String get saveGroupsFailed => _get(
  'Không thể lưu thay đổi. Vui lòng thử lại.',
  '変更を保存できませんでした。もう一度お試しください。',
  'Could not save changes. Please try again.',
);

  
  String _get(String vi, String ja, String en) {
    switch (language) {
      case AppLanguage.vi:
        return vi;
      case AppLanguage.ja:
        return ja;
      case AppLanguage.en:
        return en;

      // Tạm thời dùng tiếng Việt làm ngôn ngữ dự phòng.
      // Sẽ thay bằng bản dịch thực tế trong giai đoạn localization.
      case AppLanguage.ko:
      case AppLanguage.zhCN:
      case AppLanguage.fr:
      case AppLanguage.th:
      case AppLanguage.my:
      case AppLanguage.bn:
      case AppLanguage.si:
      case AppLanguage.mn:
        return vi;
    }
  }

}
