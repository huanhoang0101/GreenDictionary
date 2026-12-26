import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'generated_app_localizations_en.dart';
import 'generated_app_localizations_ja.dart';
import 'generated_app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of GeneratedAppLocalizations
/// returned by `GeneratedAppLocalizations.of(context)`.
///
/// Applications need to include `GeneratedAppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/generated_app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: GeneratedAppLocalizations.localizationsDelegates,
///   supportedLocales: GeneratedAppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the GeneratedAppLocalizations.supportedLocales
/// property.
abstract class GeneratedAppLocalizations {
  GeneratedAppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static GeneratedAppLocalizations? of(BuildContext context) {
    return Localizations.of<GeneratedAppLocalizations>(
      context,
      GeneratedAppLocalizations,
    );
  }

  static const LocalizationsDelegate<GeneratedAppLocalizations> delegate =
      _GeneratedAppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('vi'),
  ];

  /// No description provided for @appName.
  ///
  /// In ja, this message translates to:
  /// **'日本語辞典'**
  String get appName;

  /// No description provided for @dictionary.
  ///
  /// In ja, this message translates to:
  /// **'辞書'**
  String get dictionary;

  /// No description provided for @kanji.
  ///
  /// In ja, this message translates to:
  /// **'漢字'**
  String get kanji;

  /// No description provided for @grammar.
  ///
  /// In ja, this message translates to:
  /// **'文法'**
  String get grammar;

  /// No description provided for @practice.
  ///
  /// In ja, this message translates to:
  /// **'練習'**
  String get practice;

  /// No description provided for @login.
  ///
  /// In ja, this message translates to:
  /// **'ログイン'**
  String get login;

  /// No description provided for @register.
  ///
  /// In ja, this message translates to:
  /// **'新規登録'**
  String get register;

  /// No description provided for @email.
  ///
  /// In ja, this message translates to:
  /// **'メールアドレス'**
  String get email;

  /// No description provided for @password.
  ///
  /// In ja, this message translates to:
  /// **'パスワード'**
  String get password;

  /// No description provided for @searchWords.
  ///
  /// In ja, this message translates to:
  /// **'単語検索'**
  String get searchWords;

  /// No description provided for @savedWords.
  ///
  /// In ja, this message translates to:
  /// **'保存した単語'**
  String get savedWords;

  /// No description provided for @translate.
  ///
  /// In ja, this message translates to:
  /// **'翻訳'**
  String get translate;

  /// No description provided for @mockExam.
  ///
  /// In ja, this message translates to:
  /// **'模擬試験'**
  String get mockExam;

  /// No description provided for @account.
  ///
  /// In ja, this message translates to:
  /// **'アカウント'**
  String get account;

  /// No description provided for @dashboard.
  ///
  /// In ja, this message translates to:
  /// **'ダッシュボード'**
  String get dashboard;

  /// No description provided for @profile.
  ///
  /// In ja, this message translates to:
  /// **'プロフィール'**
  String get profile;

  /// No description provided for @logoutSuccess.
  ///
  /// In ja, this message translates to:
  /// **'ログアウトしました。'**
  String get logoutSuccess;

  /// No description provided for @logoutFailed.
  ///
  /// In ja, this message translates to:
  /// **'ログアウトに失敗しました。もう一度お試しください。'**
  String get logoutFailed;

  /// No description provided for @personalProfile.
  ///
  /// In ja, this message translates to:
  /// **'プロフィール'**
  String get personalProfile;

  /// No description provided for @accountInformation.
  ///
  /// In ja, this message translates to:
  /// **'アカウント情報'**
  String get accountInformation;

  /// No description provided for @fullNameHint.
  ///
  /// In ja, this message translates to:
  /// **'氏名を入力してください'**
  String get fullNameHint;

  /// No description provided for @saveChanges.
  ///
  /// In ja, this message translates to:
  /// **'変更を保存'**
  String get saveChanges;

  /// No description provided for @enterFullName.
  ///
  /// In ja, this message translates to:
  /// **'氏名を入力してください。'**
  String get enterFullName;

  /// No description provided for @profileUpdated.
  ///
  /// In ja, this message translates to:
  /// **'プロフィールを更新しました！'**
  String get profileUpdated;

  /// No description provided for @profileUpdateFailed.
  ///
  /// In ja, this message translates to:
  /// **'更新に失敗しました：'**
  String get profileUpdateFailed;

  /// No description provided for @avatarUpdated.
  ///
  /// In ja, this message translates to:
  /// **'プロフィール画像を更新しました！'**
  String get avatarUpdated;

  /// No description provided for @avatarUploadFailed.
  ///
  /// In ja, this message translates to:
  /// **'画像をアップロードできません：'**
  String get avatarUploadFailed;

  /// No description provided for @profileLoadFailed.
  ///
  /// In ja, this message translates to:
  /// **'プロフィールを読み込めません：'**
  String get profileLoadFailed;

  /// No description provided for @logoutFailedShort.
  ///
  /// In ja, this message translates to:
  /// **'ログアウトに失敗しました。'**
  String get logoutFailedShort;

  /// No description provided for @welcomeBack.
  ///
  /// In ja, this message translates to:
  /// **'おかえりなさい'**
  String get welcomeBack;

  /// No description provided for @helloUser.
  ///
  /// In ja, this message translates to:
  /// **'こんにちは'**
  String get helloUser;

  /// No description provided for @learningOverview.
  ///
  /// In ja, this message translates to:
  /// **'学習の概要'**
  String get learningOverview;

  /// No description provided for @savedVocabulary.
  ///
  /// In ja, this message translates to:
  /// **'保存した単語'**
  String get savedVocabulary;

  /// No description provided for @loginToView.
  ///
  /// In ja, this message translates to:
  /// **'ログインして確認'**
  String get loginToView;

  /// No description provided for @vocabularyUnit.
  ///
  /// In ja, this message translates to:
  /// **'語'**
  String get vocabularyUnit;

  /// No description provided for @studyStreak.
  ///
  /// In ja, this message translates to:
  /// **'連続学習日数'**
  String get studyStreak;

  /// No description provided for @consecutiveDays.
  ///
  /// In ja, this message translates to:
  /// **'日連続'**
  String get consecutiveDays;

  /// No description provided for @jlptProgress.
  ///
  /// In ja, this message translates to:
  /// **'JLPTの進捗'**
  String get jlptProgress;

  /// No description provided for @completed.
  ///
  /// In ja, this message translates to:
  /// **'完了'**
  String get completed;

  /// No description provided for @learningTools.
  ///
  /// In ja, this message translates to:
  /// **'学習ツール'**
  String get learningTools;

  /// No description provided for @manageAccountDescription.
  ///
  /// In ja, this message translates to:
  /// **'名前、プロフィール画像、個人情報を管理'**
  String get manageAccountDescription;

  /// No description provided for @dictionaryFeature.
  ///
  /// In ja, this message translates to:
  /// **'辞書'**
  String get dictionaryFeature;

  /// No description provided for @flashcardFeature.
  ///
  /// In ja, this message translates to:
  /// **'単語カード'**
  String get flashcardFeature;

  /// No description provided for @comingSoon.
  ///
  /// In ja, this message translates to:
  /// **'は今後追加予定です。'**
  String get comingSoon;

  /// No description provided for @loginToManageSavedWords.
  ///
  /// In ja, this message translates to:
  /// **'ログインして保存した単語を管理'**
  String get loginToManageSavedWords;

  /// No description provided for @jlptMockExam.
  ///
  /// In ja, this message translates to:
  /// **'JLPT模擬試験'**
  String get jlptMockExam;

  /// No description provided for @jlptMockExamDescription.
  ///
  /// In ja, this message translates to:
  /// **'JLPT模擬試験機能は今後追加予定です。'**
  String get jlptMockExamDescription;

  /// No description provided for @confirmPassword.
  ///
  /// In ja, this message translates to:
  /// **'パスワードの確認'**
  String get confirmPassword;

  /// No description provided for @forgotPassword.
  ///
  /// In ja, this message translates to:
  /// **'パスワードを忘れた場合'**
  String get forgotPassword;

  /// No description provided for @noAccount.
  ///
  /// In ja, this message translates to:
  /// **'アカウントをお持ちでない方'**
  String get noAccount;

  /// No description provided for @haveAccount.
  ///
  /// In ja, this message translates to:
  /// **'アカウントをお持ちの方'**
  String get haveAccount;

  /// No description provided for @logout.
  ///
  /// In ja, this message translates to:
  /// **'ログアウト'**
  String get logout;

  /// No description provided for @loginSubtitle.
  ///
  /// In ja, this message translates to:
  /// **'ログインして日本語学習を続けましょう'**
  String get loginSubtitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In ja, this message translates to:
  /// **'学習記録を保存するためにアカウントを作成しましょう'**
  String get registerSubtitle;

  /// No description provided for @fullName.
  ///
  /// In ja, this message translates to:
  /// **'氏名'**
  String get fullName;

  /// No description provided for @loginSuccess.
  ///
  /// In ja, this message translates to:
  /// **'ログインしました'**
  String get loginSuccess;

  /// No description provided for @registerSuccess.
  ///
  /// In ja, this message translates to:
  /// **'登録が完了しました'**
  String get registerSuccess;

  /// No description provided for @authError.
  ///
  /// In ja, this message translates to:
  /// **'エラーが発生しました。もう一度お試しください。'**
  String get authError;

  /// No description provided for @invalidEmail.
  ///
  /// In ja, this message translates to:
  /// **'メールアドレスが正しくありません'**
  String get invalidEmail;

  /// No description provided for @passwordTooShort.
  ///
  /// In ja, this message translates to:
  /// **'パスワードは6文字以上必要です'**
  String get passwordTooShort;

  /// No description provided for @passwordMismatch.
  ///
  /// In ja, this message translates to:
  /// **'パスワードが一致しません'**
  String get passwordMismatch;

  /// No description provided for @invalidCredentials.
  ///
  /// In ja, this message translates to:
  /// **'メールアドレスまたはパスワードが正しくありません。'**
  String get invalidCredentials;

  /// No description provided for @heroTitle.
  ///
  /// In ja, this message translates to:
  /// **'日本語学習を一緒に頑張りましょう'**
  String get heroTitle;

  /// No description provided for @heroSubtitle.
  ///
  /// In ja, this message translates to:
  /// **'単語検索、漢字学習、JLPT対策'**
  String get heroSubtitle;

  /// No description provided for @searchHint.
  ///
  /// In ja, this message translates to:
  /// **'日本語または英語を入力してください...'**
  String get searchHint;

  /// No description provided for @searchButton.
  ///
  /// In ja, this message translates to:
  /// **'検索'**
  String get searchButton;

  /// No description provided for @featuresTitle.
  ///
  /// In ja, this message translates to:
  /// **'学習機能'**
  String get featuresTitle;

  /// No description provided for @dailyVocabulary.
  ///
  /// In ja, this message translates to:
  /// **'今日の単語'**
  String get dailyVocabulary;

  /// No description provided for @footerDescription.
  ///
  /// In ja, this message translates to:
  /// **'日本語学習をサポートする辞書アプリ'**
  String get footerDescription;

  /// No description provided for @footerCopyright.
  ///
  /// In ja, this message translates to:
  /// **'© 2026 Nihongo Dictionary. All rights reserved.'**
  String get footerCopyright;

  /// No description provided for @featureDictionaryTitle.
  ///
  /// In ja, this message translates to:
  /// **'辞書'**
  String get featureDictionaryTitle;

  /// No description provided for @featureDictionaryDescription.
  ///
  /// In ja, this message translates to:
  /// **'日本語・英語の単語を検索'**
  String get featureDictionaryDescription;

  /// No description provided for @featureKanjiTitle.
  ///
  /// In ja, this message translates to:
  /// **'漢字'**
  String get featureKanjiTitle;

  /// No description provided for @featureKanjiDescription.
  ///
  /// In ja, this message translates to:
  /// **'漢字と読み方を学ぶ'**
  String get featureKanjiDescription;

  /// No description provided for @featureGrammarTitle.
  ///
  /// In ja, this message translates to:
  /// **'文法'**
  String get featureGrammarTitle;

  /// No description provided for @featureGrammarDescription.
  ///
  /// In ja, this message translates to:
  /// **'日本語の文法を学ぶ'**
  String get featureGrammarDescription;

  /// No description provided for @featureJlptTitle.
  ///
  /// In ja, this message translates to:
  /// **'JLPT'**
  String get featureJlptTitle;

  /// No description provided for @featureJlptDescription.
  ///
  /// In ja, this message translates to:
  /// **'N5からN1までの試験対策'**
  String get featureJlptDescription;

  /// No description provided for @featureFlashcardTitle.
  ///
  /// In ja, this message translates to:
  /// **'単語カード'**
  String get featureFlashcardTitle;

  /// No description provided for @featureFlashcardDescription.
  ///
  /// In ja, this message translates to:
  /// **'単語を効率よく覚える'**
  String get featureFlashcardDescription;

  /// No description provided for @featureVocabularyTitle.
  ///
  /// In ja, this message translates to:
  /// **'単語帳'**
  String get featureVocabularyTitle;

  /// No description provided for @featureVocabularyDescription.
  ///
  /// In ja, this message translates to:
  /// **'お気に入りの単語を保存'**
  String get featureVocabularyDescription;

  /// No description provided for @vocabularyMeaning1.
  ///
  /// In ja, this message translates to:
  /// **'勉強すること'**
  String get vocabularyMeaning1;

  /// No description provided for @vocabularyMeaning2.
  ///
  /// In ja, this message translates to:
  /// **'経験'**
  String get vocabularyMeaning2;

  /// No description provided for @vocabularyMeaning3.
  ///
  /// In ja, this message translates to:
  /// **'挑戦'**
  String get vocabularyMeaning3;

  /// No description provided for @vocabularyExample1.
  ///
  /// In ja, this message translates to:
  /// **'日本語を勉強しています。'**
  String get vocabularyExample1;

  /// No description provided for @vocabularyExample2.
  ///
  /// In ja, this message translates to:
  /// **'いい経験になりました。'**
  String get vocabularyExample2;

  /// No description provided for @vocabularyExample3.
  ///
  /// In ja, this message translates to:
  /// **'新しいことに挑戦します。'**
  String get vocabularyExample3;

  /// No description provided for @grammarSearchTitle.
  ///
  /// In ja, this message translates to:
  /// **'日本語文法を検索'**
  String get grammarSearchTitle;

  /// No description provided for @grammarSearchDescription.
  ///
  /// In ja, this message translates to:
  /// **'JLPT N5〜N1の文法項目を検索して学習できます。'**
  String get grammarSearchDescription;

  /// No description provided for @grammarSearchHint.
  ///
  /// In ja, this message translates to:
  /// **'文法、意味、読み方を入力してください...'**
  String get grammarSearchHint;

  /// No description provided for @search.
  ///
  /// In ja, this message translates to:
  /// **'検索'**
  String get search;

  /// No description provided for @clear.
  ///
  /// In ja, this message translates to:
  /// **'クリア'**
  String get clear;

  /// No description provided for @grammarSuggestionError.
  ///
  /// In ja, this message translates to:
  /// **'候補を読み込めません：'**
  String get grammarSuggestionError;

  /// No description provided for @noGrammarSuggestions.
  ///
  /// In ja, this message translates to:
  /// **'該当する候補が見つかりません。'**
  String get noGrammarSuggestions;

  /// No description provided for @jlptLevelFilter.
  ///
  /// In ja, this message translates to:
  /// **'JLPTレベルで絞り込む'**
  String get jlptLevelFilter;

  /// No description provided for @grammarDetailTitle.
  ///
  /// In ja, this message translates to:
  /// **'文法の詳細'**
  String get grammarDetailTitle;

  /// No description provided for @grammarSaveToGroup.
  ///
  /// In ja, this message translates to:
  /// **'グループに保存'**
  String get grammarSaveToGroup;

  /// No description provided for @grammarLoadError.
  ///
  /// In ja, this message translates to:
  /// **'データを読み込めません：'**
  String get grammarLoadError;

  /// No description provided for @grammarNotFound.
  ///
  /// In ja, this message translates to:
  /// **'文法データが見つかりません。'**
  String get grammarNotFound;

  /// No description provided for @grammarMeaning.
  ///
  /// In ja, this message translates to:
  /// **'意味'**
  String get grammarMeaning;

  /// No description provided for @grammarFormation.
  ///
  /// In ja, this message translates to:
  /// **'接続・形'**
  String get grammarFormation;

  /// No description provided for @grammarExamples.
  ///
  /// In ja, this message translates to:
  /// **'例文'**
  String get grammarExamples;

  /// No description provided for @grammarNotes.
  ///
  /// In ja, this message translates to:
  /// **'注意点'**
  String get grammarNotes;

  /// No description provided for @grammarTags.
  ///
  /// In ja, this message translates to:
  /// **'タグ'**
  String get grammarTags;

  /// No description provided for @manageSavedGroups.
  ///
  /// In ja, this message translates to:
  /// **'保存済みグループの管理'**
  String get manageSavedGroups;

  /// No description provided for @createNewGroup.
  ///
  /// In ja, this message translates to:
  /// **'新しいグループを作成'**
  String get createNewGroup;

  /// No description provided for @groupName.
  ///
  /// In ja, this message translates to:
  /// **'グループ名'**
  String get groupName;

  /// No description provided for @groupNameHint.
  ///
  /// In ja, this message translates to:
  /// **'例：JLPT N2'**
  String get groupNameHint;

  /// No description provided for @cancel.
  ///
  /// In ja, this message translates to:
  /// **'キャンセル'**
  String get cancel;

  /// No description provided for @create.
  ///
  /// In ja, this message translates to:
  /// **'作成'**
  String get create;

  /// No description provided for @close.
  ///
  /// In ja, this message translates to:
  /// **'閉じる'**
  String get close;

  /// No description provided for @save.
  ///
  /// In ja, this message translates to:
  /// **'保存'**
  String get save;

  /// No description provided for @removeFromGroups.
  ///
  /// In ja, this message translates to:
  /// **'グループから削除'**
  String get removeFromGroups;

  /// No description provided for @selectGroupsToSaveGrammar.
  ///
  /// In ja, this message translates to:
  /// **'文法を保存するグループを選択してください：'**
  String get selectGroupsToSaveGrammar;

  /// No description provided for @noGroupsYet.
  ///
  /// In ja, this message translates to:
  /// **'グループがまだありません。新しいグループを作成してください。'**
  String get noGroupsYet;

  /// No description provided for @groupsUpdated.
  ///
  /// In ja, this message translates to:
  /// **'グループを更新しました！'**
  String get groupsUpdated;

  /// No description provided for @grammarRemovedFromGroups.
  ///
  /// In ja, this message translates to:
  /// **'文法をグループから削除しました！'**
  String get grammarRemovedFromGroups;

  /// No description provided for @grammarSavedToGroups.
  ///
  /// In ja, this message translates to:
  /// **'文法をグループに保存しました！'**
  String get grammarSavedToGroups;

  /// No description provided for @grammarSaveError.
  ///
  /// In ja, this message translates to:
  /// **'文法グループのデータを読み込めません'**
  String get grammarSaveError;

  /// No description provided for @review.
  ///
  /// In ja, this message translates to:
  /// **'復習'**
  String get review;

  /// No description provided for @refresh.
  ///
  /// In ja, this message translates to:
  /// **'更新'**
  String get refresh;

  /// No description provided for @noSavedItems.
  ///
  /// In ja, this message translates to:
  /// **'保存された項目はありません。'**
  String get noSavedItems;

  /// No description provided for @noData.
  ///
  /// In ja, this message translates to:
  /// **'データがありません'**
  String get noData;

  /// No description provided for @noMeaning.
  ///
  /// In ja, this message translates to:
  /// **'意味がありません'**
  String get noMeaning;

  /// No description provided for @grammarTitle.
  ///
  /// In ja, this message translates to:
  /// **'文法'**
  String get grammarTitle;

  /// No description provided for @vocabularyTitle.
  ///
  /// In ja, this message translates to:
  /// **'単語'**
  String get vocabularyTitle;

  /// No description provided for @removeFromGroupSuccess.
  ///
  /// In ja, this message translates to:
  /// **'グループから項目を削除しました。'**
  String get removeFromGroupSuccess;

  /// No description provided for @manageGroups.
  ///
  /// In ja, this message translates to:
  /// **'グループを管理'**
  String get manageGroups;

  /// No description provided for @reviewTitle.
  ///
  /// In ja, this message translates to:
  /// **'復習'**
  String get reviewTitle;

  /// No description provided for @allLevels.
  ///
  /// In ja, this message translates to:
  /// **'すべて'**
  String get allLevels;

  /// No description provided for @flashcardResultTitle.
  ///
  /// In ja, this message translates to:
  /// **'復習結果'**
  String get flashcardResultTitle;

  /// No description provided for @reviewCompleted.
  ///
  /// In ja, this message translates to:
  /// **'復習完了！'**
  String get reviewCompleted;

  /// No description provided for @reviewedCards.
  ///
  /// In ja, this message translates to:
  /// **'復習したカード数：'**
  String get reviewedCards;

  /// No description provided for @yourResult.
  ///
  /// In ja, this message translates to:
  /// **'あなたの結果'**
  String get yourResult;

  /// No description provided for @notRemembered.
  ///
  /// In ja, this message translates to:
  /// **'まだ覚えていない'**
  String get notRemembered;

  /// No description provided for @rememberedVaguely.
  ///
  /// In ja, this message translates to:
  /// **'少し覚えている'**
  String get rememberedVaguely;

  /// No description provided for @remembered.
  ///
  /// In ja, this message translates to:
  /// **'覚えた'**
  String get remembered;

  /// No description provided for @cardsUnit.
  ///
  /// In ja, this message translates to:
  /// **'枚'**
  String get cardsUnit;

  /// No description provided for @finish.
  ///
  /// In ja, this message translates to:
  /// **'完了'**
  String get finish;

  /// No description provided for @reviewAgain.
  ///
  /// In ja, this message translates to:
  /// **'もう一度復習'**
  String get reviewAgain;

  /// No description provided for @savedData.
  ///
  /// In ja, this message translates to:
  /// **'保存したデータ'**
  String get savedData;

  /// No description provided for @allSavedItems.
  ///
  /// In ja, this message translates to:
  /// **'保存したすべての項目'**
  String get allSavedItems;

  /// No description provided for @myGroups.
  ///
  /// In ja, this message translates to:
  /// **'マイグループ'**
  String get myGroups;

  /// No description provided for @createGroup.
  ///
  /// In ja, this message translates to:
  /// **'グループを作成'**
  String get createGroup;

  /// No description provided for @createVocabularyGroup.
  ///
  /// In ja, this message translates to:
  /// **'単語グループを作成'**
  String get createVocabularyGroup;

  /// No description provided for @groupDescription.
  ///
  /// In ja, this message translates to:
  /// **'説明（任意）'**
  String get groupDescription;

  /// No description provided for @enterGroupName.
  ///
  /// In ja, this message translates to:
  /// **'グループ名を入力してください。'**
  String get enterGroupName;

  /// No description provided for @renameGroup.
  ///
  /// In ja, this message translates to:
  /// **'グループ名を変更'**
  String get renameGroup;

  /// No description provided for @newGroupName.
  ///
  /// In ja, this message translates to:
  /// **'新しいグループ名'**
  String get newGroupName;

  /// No description provided for @groupNameRequired.
  ///
  /// In ja, this message translates to:
  /// **'グループ名を空にすることはできません。'**
  String get groupNameRequired;

  /// No description provided for @deleteGroup.
  ///
  /// In ja, this message translates to:
  /// **'グループを削除'**
  String get deleteGroup;

  /// No description provided for @deleteGroupQuestion.
  ///
  /// In ja, this message translates to:
  /// **'グループを削除しますか？'**
  String get deleteGroupQuestion;

  /// No description provided for @confirmDeleteGroup.
  ///
  /// In ja, this message translates to:
  /// **'次のグループを削除してもよろしいですか：'**
  String get confirmDeleteGroup;

  /// No description provided for @groupNotNamed.
  ///
  /// In ja, this message translates to:
  /// **'名前のないグループ'**
  String get groupNotNamed;

  /// No description provided for @options.
  ///
  /// In ja, this message translates to:
  /// **'オプション'**
  String get options;

  /// No description provided for @rename.
  ///
  /// In ja, this message translates to:
  /// **'名前を変更'**
  String get rename;

  /// No description provided for @delete.
  ///
  /// In ja, this message translates to:
  /// **'削除'**
  String get delete;

  /// No description provided for @saveCount.
  ///
  /// In ja, this message translates to:
  /// **'件保存済み'**
  String get saveCount;

  /// No description provided for @itemCount.
  ///
  /// In ja, this message translates to:
  /// **'件'**
  String get itemCount;

  /// No description provided for @noVocabularyGroups.
  ///
  /// In ja, this message translates to:
  /// **'単語グループはまだありません。'**
  String get noVocabularyGroups;

  /// No description provided for @createFirstGroup.
  ///
  /// In ja, this message translates to:
  /// **'最初のグループを作成しましょう！'**
  String get createFirstGroup;

  /// No description provided for @dateUnavailable.
  ///
  /// In ja, this message translates to:
  /// **'--/--/----'**
  String get dateUnavailable;

  /// No description provided for @lookupHistory.
  ///
  /// In ja, this message translates to:
  /// **'検索履歴'**
  String get lookupHistory;

  /// No description provided for @loginToViewHistory.
  ///
  /// In ja, this message translates to:
  /// **'ログインして検索履歴を確認してください。'**
  String get loginToViewHistory;

  /// No description provided for @historyLoadFailed.
  ///
  /// In ja, this message translates to:
  /// **'検索履歴を読み込めません。'**
  String get historyLoadFailed;

  /// No description provided for @noSearchHistory.
  ///
  /// In ja, this message translates to:
  /// **'検索履歴はまだありません。'**
  String get noSearchHistory;

  /// No description provided for @recentSearches.
  ///
  /// In ja, this message translates to:
  /// **'最近の検索'**
  String get recentSearches;

  /// No description provided for @viewMore.
  ///
  /// In ja, this message translates to:
  /// **'もっと見る'**
  String get viewMore;

  /// No description provided for @noSuggestions.
  ///
  /// In ja, this message translates to:
  /// **'候補が見つかりません。'**
  String get noSuggestions;

  /// No description provided for @retry.
  ///
  /// In ja, this message translates to:
  /// **'再試行'**
  String get retry;

  /// No description provided for @changeVocabulary.
  ///
  /// In ja, this message translates to:
  /// **'単語を変更'**
  String get changeVocabulary;

  /// No description provided for @vocabularyLoadError.
  ///
  /// In ja, this message translates to:
  /// **'単語を読み込めません。'**
  String get vocabularyLoadError;

  /// No description provided for @noVocabularyToDisplay.
  ///
  /// In ja, this message translates to:
  /// **'表示できる単語がありません。'**
  String get noVocabularyToDisplay;

  /// No description provided for @manageVocabularyGroups.
  ///
  /// In ja, this message translates to:
  /// **'単語グループを管理'**
  String get manageVocabularyGroups;

  /// No description provided for @selectGroupsToSaveVocabulary.
  ///
  /// In ja, this message translates to:
  /// **'単語を保存するグループを選択してください：'**
  String get selectGroupsToSaveVocabulary;

  /// No description provided for @vocabularySavedToGroups.
  ///
  /// In ja, this message translates to:
  /// **'単語をグループに保存しました！'**
  String get vocabularySavedToGroups;

  /// No description provided for @vocabularyRemovedFromGroups.
  ///
  /// In ja, this message translates to:
  /// **'単語をグループから削除しました！'**
  String get vocabularyRemovedFromGroups;

  /// No description provided for @vocabularyGroupsUpdated.
  ///
  /// In ja, this message translates to:
  /// **'グループを更新しました！'**
  String get vocabularyGroupsUpdated;

  /// No description provided for @invalidVocabularyId.
  ///
  /// In ja, this message translates to:
  /// **'単語のIDが無効です。'**
  String get invalidVocabularyId;

  /// No description provided for @vocabularyGroupsSaved.
  ///
  /// In ja, this message translates to:
  /// **'単語グループを更新しました！'**
  String get vocabularyGroupsSaved;

  /// No description provided for @noFlashcards.
  ///
  /// In ja, this message translates to:
  /// **'復習するカードがありません。'**
  String get noFlashcards;

  /// No description provided for @noGrammarPattern.
  ///
  /// In ja, this message translates to:
  /// **'文法パターンがありません'**
  String get noGrammarPattern;

  /// No description provided for @noWord.
  ///
  /// In ja, this message translates to:
  /// **'単語がありません'**
  String get noWord;

  /// No description provided for @grammarFormationLabel.
  ///
  /// In ja, this message translates to:
  /// **'接続・形：'**
  String get grammarFormationLabel;

  /// No description provided for @cardMeaning.
  ///
  /// In ja, this message translates to:
  /// **'意味'**
  String get cardMeaning;

  /// No description provided for @rememberThisWord.
  ///
  /// In ja, this message translates to:
  /// **'この単語を覚えましょう'**
  String get rememberThisWord;

  /// No description provided for @tapToSeeFront.
  ///
  /// In ja, this message translates to:
  /// **'タップして表面を見る'**
  String get tapToSeeFront;

  /// No description provided for @tapToSeeMeaning.
  ///
  /// In ja, this message translates to:
  /// **'タップして意味を見る'**
  String get tapToSeeMeaning;

  /// No description provided for @goBack.
  ///
  /// In ja, this message translates to:
  /// **'戻る'**
  String get goBack;

  /// No description provided for @howWellRemember.
  ///
  /// In ja, this message translates to:
  /// **'このカードをどのくらい覚えていますか？'**
  String get howWellRemember;

  /// No description provided for @autoDetect.
  ///
  /// In ja, this message translates to:
  /// **'自動検出'**
  String get autoDetect;

  /// No description provided for @unknownLanguage.
  ///
  /// In ja, this message translates to:
  /// **'不明'**
  String get unknownLanguage;

  /// No description provided for @vietnamese.
  ///
  /// In ja, this message translates to:
  /// **'ベトナム語'**
  String get vietnamese;

  /// No description provided for @english.
  ///
  /// In ja, this message translates to:
  /// **'英語'**
  String get english;

  /// No description provided for @originalText.
  ///
  /// In ja, this message translates to:
  /// **'原文'**
  String get originalText;

  /// No description provided for @translatedText.
  ///
  /// In ja, this message translates to:
  /// **'翻訳'**
  String get translatedText;

  /// No description provided for @detectedLanguage.
  ///
  /// In ja, this message translates to:
  /// **'検出された言語：'**
  String get detectedLanguage;

  /// No description provided for @enterTextToTranslate.
  ///
  /// In ja, this message translates to:
  /// **'翻訳する文章を入力してください...'**
  String get enterTextToTranslate;

  /// No description provided for @translateText.
  ///
  /// In ja, this message translates to:
  /// **'翻訳する'**
  String get translateText;

  /// No description provided for @translationPlaceholder.
  ///
  /// In ja, this message translates to:
  /// **'ここに翻訳が表示されます...'**
  String get translationPlaceholder;

  /// No description provided for @changeLanguage.
  ///
  /// In ja, this message translates to:
  /// **'言語を切り替える'**
  String get changeLanguage;

  /// No description provided for @copy.
  ///
  /// In ja, this message translates to:
  /// **'コピー'**
  String get copy;

  /// No description provided for @copiedText.
  ///
  /// In ja, this message translates to:
  /// **'テキストをコピーしました。'**
  String get copiedText;

  /// No description provided for @translationPageTitle.
  ///
  /// In ja, this message translates to:
  /// **'テキスト翻訳'**
  String get translationPageTitle;

  /// No description provided for @translationPageDescription.
  ///
  /// In ja, this message translates to:
  /// **'日本語・英語・ベトナム語をすばやく翻訳できます。'**
  String get translationPageDescription;

  /// No description provided for @enterTextError.
  ///
  /// In ja, this message translates to:
  /// **'翻訳する文章を入力してください。'**
  String get enterTextError;

  /// No description provided for @sameLanguageError.
  ///
  /// In ja, this message translates to:
  /// **'翻訳元と翻訳先の言語を同じにすることはできません。'**
  String get sameLanguageError;

  /// No description provided for @translationResultError.
  ///
  /// In ja, this message translates to:
  /// **'翻訳結果を取得できませんでした。'**
  String get translationResultError;

  /// No description provided for @translating.
  ///
  /// In ja, this message translates to:
  /// **'翻訳中...'**
  String get translating;

  /// No description provided for @searching.
  ///
  /// In ja, this message translates to:
  /// **'検索中...'**
  String get searching;

  /// No description provided for @searchError.
  ///
  /// In ja, this message translates to:
  /// **'検索中にエラーが発生しました。'**
  String get searchError;

  /// No description provided for @noSearchResults.
  ///
  /// In ja, this message translates to:
  /// **'検索結果が見つかりませんでした。'**
  String get noSearchResults;

  /// No description provided for @filterByJlpt.
  ///
  /// In ja, this message translates to:
  /// **'JLPTレベルで絞り込む'**
  String get filterByJlpt;

  /// No description provided for @loadGroupsFailed.
  ///
  /// In ja, this message translates to:
  /// **'グループ一覧を読み込めませんでした。もう一度お試しください。'**
  String get loadGroupsFailed;

  /// No description provided for @createGroupFailed.
  ///
  /// In ja, this message translates to:
  /// **'グループを作成できませんでした。もう一度お試しください。'**
  String get createGroupFailed;

  /// No description provided for @saveGroupsFailed.
  ///
  /// In ja, this message translates to:
  /// **'変更を保存できませんでした。もう一度お試しください。'**
  String get saveGroupsFailed;
}

class _GeneratedAppLocalizationsDelegate
    extends LocalizationsDelegate<GeneratedAppLocalizations> {
  const _GeneratedAppLocalizationsDelegate();

  @override
  Future<GeneratedAppLocalizations> load(Locale locale) {
    return SynchronousFuture<GeneratedAppLocalizations>(
      lookupGeneratedAppLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_GeneratedAppLocalizationsDelegate old) => false;
}

GeneratedAppLocalizations lookupGeneratedAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return GeneratedAppLocalizationsEn();
    case 'ja':
      return GeneratedAppLocalizationsJa();
    case 'vi':
      return GeneratedAppLocalizationsVi();
  }

  throw FlutterError(
    'GeneratedAppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
