import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'zu'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? zuText = '',
  }) =>
      [enText, zuText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // HomePage
  {
    'tdgriy1i': {
      'en': 'Dashboard',
      'zu': 'Idashibhodi',
    },
    'hfoo9q1h': {
      'en': 'Welcome ',
      'zu': 'Sawbona',
    },
    'f4xj4nnb': {
      'en': ',',
      'zu': ',',
    },
    'trxqc7e0': {
      'en': 'Welcome',
      'zu': 'Sawbona',
    },
    'km1wa790': {
      'en': 'Your recent activity is below.',
      'zu': 'Umsebenzi wakho wakamuva ungezansi.',
    },
    'l0izm2g8': {
      'en': 'Tasks',
      'zu': 'Imisebenzi',
    },
    'n9tp21lv': {
      'en': 'Completed',
      'zu': 'iphelile',
    },
    '3o87x6z5': {
      'en':
          'View the tasks button to see the tasks you still need to complete. View completed for those you have already completed.',
      'zu': '',
    },
    'qja3okbl': {
      'en': 'Last 30 Days',
      'zu': 'Izinsuku ezingama-30 ezedlule',
    },
    'niaywg8o': {
      'en': 'Avg. for Tasks',
      'zu': 'Isilinganiso Semisebenzi',
    },
    '1nrei4wm': {
      'en':
          'This chart is here for the user to see a representation of the tasks they have to complete and those they have already.',
      'zu': '',
    },
    '8cgm78s0': {
      'en': 'Tasks',
      'zu': 'Imisebenzi',
    },
    '9wlnxg7c': {
      'en': 'A summary of outstanding tasks.',
      'zu': 'Isifinyezo semisebenzi eseleyo',
    },
    'd39xyusk': {
      'en': 'See More>>>',
      'zu': 'Bona Okuningi>>>',
    },
    '3p1idpr4': {
      'en': 'Class 1: The Absolute Beginner - Mastering the Tools',
      'zu': 'Isigaba 1: Umqali Ophelele - Ukuwonga Amathuluzi',
    },
    'h7ta2td1': {
      'en':
          'This class is your foundation. We will move from simply threading a needle to mastering the two ...',
      'zu':
          'Lesi sigaba isisekelo sakho. Sizosuka ekulungeniseni nje inomese siye ekugomeni izindlela ezimbili zokuluka eziyisisekelo.',
    },
    '1q61po36': {
      'en': 'Due',
      'zu': 'Ufuneka Nini',
    },
    'nwj3aefa': {
      'en': 'Today, 5:30pm',
      'zu': 'Namuhla, ngo-5:30 entshakama',
    },
    'a8orcowx': {
      'en': 'Update',
      'zu': 'Buyekeza',
    },
    '65k5jhhw': {
      'en': '1',
      'zu': '1',
    },
    'r92b6rl5': {
      'en': 'Class 2: Practical Mending - The Art of Repair',
      'zu': 'Isigaba 2: Ukulungisa Okungokoqobo - Ubuciko Bokulungisa',
    },
    'onw235pd': {
      'en':
          'Breathe new life into your wardrobe! This class focuses on practical, money-saving skills. Learn how to fix a seam...',
      'zu':
          'Nikeza impilo entsha ewardrobhu yakho! Lesi sigaba sigxila emakhonweni angokoqobo, alondoloza imali. Funda ukulungisa umthungo...',
    },
    'h89a7xdz': {
      'en': 'Due',
      'zu': 'Ufuneka Nini',
    },
    '38fvnnn8': {
      'en': 'Today, 5:30pm',
      'zu': 'Namuhla, ngo-5:30 entshakama',
    },
    'l3f9kvee': {
      'en': 'Update',
      'zu': 'Buyekeza',
    },
    'dxhxev6w': {
      'en': '1',
      'zu': '1',
    },
    '6vgaf45r': {
      'en':
          'Below you can see the tasks assigned to you based on any selected courses that you might be enrolled in. or you will be able to see any potential courses aswell. \nSelect the task to view its full information, or select See More>>> to view the full task setting.',
      'zu': '',
    },
    '4eweg2b1': {
      'en': 'Home',
      'zu': '',
    },
  },
  // Onboarding
  {
    'hglooxfk': {
      'en': 'Welcome to Emplorum',
      'zu': 'Siyakwamukela ku-Emplorum',
    },
    'g5hfrk5e': {
      'en': 'Your gateway to furthering and learning new skill.',
      'zu': 'Isango lakho lokuqhubekisela phambili nokufunda amakhono amasha.',
    },
    'wxgu5qlw': {
      'en': 'Continue',
      'zu': 'Qhubeka',
    },
    '3o6f82gn': {
      'en': 'Home',
      'zu': '',
    },
  },
  // SignUp
  {
    '5mp2e34u': {
      'en': 'Create an account',
      'zu': 'Yenza i-akhawunti',
    },
    'hnxx6ydm': {
      'en': 'First Name',
      'zu': 'Igama Lokuqala',
    },
    '2udey35n': {
      'en': 'First Name',
      'zu': 'Igama Lokuqala',
    },
    '4c0pnfll': {
      'en':
          'In the below textfield you are required to fill in your first name. eg.Sfiso',
      'zu': '',
    },
    'k6n6fzxv': {
      'en': 'Last Name',
      'zu': 'Isibongo',
    },
    'u2jf6ohk': {
      'en': 'Last Name',
      'zu': 'Isibongo',
    },
    'qn0ddqvd': {
      'en':
          'In the above text field you are required to fill in your last name. eg. Ndlovu',
      'zu': '',
    },
    'tfydqu7i': {
      'en': 'User Name',
      'zu': 'Isibongo',
    },
    'kcirjgxe': {
      'en': 'Username',
      'zu': 'Isibongo',
    },
    'kxl7jjr0': {
      'en':
          'In the above text field you are required to fill in your user name. eg. sfinx',
      'zu': '',
    },
    'ltq65ngj': {
      'en': 'Email',
      'zu': 'I-imeyili',
    },
    'smxoarhb': {
      'en': 'Email',
      'zu': 'I-imeyili',
    },
    'j0d61unw': {
      'en':
          'In the above test field you are required to fill in your email. eg. example@gmail.com',
      'zu': '',
    },
    'ecv6hggr': {
      'en': 'Phone Number',
      'zu': 'Inombolo ye-ID',
    },
    'y2mpfixs': {
      'en': 'Phone Number',
      'zu': 'Inombolo ye-ID',
    },
    'trohi2it': {
      'en':
          'In the above test field you are required to fill in your phone number. eg. 0863332222',
      'zu': '',
    },
    'tk1k5252': {
      'en': 'Language',
      'zu': 'Ulimi',
    },
    'o1kti0cv': {
      'en':
          'In the above drop down please select your prefered language from those available.',
      'zu': '',
    },
    'whj1k4nt': {
      'en': 'Create your pin',
      'zu': 'Yenza ipini yakho',
    },
    'qakqugfo': {
      'en': 'Create your pin',
      'zu': 'Yenza ipini yakho',
    },
    'n0iy67uc': {
      'en':
          'In the above test field you are required to fill in your pin that you have created. Please make it unique. ',
      'zu': '',
    },
    '98h6r2ho': {
      'en': 'Confirm your pin',
      'zu': 'Qinisekisa ipini yakho',
    },
    'pkq65lu3': {
      'en': 'Confirm your pin',
      'zu': 'Qinisekisa ipini yakho',
    },
    'noqv0dxc': {
      'en':
          'In the above test field you are required to confirm your pin that you have created. Please make it unique. ',
      'zu': '',
    },
    's00adpcr': {
      'en': 'Sign Up',
      'zu': 'Bhalisa',
    },
    '9kqcvcu8': {
      'en': 'Set up your profile',
      'zu': 'Lungisa iphrofayili yakho',
    },
    'y8k68y07': {
      'en': 'Home',
      'zu': '',
    },
  },
  // Onboarding-Decide
  {
    '35mwu04d': {
      'en': 'Log In',
      'zu': 'Ngena ngemvume',
    },
    'j31oqpm1': {
      'en': 'Sign Up',
      'zu': 'Bhalisa',
    },
    '7i8192b2': {
      'en': 'Home',
      'zu': '',
    },
  },
  // WelcomeBack
  {
    'rs4h6a1h': {
      'en': 'Welcome Back',
      'zu': '',
    },
    'rvcxb2po': {
      'en': 'Email',
      'zu': 'I-imeyili',
    },
    'm2iihfr4': {
      'en': 'Email',
      'zu': 'I-imeyili',
    },
    '3s1cqryy': {
      'en': 'The below is where you fill in your email, that you sign up with.',
      'zu': '',
    },
    '7vm94tvm': {
      'en': 'Insert your pin',
      'zu': 'Qinisekisa ipini yakho',
    },
    'tmonwpfq': {
      'en': 'Insert your pin',
      'zu': 'Qinisekisa ipini yakho',
    },
    'n72eqlrs': {
      'en':
          'The Below area is where you insert the pin you had created when signing up.',
      'zu': '',
    },
    'kk3o2n7g': {
      'en': 'Remember me?',
      'zu': '',
    },
    '8wuqvi8f': {
      'en': 'Log In',
      'zu': '',
    },
    'zefkt2e3': {
      'en': 'Don’t have an account yet?',
      'zu': '',
    },
    '2akkggbv': {
      'en': ' Sign Up',
      'zu': '',
    },
    'rnd1zo2t': {
      'en': 'Hello World',
      'zu': '',
    },
    'v9f3hjxq': {
      'en': 'Login using fingerprint',
      'zu': '',
    },
    'b1zbjqkr': {
      'en': 'Log in with Biometric',
      'zu': '',
    },
    'gn0hd3sy': {
      'en': 'Home',
      'zu': '',
    },
  },
  // ApplicationDocuments
  {
    'aaggsjoa': {
      'en': 'Application Documents',
      'zu': '',
    },
    '5zyszyct': {
      'en': 'Scan Your Documents',
      'zu': '',
    },
    '9by0cz3f': {
      'en': 'Select the type of document you\'d like to scan and upload.',
      'zu': '',
    },
    'v2dk3b7o': {
      'en': 'Document Type',
      'zu': '',
    },
    'wransz0t': {
      'en': 'Select...',
      'zu': '',
    },
    '3a5qvpdx': {
      'en': 'Search...',
      'zu': '',
    },
    'f2pprmn4': {
      'en': 'South African National ID',
      'zu': '',
    },
    'vw6a6wqy': {
      'en': 'Proof of Residence',
      'zu': '',
    },
    'izu4x1wt': {
      'en': 'South African National Senior Certificate (NSC)',
      'zu': '',
    },
    'tfrb7hb2': {
      'en': 'Grade 10 or Equivalent Results',
      'zu': '',
    },
    'wj96r2pn': {
      'en': 'Upload Existing Documents\n',
      'zu': '',
    },
    '3iiic702': {
      'en':
          'Select and upload any required digital documents you already have.',
      'zu': '',
    },
    't1o0hgje': {
      'en': 'Required Document Type',
      'zu': '',
    },
    'wai9v793': {
      'en': 'Select...',
      'zu': '',
    },
    'h2h826lu': {
      'en': 'Search...',
      'zu': '',
    },
    'y5q6wwjv': {
      'en': 'South African National ID',
      'zu': '',
    },
    'jtz81zse': {
      'en': 'Proof of Residence',
      'zu': '',
    },
    '1wu5ly0b': {
      'en': 'South African National Senior Certificate (NSC)',
      'zu': '',
    },
    'abqs845w': {
      'en': 'Grade 10 or Equivalent Results',
      'zu': '',
    },
    'j5804av3': {
      'en': 'Review and Submit',
      'zu': '',
    },
    'oq5iuqz8': {
      'en': 'Please confirm that all your documents have been submitted.',
      'zu': '',
    },
    'isov3uq8': {
      'en': 'Have all the required documents been submitted?',
      'zu': '',
    },
    'wrggagwe': {
      'en': 'No, I need to add more',
      'zu': '',
    },
    'mh2waxar': {
      'en': 'Yes, all documents are ready',
      'zu': '',
    },
    'ihn4gm1v': {
      'en': 'Back',
      'zu': '',
    },
    'fgubi4d8': {
      'en': 'Submit Application',
      'zu': '',
    },
    'w44rhof0': {
      'en': 'Home',
      'zu': '',
    },
  },
  // Profile
  {
    'x3fxlttw': {
      'en': 'Edit Profile',
      'zu': '',
    },
    'hwg727en': {
      'en': 'First Name',
      'zu': '',
    },
    'o7dxlkx6': {
      'en': 'First Name',
      'zu': '',
    },
    'wy1rvli3': {
      'en': 'Last Name',
      'zu': '',
    },
    'g5bv21cp': {
      'en': 'Last Name',
      'zu': '',
    },
    '69libtb0': {
      'en': 'Email',
      'zu': '',
    },
    'w53nzas5': {
      'en': 'Email',
      'zu': '',
    },
    'm7t7x15r': {
      'en': 'Username',
      'zu': '',
    },
    'nkmffft7': {
      'en': 'Username',
      'zu': '',
    },
    '53xeyvwy': {
      'en': 'Phone Number',
      'zu': '',
    },
    'g8b5c36j': {
      'en': 'Phone  Number',
      'zu': '',
    },
    '4hplkegd': {
      'en': 'Gender',
      'zu': '',
    },
    '5l3sr33k': {
      'en': 'Select...',
      'zu': '',
    },
    'qi1hewok': {
      'en': 'Search...',
      'zu': '',
    },
    'nlpht1de': {
      'en': 'Edit Profile',
      'zu': '',
    },
    'ngvkdduh': {
      'en': 'Profile',
      'zu': '',
    },
  },
  // Settings
  {
    'hq9kcvl5': {
      'en': 'Settings Page',
      'zu': '',
    },
    'zgk701wp': {
      'en': 'Please evaluate your options below.',
      'zu': '',
    },
    '4ywax8t0': {
      'en':
          'Select the specific settings or view the pages by clicking their respective item.',
      'zu': '',
    },
    'iocoydvc': {
      'en': 'Favourites',
      'zu': '',
    },
    'bmx2afjb': {
      'en': 'Downloads',
      'zu': '',
    },
    'kr18cdm2': {
      'en': 'Notifications',
      'zu': '',
    },
    'g3horeix': {
      'en': 'Subscription',
      'zu': '',
    },
    '7qcjvuas': {
      'en': 'Contact Us',
      'zu': '',
    },
    '4j152xni': {
      'en': 'Display',
      'zu': '',
    },
    'c3pubwho': {
      'en': 'Clear History',
      'zu': '',
    },
    'ntrdyvmg': {
      'en': 'Log Out',
      'zu': '',
    },
    'n050xsh4': {
      'en': 'Settings',
      'zu': '',
    },
  },
  // NotificationSettings
  {
    'i8grc8i3': {
      'en': 'Notification Settings',
      'zu': '',
    },
    '2h251voc': {
      'en':
          'Choose what notifcations you want to recieve below and we will update the settings.',
      'zu': '',
    },
    'h2ywnv5a': {
      'en':
          'The below are notification settings, move the switch to change if you recieve or send them.',
      'zu': '',
    },
    'bcoh4nuh': {
      'en': 'Push Notifications',
      'zu': '',
    },
    '4usukhlx': {
      'en':
          'Receive Push notifications from our application on a semi regular basis.',
      'zu': '',
    },
    'tuhelahs': {
      'en': 'Email Notifications',
      'zu': '',
    },
    'ym4c1a4k': {
      'en':
          'Receive email notifications from our marketing team about new features.',
      'zu': '',
    },
    'abm2xwf7': {
      'en': 'Location Services',
      'zu': '',
    },
    's9pbv5fx': {
      'en':
          'Allow us to track your location, this helps keep track of spending and keeps you safe.',
      'zu': '',
    },
    'r4len0c3': {
      'en': 'Apply Changes',
      'zu': '',
    },
    'jeeqm9zj': {
      'en': 'Home',
      'zu': '',
    },
  },
  // Dashboard
  {
    'ikv5qodm': {
      'en': 'Welcome',
      'zu': 'Sawbona',
    },
    'zwhxczny': {
      'en': 'Your recent activity is below.',
      'zu': 'Umsebenzi wakho wakamuva ungezansi.',
    },
    'b1j9qp1p': {
      'en': 'Tasks',
      'zu': 'Imisebenzi',
    },
    '8uwimhtr': {
      'en': 'Completed',
      'zu': 'iphelile',
    },
    'dtm0xgf8': {
      'en': 'Last 30 Days',
      'zu': 'Izinsuku ezingama-30 ezedlule',
    },
    'vticpalg': {
      'en': 'Avg. Grade',
      'zu': 'Isilinganiso Sezinga',
    },
    'yej562w2': {
      'en': 'Tasks',
      'zu': 'Imisebenzi',
    },
    'bfvwdkmw': {
      'en': 'A summary of outstanding tasks.',
      'zu': 'Isifinyezo semisebenzi eseleyo',
    },
    'xd1x6xo4': {
      'en': 'Task Type',
      'zu': 'Uhlobo Lomsebenzi',
    },
    't6d4eesf': {
      'en':
          'Task Description here this one is really long and it goes over maybe? And goes to two lines.',
      'zu': '',
    },
    '4wn570os': {
      'en': 'Due',
      'zu': '',
    },
    'y9el9dnv': {
      'en': 'Today, 5:30pm',
      'zu': '',
    },
    'uruw56lt': {
      'en': 'Update',
      'zu': '',
    },
    'liukzp22': {
      'en': '1',
      'zu': '',
    },
    'm0w5nt6m': {
      'en': 'Task Type',
      'zu': '',
    },
    'ovli5dtu': {
      'en':
          'Task Description here this one is really long and it goes over maybe? And goes to two lines.',
      'zu': '',
    },
    '1gn7gcho': {
      'en': 'Due',
      'zu': '',
    },
    'titqyzns': {
      'en': 'Today, 5:30pm',
      'zu': '',
    },
    'e9ucf6tt': {
      'en': 'Update',
      'zu': '',
    },
    'po775yog': {
      'en': '1',
      'zu': '',
    },
    '6b69wokg': {
      'en': 'Home',
      'zu': '',
    },
  },
  // SplashScreen
  {
    'rye5ylyp': {
      'en': 'Home',
      'zu': '',
    },
  },
  // ContactUs
  {
    'jnxgnssb': {
      'en': 'Contact Us',
      'zu': '',
    },
    'e8vmhnkb': {
      'en': 'Contact Number',
      'zu': '',
    },
    'fqumje2h': {
      'en': 'Email',
      'zu': '',
    },
    '6vzov4m0': {
      'en': 'Whatsapp',
      'zu': '',
    },
    'hlbhe0rf': {
      'en': 'Website',
      'zu': '',
    },
    'ug0vl8hf': {
      'en': 'Facebook',
      'zu': '',
    },
    'fyhapvdp': {
      'en': 'TikTok',
      'zu': '',
    },
    '8x05bxq5': {
      'en': 'Instagram',
      'zu': '',
    },
    'qz1f42qq': {
      'en': 'Home',
      'zu': '',
    },
  },
  // CourseSelection
  {
    'w4j10onu': {
      'en': 'Course Selection',
      'zu': '',
    },
    'c02w533o': {
      'en': 'Search...',
      'zu': '',
    },
    '1acj467e': {
      'en': 'Carpentry',
      'zu': '',
    },
    'lcv9jp83': {
      'en': 'Sewing',
      'zu': '',
    },
    'ozwn6dl4': {
      'en': 'Business Management',
      'zu': '',
    },
    'ar1puxvo': {
      'en': 'Financial Management',
      'zu': '',
    },
    'e8tpq1nf': {
      'en': 'Courses',
      'zu': '',
    },
  },
  // TaskList
  {
    'zxyn0lab': {
      'en': 'Tasks',
      'zu': '',
    },
    'su9e4pk7': {
      'en': 'My Tasks',
      'zu': '',
    },
    'r3nk7ynx': {
      'en': 'Task Overview',
      'zu': '',
    },
    '125r5ltq': {
      'en': '12',
      'zu': '',
    },
    '79qmyw1q': {
      'en': 'Working with Patterns - The Tote Bag',
      'zu': '',
    },
    'unj737jl': {
      'en': '18 Jan, 2026',
      'zu': '',
    },
    'y7e9um1a': {
      'en': 'Sewing',
      'zu': '',
    },
    'gvvbq91i': {
      'en': 'This Week',
      'zu': '',
    },
    'ks731kck': {
      'en': 'Due this week',
      'zu': '',
    },
    'f52ns9ix': {
      'en': '12',
      'zu': '',
    },
    '8wpphc06': {
      'en': 'Working with Patterns - The Tote Bag',
      'zu': '',
    },
    'urs7tq0q': {
      'en': '18 Jan, 2026',
      'zu': '',
    },
    '9x10xz9b': {
      'en': 'Sewing',
      'zu': '',
    },
    'olcy5ubw': {
      'en': 'Completed',
      'zu': '',
    },
    'kt08n3ir': {
      'en': 'Home',
      'zu': '',
    },
  },
  // Sewing
  {
    'jep9a20p': {
      'en': 'Overview',
      'zu': '',
    },
    'on2ps08b': {
      'en':
          'Sewing is the magic of creating with cloth and thread. It\'s a practical art form that turns simple fabric into something both useful and beautiful.\nIt’s a skill built on a few fundamental techniques—threading a needle, sewing a solid seam, and mastering the iron. From there, the possibilities are endless. It’s a hands-on, rewarding hobby where you can see your progress with every stitch and proudly say, \"I made that.\"',
      'zu': '',
    },
    '1oh4ei9d': {
      'en': 'Introduction',
      'zu': '',
    },
    'dnvuxunf': {
      'en': 'Intro',
      'zu': '',
    },
    'j6wm3pxm': {
      'en': 'Disclaimer',
      'zu': '',
    },
    'zae3bgta': {
      'en': 'Main Content',
      'zu': '',
    },
    '55pairaa': {
      'en': 'Prologue',
      'zu': '',
    },
    'djn9cl5v': {
      'en': 'Excercise',
      'zu': '',
    },
    '1zhn3e4r': {
      'en': 'Sewing',
      'zu': '',
    },
    '802n5dqp': {
      'en': 'Home',
      'zu': '',
    },
  },
  // SewingClasses
  {
    '9b33chgl': {
      'en': 'Sewing Basics',
      'zu': '',
    },
    '5vxae474': {
      'en': 'Wednesday',
      'zu': '',
    },
    'o0ibqr87': {
      'en': 'The Basics of Sewing',
      'zu': '',
    },
    '89dhvvyo': {
      'en': 'Class Details',
      'zu': '',
    },
    'har7enkx': {
      'en':
          'Discover the joy and satisfaction of creating with fabric and thread. This introduction to sewing will guide you through the essential skills—from threading a needle and mastering basic stitches to reading a simple pattern and completing your first project. Whether you\'re looking to mend your own clothes, craft unique gifts, or simply find a relaxing and productive hobby, sewing is a foundational skill that fosters creativity, patience, and a deep sense of accomplishment. Join us to build a solid foundation and start bringing your creative ideas to life!',
      'zu': '',
    },
    'wuan6i2e': {
      'en': 'Class Content',
      'zu': '',
    },
    'ehhzxxu7': {
      'en': 'Your First Stitches - From Threading a Needle to Sewing a Seam',
      'zu': '',
    },
    'l89nm4qk': {
      'en':
          'To learn the fundamental skills of hand-sewing: threading a needle, tying a knot, executing a basic running stitch and backstitch, and sewing a simple seam.',
      'zu': '',
    },
    '4zg2cact': {
      'en': '8 mins',
      'zu': '',
    },
    'vvjnph5z': {
      'en': 'Gathering Your Tools (Your Sewing Kit)',
      'zu': '',
    },
    'heuxz5s1': {
      'en': 'Fabrics, Needles and Threads...',
      'zu': '',
    },
    'v7e5hrkh': {
      'en': '8 mins',
      'zu': '',
    },
    'zjxw38mp': {
      'en': 'The Three Foundational Skills',
      'zu': '',
    },
    '0q62bgva': {
      'en': 'Cutting the Thread...',
      'zu': '',
    },
    '81dkq8k6': {
      'en': '8 mins',
      'zu': '',
    },
    'blvnuzf7': {
      'en': 'Your First Project - A Simple Drawstring Bag',
      'zu': '',
    },
    'u85ewv8t': {
      'en': 'Step 1: Pin and Sew the Side Seam...',
      'zu': '',
    },
    '3bkuwblf': {
      'en': '8 mins',
      'zu': '',
    },
    'vk0yh2ue': {
      'en': 'Enroll in Class',
      'zu': '',
    },
    '5p0nk9mr': {
      'en': 'Favorite Class',
      'zu': '',
    },
    'tmnqlids': {
      'en': 'Home',
      'zu': '',
    },
  },
  // Details40TaskListResponsiveCopy
  {
    'y9m3urlc': {
      'en': 'check.io',
      'zu': '',
    },
    'lbhcs3x8': {
      'en': 'Andrew D.',
      'zu': '',
    },
    'xn91l3lp': {
      'en': 'admin@gmail.com',
      'zu': '',
    },
    'lrl342cb': {
      'en': 'Dashboard',
      'zu': '',
    },
    '5ru2h6mt': {
      'en': 'Transactions',
      'zu': '',
    },
    'h3yfkb08': {
      'en': 'Projects',
      'zu': '',
    },
    '5h4cdbpn': {
      'en': 'Users',
      'zu': '',
    },
    '533fv6mt': {
      'en': 'Tasks',
      'zu': '',
    },
    'i5bgs6nu': {
      'en': 'Create Task',
      'zu': '',
    },
    '9f3hvwvp': {
      'en': 'My Tasks',
      'zu': '',
    },
    'wjzufhwd': {
      'en': 'Task Overview',
      'zu': '',
    },
    'c1psn0mf': {
      'en': '12',
      'zu': '',
    },
    'qe7hiq4i': {
      'en': 'Working with Patterns - The Tote Bag',
      'zu': '',
    },
    'fx3mbe67': {
      'en': '18 Jan, 2026',
      'zu': '',
    },
    '5zuq5vim': {
      'en': 'Sewing',
      'zu': '',
    },
    '5x1j15vh': {
      'en': 'Build out a design system in FlutterFlow',
      'zu': '',
    },
    'q1mbmfhr': {
      'en': '16 Jan, 2023',
      'zu': '',
    },
    'okhlyag5': {
      'en': 'Design System',
      'zu': '',
    },
    'cbzzfuut': {
      'en': 'Complete 100 Templates',
      'zu': '',
    },
    '615xb3vq': {
      'en': '15 Jan, 2023',
      'zu': '',
    },
    'nbcqwouz': {
      'en': 'FF Development',
      'zu': '',
    },
    '1rt6zm1t': {
      'en': 'This Week',
      'zu': '',
    },
    'c5s4ts2h': {
      'en': 'Due this week',
      'zu': '',
    },
    'a8kakd0t': {
      'en': '12',
      'zu': '',
    },
    'yl19vg6z': {
      'en': 'Working with Patterns - The Tote Bag',
      'zu': '',
    },
    'y5szvmdu': {
      'en': '18 Jan, 2026',
      'zu': '',
    },
    '34t66fsg': {
      'en': 'Sewing',
      'zu': '',
    },
    'vc1sh12y': {
      'en': 'Build out a design system in FlutterFlow',
      'zu': '',
    },
    'ezb4azi9': {
      'en': '16 Jan, 2023',
      'zu': '',
    },
    'sy7hczxe': {
      'en': 'Design System',
      'zu': '',
    },
    '8l0scjat': {
      'en': 'Complete 100 Templates',
      'zu': '',
    },
    '49wxt5jh': {
      'en': '15 Jan, 2023',
      'zu': '',
    },
    '9glfq0y6': {
      'en': 'FF Development',
      'zu': '',
    },
    'ohxz1dw5': {
      'en': 'Completed',
      'zu': '',
    },
    'pcnv0jhp': {
      'en': 'My Channels / Task / Task #4234',
      'zu': '',
    },
    'ix0wywvz': {
      'en': 'Update our command Palette to be more usable.',
      'zu': '',
    },
    'at4c3r2v': {
      'en': 'Subtasks',
      'zu': '',
    },
    'ok9lpa53': {
      'en': '0 tasks',
      'zu': '',
    },
    'h4qjvv6o': {
      'en': 'Created',
      'zu': '',
    },
    '1k64rwut': {
      'en': 'Created',
      'zu': '',
    },
    'e2so8ewq': {
      'en': 'Due Date',
      'zu': '',
    },
    'zrw5c9ps': {
      'en': '10 Jan, 2023',
      'zu': '',
    },
    'uskaj34t': {
      'en': 'Categories',
      'zu': '',
    },
    '7imhmtgr': {
      'en': 'Design System',
      'zu': '',
    },
    'c43pjqa2': {
      'en': 'Product',
      'zu': '',
    },
    'kljchz8o': {
      'en': 'Description',
      'zu': '',
    },
    '6cldbbyk': {
      'en': 'Leave a note here...',
      'zu': '',
    },
    '9jpqh3sq': {
      'en': 'Post Note',
      'zu': '',
    },
    'okbpxkej': {
      'en': 'Home',
      'zu': '',
    },
  },
  // DownloadableMaterial
  {
    '6vr9x9me': {
      'en': 'Carpentry',
      'zu': '',
    },
    '8zx1tk0e': {
      'en': 'Sewing',
      'zu': '',
    },
    'r0nkae2k': {
      'en': 'Business Management',
      'zu': '',
    },
    'ytyi9796': {
      'en': 'Financial Management',
      'zu': '',
    },
    'fgrss3qi': {
      'en': 'Course Material',
      'zu': '',
    },
    'x3jarbki': {
      'en': 'Courses Material',
      'zu': '',
    },
  },
  // EditProfile
  {
    'by1bfgma': {
      'en': 'Edit Profile',
      'zu': '',
    },
    '9u4ntizj': {
      'en': 'First Name',
      'zu': '',
    },
    'gno12jxt': {
      'en': 'First Name',
      'zu': '',
    },
    'ot61hv21': {
      'en': 'Last Name',
      'zu': '',
    },
    'h85o9va6': {
      'en': 'Last Name',
      'zu': '',
    },
    'klxzggyt': {
      'en': 'Email',
      'zu': '',
    },
    '5rpngm2x': {
      'en': 'Email',
      'zu': '',
    },
    'g37islm0': {
      'en': 'Username',
      'zu': '',
    },
    '61qh7nc9': {
      'en': 'Username',
      'zu': '',
    },
    'g9zvemgu': {
      'en': 'Phone Number',
      'zu': '',
    },
    'z26xfuz7': {
      'en': 'Phone  Number',
      'zu': '',
    },
    'ima16t8o': {
      'en': 'Gender',
      'zu': '',
    },
    'gtq5cplh': {
      'en': 'Select...',
      'zu': '',
    },
    'nmsr31m9': {
      'en': 'Search...',
      'zu': '',
    },
    '03ro4gqj': {
      'en': 'Male',
      'zu': '',
    },
    'qo0sq3fa': {
      'en': 'Female',
      'zu': '',
    },
    'px27z3a6': {
      'en': 'Prefer Not To Say',
      'zu': '',
    },
    'dju9rhvz': {
      'en': 'Update Profile',
      'zu': '',
    },
    '4yieosc9': {
      'en': 'Profile',
      'zu': '',
    },
  },
  // Favourites
  {
    '8c03o196': {
      'en': 'Favourites Page',
      'zu': '',
    },
    '853sz9ja': {
      'en': 'Please View your Favourited classes Below.',
      'zu': '',
    },
    'vgtr2ep1': {
      'en':
          'Select the specific Course or class you want to remove from favourites.',
      'zu': '',
    },
    'izo5hpsq': {
      'en': 'The Basics of Sewing',
      'zu': '',
    },
    'daklg2ha': {
      'en': 'Un-Favourite',
      'zu': '',
    },
    'o3ip7ypt': {
      'en': 'Settings',
      'zu': '',
    },
  },
  // Subscription
  {
    'tzog8b1r': {
      'en': 'Subscription Page',
      'zu': '',
    },
    'iugs3b2w': {
      'en': 'Please View your Enrolled classes Below.',
      'zu': '',
    },
    'nw7ndzgu': {
      'en': 'Select the course or class below you want to un-enroll in',
      'zu': '',
    },
    'oar57wah': {
      'en': 'The Basics of Sewing',
      'zu': '',
    },
    'ryb8i5xk': {
      'en': 'Un-Enroll',
      'zu': '',
    },
    '8vztfm4v': {
      'en': 'Settings',
      'zu': '',
    },
  },
  // Carpentry
  {
    'rwllknel': {
      'en': 'Overview',
      'zu': '',
    },
    '4pgg3rlj': {
      'en':
          'Carpentry is the timeless craft of transforming raw wood into structures of strength, utility, and beauty. It’s where precision meets creativity, allowing you to shape your environment from the ground up. With just a few essential tools and skills, you can build anything from a simple shelf to a piece of heirloom furniture.',
      'zu': '',
    },
    '8j7lwmqg': {
      'en': 'Introduction',
      'zu': '',
    },
    'xglpnjsf': {
      'en': 'Intro',
      'zu': '',
    },
    'tarharip': {
      'en': 'Disclaimer',
      'zu': '',
    },
    '4vh3ug5n': {
      'en': 'Main Content',
      'zu': '',
    },
    'zozrhyhv': {
      'en': 'Prologue',
      'zu': '',
    },
    '3ejufajt': {
      'en': 'Excercise',
      'zu': '',
    },
    '3s6jpmy7': {
      'en': 'Carpentry',
      'zu': '',
    },
    'rfzqxsya': {
      'en': 'Home',
      'zu': '',
    },
  },
  // BusinessManagement
  {
    'x44d4q3w': {
      'en': 'Overview',
      'zu': '',
    },
    '48kteb00': {
      'en':
          'Business Management is the art and science of guiding a team or organization to achieve its goals. It’s about turning vision into reality through effective leadership, strategy, and operations. Whether you\'re an aspiring manager or an entrepreneur, these skills are the engine of success.',
      'zu': '',
    },
    '0t0gr75u': {
      'en': 'Introduction',
      'zu': '',
    },
    'zecbepcv': {
      'en': 'Intro',
      'zu': '',
    },
    'l58f7haz': {
      'en': 'Disclaimer',
      'zu': '',
    },
    'em8fadkq': {
      'en': 'Main Content',
      'zu': '',
    },
    'cggxbxgq': {
      'en': 'Prologue',
      'zu': '',
    },
    '9fvwlywu': {
      'en': 'Excercise',
      'zu': '',
    },
    'abo0uyby': {
      'en': 'Business',
      'zu': '',
    },
    '6x3j0zsv': {
      'en': 'Home',
      'zu': '',
    },
  },
  // FinancialManagement
  {
    'miy2l4ol': {
      'en': 'Overview',
      'zu': '',
    },
    'y6zinwu2': {
      'en':
          'Financial Management is the skill of making your money work for you. It’s the foundation of personal freedom and security, encompassing everything from budgeting and saving to investing and planning for the future. It’s not just about being rich; it’s about being smart and in control.',
      'zu': '',
    },
    'q4dcawr1': {
      'en': 'Introduction',
      'zu': '',
    },
    'aet7vqks': {
      'en': 'Intro',
      'zu': '',
    },
    'qhgpbus6': {
      'en': 'Disclaimer',
      'zu': '',
    },
    'etr6dues': {
      'en': 'Main Content',
      'zu': '',
    },
    'l9m0xfop': {
      'en': 'Prologue',
      'zu': '',
    },
    '4nu1auur': {
      'en': 'Excercise',
      'zu': '',
    },
    'etvelwyg': {
      'en': 'Finance',
      'zu': '',
    },
    'ynm2i5p2': {
      'en': 'Home',
      'zu': '',
    },
  },
  // BusinessClasses
  {
    '8bdaj983': {
      'en': 'Business Basics',
      'zu': '',
    },
    'cxiophcu': {
      'en': 'Wednesday',
      'zu': '',
    },
    'fe08detb': {
      'en': 'The Basics of Business',
      'zu': '',
    },
    'qkz0t6yj': {
      'en': 'Class Details',
      'zu': '',
    },
    '3vef1u4c': {
      'en':
          'Make the critical shift from individual contributor to effective leader. This class introduces the four pillars of management—Plan, Organize, Lead, Control (POLC)—and provides the framework for setting goals, structuring teams, and driving performance.',
      'zu': '',
    },
    'ugpc1jzi': {
      'en': 'Class Content',
      'zu': '',
    },
    '5lafpkk1': {
      'en': 'The Manager\'s Mindset & Core Functions',
      'zu': '',
    },
    '7kxq7r20': {
      'en':
          'Transition from a team member to a leader. This class explores the four core functions of managem...',
      'zu': '',
    },
    'sn0zncj2': {
      'en': '8 mins',
      'zu': '',
    },
    '32mpy50u': {
      'en': 'Leadership & People Management',
      'zu': '',
    },
    'ulhhq8i6': {
      'en':
          'Your team is your most valuable asset. Learn how to motivate, delegate, and communicate...',
      'zu': '',
    },
    'v2e7fem0': {
      'en': '8 mins',
      'zu': '',
    },
    'fr0b3xyt': {
      'en': 'Strategic Planning & Operational Execution',
      'zu': '',
    },
    'djkz0kzc': {
      'en':
          'earn how to set a strategic direction and translate it into a day-to-day action plan. This cla...',
      'zu': '',
    },
    'xvy01qvk': {
      'en': '8 mins',
      'zu': '',
    },
    'j7oi1v4o': {
      'en': 'Your First Project - A Team Charter',
      'zu': '',
    },
    '6otsm9tp': {
      'en':
          'Create a \"Team Charter & First 90-Day Plan\" for a hypothetical or your own team, outlining goals, roles, and success metrics.',
      'zu': '',
    },
    'rb4z2rjo': {
      'en': '8 mins',
      'zu': '',
    },
    'o2p3nrmt': {
      'en': 'Enroll in Class',
      'zu': '',
    },
    'nv1l4h1b': {
      'en': 'Favorite Class',
      'zu': '',
    },
    'dqq6nipr': {
      'en': 'Home',
      'zu': '',
    },
  },
  // CarpentryClasses
  {
    '0p2va3hp': {
      'en': 'Carpentry Basics',
      'zu': '',
    },
    'qtvon363': {
      'en': 'Wednesday',
      'zu': '',
    },
    'px5slr9q': {
      'en': 'The Basics of Carpentry',
      'zu': '',
    },
    'dzkzufwc': {
      'en': 'Class Details',
      'zu': '',
    },
    'bhtq1bh4': {
      'en':
          'This is the essential starting point for all woodworking. We will demystify the workshop, teaching you how to select materials and use essential hand and power tools with confidence and, most importantly, safety. You\'ll leave understanding how to make precise, square cuts—the foundation of every project.',
      'zu': '',
    },
    'b6dfyn5i': {
      'en': 'Class Content',
      'zu': '',
    },
    'qeznqvbv': {
      'en': 'Woodworking Fundamentals & Tool Safety',
      'zu': '',
    },
    '525i8w6z': {
      'en':
          'Your journey starts with safety and the core principles of working with wood. This class covers th...',
      'zu': '',
    },
    'j29475zf': {
      'en': '8 mins',
      'zu': '',
    },
    'ljigxr7i': {
      'en': 'Class 2: Joinery Basics - The Language of Structure',
      'zu': '',
    },
    '7v0j3ju1': {
      'en':
          'Strong projects are built on strong joints. This class introduces you to the fundamen...',
      'zu': '',
    },
    'meies09b': {
      'en': '8 mins',
      'zu': '',
    },
    'qg12yac1': {
      'en': 'Intro to Power Tools - The Drill & Circular Saw',
      'zu': '',
    },
    '7kulosu3': {
      'en':
          'Demystify the workhorses of the workshop. This class provides hands-on training with the tw...',
      'zu': '',
    },
    '9ilbj7vk': {
      'en': '8 mins',
      'zu': '',
    },
    '4s797cke': {
      'en': 'Your First Project - A Simple Side Table',
      'zu': '',
    },
    'cotk8p4y': {
      'en':
          'Refinish or build and finish a small side table, applying a complete, professional-grade finish...',
      'zu': '',
    },
    'efaybied': {
      'en': '8 mins',
      'zu': '',
    },
    '93w3mli8': {
      'en': 'Enroll in Class',
      'zu': '',
    },
    'wztzrkk9': {
      'en': 'Favorite Class',
      'zu': '',
    },
    'ry741o5h': {
      'en': 'Home',
      'zu': '',
    },
  },
  // FinanceClasses
  {
    'x7fw1ci3': {
      'en': 'Finance Basics',
      'zu': '',
    },
    'c3ut9k70': {
      'en': 'Wednesday',
      'zu': '',
    },
    '64427frq': {
      'en': 'The Basics of Finance',
      'zu': '',
    },
    'nqk5javj': {
      'en': 'Class Details',
      'zu': '',
    },
    '6oqcdeqb': {
      'en':
          'Build your financial foundation. This class provides a step-by-step system for tracking your money, creating a realistic budget that works for your lifestyle, and using banking products intelligently to take full control of your day-to-day finances.',
      'zu': '',
    },
    '2iegc666': {
      'en': 'Class Content',
      'zu': '',
    },
    'fpcqwhfw': {
      'en': 'Mastering Your Cash Flow - Budgeting & Banking',
      'zu': '',
    },
    '8qx7fddz': {
      'en':
          'Take control of your day-to-day finances. This class is the essential first step, teaching y...',
      'zu': '',
    },
    '7zro5hy0': {
      'en': '8 mins',
      'zu': '',
    },
    'xuxdu5rw': {
      'en': 'Debt Management & Credit Health',
      'zu': '',
    },
    'r2ry6prg': {
      'en':
          'Not all debt is created equal. Learn the strategies to manage and pay down debilitating deb...',
      'zu': '',
    },
    'sw185o15': {
      'en': '8 mins',
      'zu': '',
    },
    'zd7r5g8i': {
      'en': 'The Pillars of Investing - Building Your Portfolio',
      'zu': '',
    },
    '6mphqv9f': {
      'en':
          'Move from saving to growing your wealth. This class demystifies the world of investing, covering th...',
      'zu': '',
    },
    '8pqpj6rw': {
      'en': '8 mins',
      'zu': '',
    },
    'e3muq5eb': {
      'en': 'Your First Project - A Personal Budget',
      'zu': '',
    },
    'wj5nc6r1': {
      'en':
          'Create a personal budget and a 12-month cash flow projection based on your own finances...',
      'zu': '',
    },
    'j5h4da31': {
      'en': '8 mins',
      'zu': '',
    },
    'uhvjd4hj': {
      'en': 'Enroll in Class',
      'zu': '',
    },
    '2p56fokn': {
      'en': 'Favorite Class',
      'zu': '',
    },
    'qzkpu5ra': {
      'en': 'Home',
      'zu': '',
    },
  },
  // CarpentryClass1
  {
    'z6ax5dpi': {
      'en': 'Carpentry Class 1',
      'zu': '',
    },
    'ek9s8r6w': {
      'en': 'Home',
      'zu': '',
    },
  },
  // BusinessClass1
  {
    'ymf9rqiw': {
      'en': 'Business Class 1',
      'zu': '',
    },
    'obqdj2w5': {
      'en': 'Home',
      'zu': '',
    },
  },
  // CarpentryClass2
  {
    'imq0j2ve': {
      'en': 'Carpentry Class 1',
      'zu': '',
    },
    'z4s0sbvd': {
      'en': 'Home',
      'zu': '',
    },
  },
  // CarpentryClass3
  {
    '8inkn5pd': {
      'en': 'Carpentry Class 1',
      'zu': '',
    },
    'kcwcojhd': {
      'en': 'Home',
      'zu': '',
    },
  },
  // BusinessClass2
  {
    'z7an3jkx': {
      'en': 'Business Class 2',
      'zu': '',
    },
    'qmmt1gt3': {
      'en': 'Home',
      'zu': '',
    },
  },
  // BusinessClass3
  {
    'b93diq39': {
      'en': 'Business Class 3',
      'zu': '',
    },
    '8b82oaoc': {
      'en': 'Home',
      'zu': '',
    },
  },
  // down
  {
    'hgtptpck': {
      'en': 'Page Title',
      'zu': '',
    },
    'sfu4m5wk': {
      'en': 'Hello World',
      'zu': '',
    },
    'bnpqn8se': {
      'en': 'Home',
      'zu': '',
    },
  },
  // SewingMaterial
  {
    'b1t11pz8': {
      'en': 'Course Material',
      'zu': '',
    },
    'tg6bjkq1': {
      'en': 'Sewing Class 1 Material',
      'zu': '',
    },
    '85gbmgnx': {
      'en': 'Download Material',
      'zu': '',
    },
    'rbdbgwjy': {
      'en': 'Sewing Class 2 Material',
      'zu': '',
    },
    'ex524bmt': {
      'en': 'Download Material',
      'zu': '',
    },
    'k67oth08': {
      'en': 'Sewing Class 3 Material',
      'zu': '',
    },
    '4eb7v6de': {
      'en': 'Download Material',
      'zu': '',
    },
    'axwquzdv': {
      'en': 'Sewing Class 3 Material',
      'zu': '',
    },
    '1lswwfm0': {
      'en': 'Hello Download Material',
      'zu': '',
    },
    'xlxvipkd': {
      'en': 'Courses Material',
      'zu': '',
    },
  },
  // FinancialManagementMaterial
  {
    '6cmva7qn': {
      'en': 'Course Material',
      'zu': '',
    },
    'gneyhs5c': {
      'en': 'Finance Class 1 Material',
      'zu': '',
    },
    'nv8cfc6q': {
      'en': 'Download Material',
      'zu': '',
    },
    'ig1uybhb': {
      'en': 'Finance Class 2 Material',
      'zu': '',
    },
    'yuxkihj7': {
      'en': 'Download Material',
      'zu': '',
    },
    '1zotf5u8': {
      'en': 'Finance Class 3 Material',
      'zu': '',
    },
    'ksres842': {
      'en': 'Download Material',
      'zu': '',
    },
    'mpid7hqq': {
      'en': 'Courses Material',
      'zu': '',
    },
  },
  // CarpentryMaterial
  {
    'h1ousw1d': {
      'en': 'Course Material',
      'zu': '',
    },
    '8nzffl2t': {
      'en': 'Carpentry Class 1 Material',
      'zu': '',
    },
    'k4208b7e': {
      'en': 'Download Material',
      'zu': '',
    },
    '4tmjeo6e': {
      'en': 'Carpentry Class 2 Material',
      'zu': '',
    },
    'dsp6ks24': {
      'en': 'Download Material',
      'zu': '',
    },
    '3ahhpsrd': {
      'en': 'Carpentry Class 3 Material',
      'zu': '',
    },
    'qkd0oots': {
      'en': 'Download Material',
      'zu': '',
    },
    '67e301ng': {
      'en': 'Courses Material',
      'zu': '',
    },
  },
  // BusinessMaterial
  {
    '1ik4qr3o': {
      'en': 'Business Class 1 Material',
      'zu': '',
    },
    'zsups9s7': {
      'en': 'Download Material',
      'zu': '',
    },
    's2aec31u': {
      'en': 'Business Class 2 Material',
      'zu': '',
    },
    '9l83kwz0': {
      'en': 'Download Material',
      'zu': '',
    },
    'xjxsel93': {
      'en': 'Business Class 3 Material',
      'zu': '',
    },
    'tvob35xj': {
      'en': 'Download Material',
      'zu': '',
    },
    'q43z2ob1': {
      'en': 'Course Material',
      'zu': '',
    },
    'lxrx08xi': {
      'en': 'Courses Material',
      'zu': '',
    },
  },
  // NavBar
  {
    '0xzmleo6': {
      'en': 'Emplorum',
      'zu': '',
    },
    '8jiy1sb4': {
      'en': 'Dashboard',
      'zu': '',
    },
    '8oqtvtwz': {
      'en': 'Courses',
      'zu': '',
    },
    'ds1e18tk': {
      'en': 'Notifications',
      'zu': '',
    },
    'ii31kwqs': {
      'en': 'Contact Us',
      'zu': '',
    },
    'njhjmsyi': {
      'en': 'Settings',
      'zu': '',
    },
    'ed0vv3hk': {
      'en': 'Profile',
      'zu': '',
    },
    '0zb4pcsl': {
      'en': 'Full Name',
      'zu': '',
    },
    'gki82qde': {
      'en': 'Email',
      'zu': '',
    },
  },
  // IntroSewing
  {
    'oa5c611l': {
      'en': 'Intro',
      'zu': '',
    },
    'q5tdxkn9': {
      'en': 'Main Description',
      'zu': '',
    },
    'qgccit63': {
      'en':
          'Sewing is the ultimate blend of creativity and self-reliance. It\'s a hands-on skill that empowers you to create, repair, and reinvent the world around you. From altering a garment for the perfect fit to crafting a unique home decor item, sewing solves problems and expresses personal style. It’s a tangible, satisfying process where you can see your progress with every stitch, resulting in something both useful and beautiful that you can proudly say, \"I made that.\"',
      'zu': '',
    },
  },
  // IntroCarpentry
  {
    'qba3mg0n': {
      'en': 'Intro',
      'zu': '',
    },
    'y9vo1ixp': {
      'en': 'Main Description',
      'zu': '',
    },
    '8a2bmpfy': {
      'en':
          'Carpentry is the ultimate blend of practical skill and artistic expression. It\'s a hands-on discipline that teaches you to read wood, understand its grain, and join it with strength and precision. This foundational trade empowers you to create, repair, and build, fostering a deep sense of accomplishment and self-reliance. From framing a wall to crafting a dovetail joint, carpentry is a meditative and deeply satisfying process that results in tangible, long-lasting creations.',
      'zu': '',
    },
  },
  // IntroBusiness
  {
    '0lqa0cx7': {
      'en': 'Intro',
      'zu': '',
    },
    'ao0kegzi': {
      'en': 'Main Description',
      'zu': '',
    },
    '4gbjjpg8': {
      'en':
          'Business Management is a multifaceted discipline that combines leadership, strategy, and practical execution. It involves planning a path forward, organizing resources, leading and inspiring a team, and controlling processes to ensure success. This skill set is crucial for anyone looking to advance their career, launch a startup, or simply understand how organizations thrive in a competitive landscape. It’s about making informed decisions that drive growth, foster innovation, and build a sustainable enterprise.',
      'zu': '',
    },
  },
  // IntroFinance
  {
    '9ybpy1qg': {
      'en': 'Intro',
      'zu': '',
    },
    'lt6srujd': {
      'en': 'Main Description',
      'zu': '',
    },
    'smbv4uos': {
      'en':
          'Financial Management is the strategic planning, organizing, directing, and controlling of your financial undertakings. It’s the framework for making informed decisions about your income, expenses, assets, and liabilities. This discipline applies whether you\'re managing your personal household budget or the finances of a large corporation. By understanding key principles like compounding, risk management, and cash flow, you can build wealth, achieve your life goals, and secure your financial future with confidence.',
      'zu': '',
    },
  },
  // Miscellaneous
  {
    '3kmwtiju': {
      'en': '',
      'zu': '',
    },
    'yt48bzi3': {
      'en': '',
      'zu': '',
    },
    'y0p67uoi': {
      'en': '',
      'zu': '',
    },
    '9ms5twj2': {
      'en': '',
      'zu': '',
    },
    'xk1liyku': {
      'en': '',
      'zu': '',
    },
    't0rfe0sx': {
      'en': '',
      'zu': '',
    },
    'ommrn0p5': {
      'en': '',
      'zu': '',
    },
    'b6b7kefm': {
      'en': '',
      'zu': '',
    },
    'ioofrl6y': {
      'en': '',
      'zu': '',
    },
    'gjcpipw1': {
      'en': '',
      'zu': '',
    },
    'rm0lq6n4': {
      'en': '',
      'zu': '',
    },
    'b33h7dqq': {
      'en': '',
      'zu': '',
    },
    'ih67lz1s': {
      'en': '',
      'zu': '',
    },
    'um1lu1yl': {
      'en': '',
      'zu': '',
    },
    'v2pnnykf': {
      'en': '',
      'zu': '',
    },
    '7f0gfg6g': {
      'en': '',
      'zu': '',
    },
    'pu2r41c6': {
      'en': '',
      'zu': '',
    },
    'c9i779fc': {
      'en': '',
      'zu': '',
    },
    'k9yt99bp': {
      'en': '',
      'zu': '',
    },
    'jsiz9q7h': {
      'en': '',
      'zu': '',
    },
    'anm0noko': {
      'en': '',
      'zu': '',
    },
    'ijht8luv': {
      'en': '',
      'zu': '',
    },
    '1g0g7fye': {
      'en': '',
      'zu': '',
    },
    'qhlbghlj': {
      'en': '',
      'zu': '',
    },
    'jnrp809l': {
      'en': '',
      'zu': '',
    },
    'jmprv2fk': {
      'en': '',
      'zu': '',
    },
    'zndnr8f6': {
      'en': '',
      'zu': '',
    },
    'qbide69o': {
      'en': '',
      'zu': '',
    },
  },
].reduce((a, b) => a..addAll(b));
