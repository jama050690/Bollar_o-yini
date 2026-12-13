/// Sayohat mintaqasi: O'zbekiston ichida poyezd, dunyoga samolyot bilan boriladi.
enum TravelRegion {
  uzbekistan(flag: '🇺🇿', vehicle: '🚆'),
  world(flag: '🌍', vehicle: '✈️');

  const TravelRegion({required this.flag, required this.vehicle});

  final String flag;
  final String vehicle;
}

/// Bitta savol. [wrong] — 3 ta noto'g'ri variant (oson rejimda faqat birinchi 2 tasi).
class TravelQuestion {
  const TravelQuestion(this.text, this.answer, this.wrong);

  final String text;
  final String answer;
  final List<String> wrong;
}

class TravelCity {
  const TravelCity({
    required this.id,
    required this.name,
    required this.emoji,
    required this.region,
    required this.facts,
    required this.questions,
  });

  final String id;
  final String name;
  final String emoji;
  final TravelRegion region;

  /// "Bilasanmi?" bo'limidagi qiziqarli faktlar.
  final List<String> facts;

  /// Har bir shahar uchun 5 ta savol: oson rejimda birinchi 3 tasi so'raladi.
  final List<TravelQuestion> questions;
}

List<TravelCity> citiesOf(TravelRegion region) =>
    travelCities.where((city) => city.region == region).toList();

// O'yin mazmuni faqat o'zbek tilida (CLAUDE.md, 2-bo'lim).
// dart format off
const travelCities = [
  // ---------- O'zbekiston ----------
  TravelCity(
    id: 'toshkent',
    name: 'Toshkent',
    emoji: '🏙️',
    region: TravelRegion.uzbekistan,
    facts: [
      'Toshkent — Oʻzbekistonning poytaxti va eng katta shahri.',
      'Toshkent metrosi 1977-yilda ochilgan. Bu Markaziy Osiyodagi birinchi metro.',
      'Toshkent teleminorasining balandligi 375 metr.',
    ],
    questions: [
      TravelQuestion('Oʻzbekiston poytaxti qaysi shahar?', 'Toshkent', ['Samarqand', 'Buxoro', 'Xiva']),
      TravelQuestion('Toshkent metrosi qachon ochilgan?', '1977-yilda', ['1991-yilda', '2010-yilda', '1900-yilda']),
      TravelQuestion('Toshkent teleminorasining balandligi qancha?', '375 metr', ['50 metr', '100 metr', '1000 metr']),
      TravelQuestion('1966-yilda Toshkentda nima boʻlgan?', 'Kuchli zilzila', ['Katta toshqin', 'Vulqon otilgan', 'Qor boʻroni']),
      TravelQuestion('Toshkent qaysi daryo havzasida joylashgan?', 'Chirchiq', ['Zarafshon', 'Amudaryo', 'Surxondaryo']),
    ],
  ),
  TravelCity(
    id: 'samarqand',
    name: 'Samarqand',
    emoji: '🕌',
    region: TravelRegion.uzbekistan,
    facts: [
      'Samarqand 2700 yildan ortiq tarixga ega qadimiy shahar.',
      'Registon maydonida uchta madrasa bor: Ulugʻbek, Sherdor va Tillakori.',
      'Mirzo Ulugʻbek bu yerda yulduzlarni kuzatish uchun rasadxona qurdirgan.',
    ],
    questions: [
      TravelQuestion('Registon maydoni qaysi shaharda?', 'Samarqand', ['Buxoro', 'Xiva', 'Toshkent']),
      TravelQuestion('Registon maydonida nechta madrasa bor?', '3 ta', ['2 ta', '5 ta', '7 ta']),
      TravelQuestion('Samarqandda rasadxona qurdirgan olim kim?', 'Mirzo Ulugʻbek', ['Alisher Navoiy', 'Ibn Sino', 'Al-Xorazmiy']),
      TravelQuestion('Amir Temur maqbarasi qanday ataladi?', 'Goʻri Amir', ['Ark', 'Minorai Kalon', 'Ichan qalʼa']),
      TravelQuestion('Samarqand qaysi daryo vodiysida joylashgan?', 'Zarafshon', ['Chirchiq', 'Sirdaryo', 'Amudaryo']),
    ],
  ),
  TravelCity(
    id: 'buxoro',
    name: 'Buxoro',
    emoji: '🏰',
    region: TravelRegion.uzbekistan,
    facts: [
      'Buxoroning tarixiy markazi YuNESKO Butunjahon merosi roʻyxatiga kiritilgan.',
      'Minorai Kalonning balandligi qariyb 47 metr.',
      'Buyuk tabib Ibn Sino Buxoro yaqinida tugʻilgan.',
    ],
    questions: [
      TravelQuestion('Ark qalʼasi qaysi shaharda?', 'Buxoro', ['Samarqand', 'Xiva', 'Termiz']),
      TravelQuestion('Buxorodagi mashhur baland minora qanday ataladi?', 'Minorai Kalon', ['Kalta minor', 'Teleminora', 'Eyfel minorasi']),
      TravelQuestion('Buxoro yaqinida tugʻilgan buyuk tabib kim?', 'Ibn Sino', ['Mirzo Ulugʻbek', 'Bobur', 'Alisher Navoiy']),
      TravelQuestion('Labi hovuz qaysi shaharda?', 'Buxoro', ['Samarqand', 'Nukus', 'Termiz']),
      TravelQuestion('Somoniylar maqbarasi qaysi shaharda?', 'Buxoro', ['Xiva', 'Termiz', 'Qarshi']),
    ],
  ),
  TravelCity(
    id: 'xiva',
    name: 'Xiva',
    emoji: '🧱',
    region: TravelRegion.uzbekistan,
    facts: [
      'Xivaning ichki shahri — Ichan qalʼa — qalin devor bilan oʻralgan.',
      'Ichan qalʼa 1990-yilda YuNESKO Butunjahon merosi roʻyxatiga kiritilgan.',
      'Kalta minor koʻk koshinlar bilan bezatilgan, lekin u qurib bitkazilmagan.',
    ],
    questions: [
      TravelQuestion('Ichan qalʼa qaysi shaharda?', 'Xiva', ['Buxoro', 'Samarqand', 'Toshkent']),
      TravelQuestion('Xiva qaysi viloyatda joylashgan?', 'Xorazm', ['Buxoro', 'Navoiy', 'Jizzax']),
      TravelQuestion('Xivadagi qurib bitkazilmagan koʻk minora qanday ataladi?', 'Kalta minor', ['Minorai Kalon', 'Teleminora', 'Oqsaroy']),
      TravelQuestion('“Algoritm” soʻzi qaysi xorazmlik olim nomidan kelib chiqqan?', 'Al-Xorazmiy', ['Ibn Sino', 'Mirzo Ulugʻbek', 'Alisher Navoiy']),
      TravelQuestion('Ichan qalʼani nima oʻrab turadi?', 'Qalin devor', ['Dengiz', 'Oʻrmon', 'Baland togʻlar']),
    ],
  ),
  TravelCity(
    id: 'nukus',
    name: 'Nukus',
    emoji: '🎨',
    region: TravelRegion.uzbekistan,
    facts: [
      'Nukus — Qoraqalpogʻiston Respublikasining poytaxti.',
      'Nukusda Savitskiy nomidagi mashhur sanʼat muzeyi bor.',
      'Qoraqalpogʻistondagi Orol dengizi juda kichrayib qolgan.',
    ],
    questions: [
      TravelQuestion('Nukus qaysi respublikaning poytaxti?', 'Qoraqalpogʻiston', ['Tojikiston', 'Qozogʻiston', 'Turkmaniston']),
      TravelQuestion('Nukusdagi mashhur sanʼat muzeyi kimning nomida?', 'Savitskiy', ['Alisher Navoiy', 'Amir Temur', 'Bobur']),
      TravelQuestion('Nukus yonidan qaysi daryo oqadi?', 'Amudaryo', ['Chirchiq', 'Zarafshon', 'Sirdaryo']),
      TravelQuestion('Qoraqalpogʻistondagi qurib borayotgan dengiz qaysi?', 'Orol dengizi', ['Qora dengiz', 'Kaspiy dengizi', 'Oʻrta yer dengizi']),
      TravelQuestion('Orol dengiziga nima boʻlgan?', 'Juda kichrayib qolgan', ['Ikki barobar kattalashgan', 'Butunlay muzlagan', 'Togʻga aylangan']),
    ],
  ),
  TravelCity(
    id: 'fargona',
    name: 'Fargʻona',
    emoji: '🏺',
    region: TravelRegion.uzbekistan,
    facts: [
      'Fargʻona vodiysi atrofi baland togʻlar bilan oʻralgan.',
      'Vodiydagi Margʻilon shahrida mashhur atlas matosi toʻqiladi.',
      'Rishton ustalari chiroyli koʻk-moviy sopol idishlar yasaydi.',
    ],
    questions: [
      TravelQuestion('Mashhur atlas matosi qaysi shaharda toʻqiladi?', 'Margʻilon', ['Nukus', 'Termiz', 'Xiva']),
      TravelQuestion('Rishton ustalari nimasi bilan mashhur?', 'Sopol idishlar', ['Shisha idishlar', 'Temir qoziqlar', 'Qogʻoz kitoblar']),
      TravelQuestion('Fargʻona vodiysini nima oʻrab turadi?', 'Togʻlar', ['Dengiz', 'Choʻl', 'Oʻrmon']),
      TravelQuestion('Atlas nima?', 'Ipak mato', ['Taom', 'Qoʻshiq', 'Oʻyinchoq']),
      TravelQuestion('Fargʻona vodiysida yana qaysi shahar bor?', 'Andijon', ['Xiva', 'Nukus', 'Termiz']),
    ],
  ),
  TravelCity(
    id: 'termiz',
    name: 'Termiz',
    emoji: '🌞',
    region: TravelRegion.uzbekistan,
    facts: [
      'Termiz — Oʻzbekistonning eng janubiy shahri.',
      'Termiz Amudaryo boʻyida joylashgan, daryoning narigi tomoni — Afgʻoniston.',
      'Bu yer Oʻzbekistonning eng issiq joylaridan biri: yozda havo +45 °C gacha isiydi.',
    ],
    questions: [
      TravelQuestion('Oʻzbekistonning eng janubiy shahri qaysi?', 'Termiz', ['Nukus', 'Toshkent', 'Namangan']),
      TravelQuestion('Termiz qaysi daryo boʻyida joylashgan?', 'Amudaryo', ['Zarafshon', 'Chirchiq', 'Sirdaryo']),
      TravelQuestion('Termizda yozda havo qanday boʻladi?', 'Juda issiq', ['Juda sovuq', 'Doim qor yogʻadi', 'Doim yomgʻir yogʻadi']),
      TravelQuestion('Termiz qaysi viloyat markazi?', 'Surxondaryo', ['Qashqadaryo', 'Xorazm', 'Navoiy']),
      TravelQuestion('Amudaryoning narigi tomonida qaysi davlat bor?', 'Afgʻoniston', ['Qozogʻiston', 'Rossiya', 'Xitoy']),
    ],
  ),
  TravelCity(
    id: 'shahrisabz',
    name: 'Shahrisabz',
    emoji: '🏛️',
    region: TravelRegion.uzbekistan,
    facts: [
      'Amir Temur Shahrisabz yaqinida tugʻilgan.',
      'Bu yerda Amir Temur qurdirgan ulkan Oqsaroy qoldiqlari bor.',
      'Shahrisabz soʻzi “yashil shahar” degan maʼnoni bildiradi.',
    ],
    questions: [
      TravelQuestion('Amir Temur qaysi shahar yaqinida tugʻilgan?', 'Shahrisabz', ['Toshkent', 'Nukus', 'Termiz']),
      TravelQuestion('Shahrisabzdagi Amir Temur saroyi qanday ataladi?', 'Oqsaroy', ['Ark', 'Goʻri Amir', 'Kalta minor']),
      TravelQuestion('Shahrisabz soʻzi nimani bildiradi?', 'Yashil shahar', ['Oq shahar', 'Eski shahar', 'Togʻli shahar']),
      TravelQuestion('Shahrisabz qaysi viloyatda joylashgan?', 'Qashqadaryo', ['Surxondaryo', 'Xorazm', 'Andijon']),
      TravelQuestion('Oqsaroyni kim qurdirgan?', 'Amir Temur', ['Mirzo Ulugʻbek', 'Bobur', 'Alisher Navoiy']),
    ],
  ),

  // ---------- Dunyo ----------
  TravelCity(
    id: 'istanbul',
    name: 'Istanbul',
    emoji: '🕌',
    region: TravelRegion.world,
    facts: [
      'Istanbul ikki qitʼada — Yevropa va Osiyoda joylashgan.',
      'Shaharni Bosfor boʻgʻozi ikkiga ajratib turadi.',
      'Istanbul — Turkiyaning eng katta shahri, lekin poytaxt — Anqara.',
    ],
    questions: [
      TravelQuestion('Istanbul qaysi davlatda joylashgan?', 'Turkiya', ['Eron', 'Gretsiya', 'Misr']),
      TravelQuestion('Istanbul nechta qitʼada joylashgan?', '2 ta', ['1 ta', '3 ta', '5 ta']),
      TravelQuestion('Istanbulni ikkiga ajratgan boʻgʻoz qanday ataladi?', 'Bosfor', ['Nil', 'Temza', 'Sena']),
      TravelQuestion('Turkiyaning poytaxti qaysi?', 'Anqara', ['Istanbul', 'Izmir', 'Antaliya']),
      TravelQuestion('Istanbulning qadimgi nomi qanday boʻlgan?', 'Konstantinopol', ['Rim', 'Afina', 'Bagʻdod']),
    ],
  ),
  TravelCity(
    id: 'parij',
    name: 'Parij',
    emoji: '🗼',
    region: TravelRegion.world,
    facts: [
      'Parij — Fransiyaning poytaxti.',
      'Eyfel minorasi 1889-yilda qurilgan.',
      'Luvr muzeyida mashhur “Mona Liza” surati saqlanadi.',
    ],
    questions: [
      TravelQuestion('Eyfel minorasi qaysi shaharda?', 'Parij', ['London', 'Rim', 'Tokio']),
      TravelQuestion('Parij qaysi davlatning poytaxti?', 'Fransiya', ['Italiya', 'Ispaniya', 'Germaniya']),
      TravelQuestion('“Mona Liza” surati qaysi muzeyda saqlanadi?', 'Luvr', ['Ermitaj', 'Britaniya muzeyi', 'Savitskiy muzeyi']),
      TravelQuestion('Parijdan qaysi daryo oqib oʻtadi?', 'Sena', ['Temza', 'Nil', 'Tibr']),
      TravelQuestion('Eyfel minorasi qachon qurilgan?', '1889-yilda', ['1789-yilda', '1950-yilda', '2000-yilda']),
    ],
  ),
  TravelCity(
    id: 'london',
    name: 'London',
    emoji: '💂',
    region: TravelRegion.world,
    facts: [
      'London — Buyuk Britaniyaning poytaxti.',
      'Londondagi mashhur soat minorasi Big Ben deb ataladi.',
      'Dunyodagi eng birinchi metro 1863-yilda Londonda ochilgan.',
    ],
    questions: [
      TravelQuestion('Big Ben soat minorasi qaysi shaharda?', 'London', ['Parij', 'Nyu-York', 'Pekin']),
      TravelQuestion('London qaysi davlatning poytaxti?', 'Buyuk Britaniya', ['Fransiya', 'AQSh', 'Kanada']),
      TravelQuestion('Dunyodagi eng birinchi metro qaysi shaharda ochilgan?', 'London', ['Toshkent', 'Parij', 'Tokio']),
      TravelQuestion('Londondan qaysi daryo oqib oʻtadi?', 'Temza', ['Sena', 'Nil', 'Amudaryo']),
      TravelQuestion('Londonning mashhur qizil avtobuslari qanday?', 'Ikki qavatli', ['Bir gʻildirakli', 'Suzuvchi', 'Uchuvchi']),
    ],
  ),
  TravelCity(
    id: 'rim',
    name: 'Rim',
    emoji: '🏟️',
    region: TravelRegion.world,
    facts: [
      'Rim — Italiyaning poytaxti.',
      'Kolizey — qariyb 2000 yillik qadimiy amfiteatr.',
      'Rim ichida dunyodagi eng kichik davlat — Vatikan joylashgan.',
    ],
    questions: [
      TravelQuestion('Kolizey qaysi shaharda?', 'Rim', ['Afina', 'Parij', 'Qohira']),
      TravelQuestion('Rim qaysi davlatning poytaxti?', 'Italiya', ['Ispaniya', 'Gretsiya', 'Fransiya']),
      TravelQuestion('Dunyodagi eng kichik davlat qaysi?', 'Vatikan', ['Xitoy', 'Rossiya', 'Kanada']),
      TravelQuestion('Kolizey nima?', 'Qadimiy amfiteatr', ['Baland minora', 'Katta koʻprik', 'Daryo porti']),
      TravelQuestion('Xaritada Italiya nimaga oʻxshaydi?', 'Etikka', ['Qalpoqqa', 'Baliqqa', 'Yulduzga']),
    ],
  ),
  TravelCity(
    id: 'qohira',
    name: 'Qohira',
    emoji: '🐪',
    region: TravelRegion.world,
    facts: [
      'Qohira — Misrning poytaxti va Afrikadagi eng katta shaharlardan biri.',
      'Shahar yonida mashhur Giza piramidalari va Sfinks bor.',
      'Qohiradan dunyodagi eng uzun daryolardan biri — Nil oqib oʻtadi.',
    ],
    questions: [
      TravelQuestion('Qohira qaysi davlatning poytaxti?', 'Misr', ['Turkiya', 'Hindiston', 'Marokash']),
      TravelQuestion('Qohira yonida qanday mashhur qadimiy inshootlar bor?', 'Piramidalar', ['Eyfel minorasi', 'Kolizey', 'Buyuk Xitoy devori']),
      TravelQuestion('Qohiradan qaysi daryo oqib oʻtadi?', 'Nil', ['Temza', 'Sena', 'Amudaryo']),
      TravelQuestion('Qohira qaysi qitʼada joylashgan?', 'Afrika', ['Yevropa', 'Avstraliya', 'Janubiy Amerika']),
      TravelQuestion('Sfinks qanday koʻrinishda?', 'Odam boshli sher', ['Qanotli ot', 'Ikki boshli burgut', 'Baliq dumli qiz']),
    ],
  ),
  TravelCity(
    id: 'pekin',
    name: 'Pekin',
    emoji: '🐼',
    region: TravelRegion.world,
    facts: [
      'Pekin — Xitoyning poytaxti.',
      'Pekin yaqinidan Buyuk Xitoy devori oʻtadi.',
      'Shahar markazida imperatorlar yashagan “Taqiqlangan shahar” saroyi bor.',
    ],
    questions: [
      TravelQuestion('Pekin qaysi davlatning poytaxti?', 'Xitoy', ['Yaponiya', 'Koreya', 'Mongoliya']),
      TravelQuestion('Pekin yaqinidagi juda uzun devor qanday ataladi?', 'Buyuk Xitoy devori', ['Berlin devori', 'Ichan qalʼa', 'Kolizey']),
      TravelQuestion('Xitoy imperatorlari yashagan saroy qanday ataladi?', 'Taqiqlangan shahar', ['Luvr', 'Ark', 'Oqsaroy']),
      TravelQuestion('Qaysi oq-qora ayiq Xitoyning ramzi?', 'Panda', ['Koala', 'Oq ayiq', 'Qoʻngʻir ayiq']),
      TravelQuestion('Xitoyda ovqat koʻpincha nima bilan yeyiladi?', 'Choʻp tayoqchalar', ['Qoshiq', 'Vilka', 'Pichoq']),
    ],
  ),
  TravelCity(
    id: 'tokio',
    name: 'Tokio',
    emoji: '🗻',
    region: TravelRegion.world,
    facts: [
      'Tokio — Yaponiyaning poytaxti va dunyodagi eng katta shaharlardan biri.',
      'Ochiq kunlarda Tokiodan Yaponiyaning eng baland togʻi — Fuji koʻrinadi.',
      'Yaponiyada juda tez yuradigan “Sinkansen” poyezdlari bor.',
    ],
    questions: [
      TravelQuestion('Tokio qaysi davlatning poytaxti?', 'Yaponiya', ['Xitoy', 'Koreya', 'Tailand']),
      TravelQuestion('Yaponiyaning eng baland togʻi qaysi?', 'Fuji', ['Everest', 'Elbrus', 'Kilimanjaro']),
      TravelQuestion('Yaponiyaning tezyurar poyezdi qanday ataladi?', 'Sinkansen', ['Afrosiyob', 'Metro', 'Tramvay']),
      TravelQuestion('Yaponiyani qanday nom bilan atashadi?', 'Quyosh chiqar mamlakat', ['Muz mamlakati', 'Choʻl mamlakati', 'Oʻrmon mamlakati']),
      TravelQuestion('Yaponiya qayerda joylashgan?', 'Orollarda', ['Choʻl oʻrtasida', 'Muzliklarda', 'Togʻ ichida']),
    ],
  ),
  TravelCity(
    id: 'nyu_york',
    name: 'Nyu-York',
    emoji: '🗽',
    region: TravelRegion.world,
    facts: [
      'Nyu-York — AQShning eng katta shahri, lekin poytaxt — Vashington.',
      'Ozodlik haykalini AQShga Fransiya sovgʻa qilgan.',
      'Nyu-Yorkda juda koʻp osmonoʻpar binolar bor.',
    ],
    questions: [
      TravelQuestion('Ozodlik haykali qaysi shaharda?', 'Nyu-York', ['London', 'Parij', 'Rim']),
      TravelQuestion('Nyu-York qaysi davlatda joylashgan?', 'AQSh', ['Kanada', 'Buyuk Britaniya', 'Avstraliya']),
      TravelQuestion('AQShning poytaxti qaysi?', 'Vashington', ['Nyu-York', 'London', 'Toronto']),
      TravelQuestion('Ozodlik haykalini qaysi davlat sovgʻa qilgan?', 'Fransiya', ['Italiya', 'Yaponiya', 'Xitoy']),
      TravelQuestion('Juda baland binolar nima deb ataladi?', 'Osmonoʻpar', ['Kulba', 'Chodir', 'Oʻtov']),
    ],
  ),
];
// dart format on
