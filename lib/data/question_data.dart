import '../models/question.dart';
import '../data/media_content.dart';

/// BLANK QUESTION TEMPLATE
/// Structure:
/// Category
///   └── 100 / 200 / 500
///         └── 3 Questions each
///
/// You ONLY edit:
/// - text
/// - options
/// - answer
/// - correctAnswer
/// - assetPath
///
/// Do NOT change constructors or basePoints.

final Map<String, Map<int, List<Question>>> questionsByCategory = {
  // ================= CATEGORY 1 =================
  'عام': {
    // -------- 100 POINTS --------
    100: [
      Question.multipleChoice(
        text:
            'أيّ من الحيوانات التالية يُعد الرمز الحيواني الأبرز المرتبط بالهوية الوطنية والتراث الثقافي لدولة الإمارات العربية المتحدة؟',
        options: [
          'المها العربي',
          'الغزال الرملي',
          'الجمل العربي',
          'الصقر الحر',
        ],
        answer: 'الصقر الحر',
        basePoints: 100,
      ),
      Question.multipleChoice(
        text:
            'ما النظام الذي تعتمد عليه العملات الرقمية في تسجيل المعاملات بشكل آمن ولامركزي؟',
        options: [
          'الخوادم المركزية',
          'سلسلة الكتل',
          'التخزين السحابي',
          'الشبكات المغلقة',
        ],
        answer: 'سلسلة الكتل',
        basePoints: 100,
      ),
      Question.mediaJudge(
        text: 'ما هي فئة هذه الورقة النقدية من الدرهم الإماراتي؟',
        basePoints: 100,
        correctAnswer: '500',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: '../assets/media/500dhs.jpg',
        ),
      ),
    ],

    // -------- 200 POINTS --------
    200: [
      Question.multipleChoice(
        text:
            'ما هي الشركة العالمية التابعة لإمارة دبي التي تُعد من أكبر مشغّلي الموانئ في العالم؟',
        options: [
          'Dubai Holding',
          'Emirates Shipping',
          'DP World',
          'Emaar Logistics',
        ],
        answer: 'DP World',
        basePoints: 200,
      ),
      Question.mediaJudge(
        text:
            'المقصود بهذه الآية: أن الإيمان لا يكتمل إلا بقبول ..... ظاهرًا وباطنًا. أكمل العبارة الناقصة',
        basePoints: 200,
        correctAnswer: 'حكم النبي',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/quran01.png',
        ),
      ),

      Question.multipleChoice(
        text:
            'أي نوع من الأطباء يُعدّ المختص في تشخيص وعلاج القولون العصبي (IBS)؟',
        options: [
          'اختصاص أمراض الباطنية العامة',
          'اختصاص أمراض الكبد والمرارة',
          'اختصاص أمراض الجهاز الهضمي',
          'اختصاص الامراض العصبية',
        ],
        answer: 'اختصاص أمراض الجهاز الهضمي',
        basePoints: 200,
      ),
    ],

    // -------- 500 POINTS --------
    500: [
      Question.multipleChoice(
        text:
            'أيّ من المعادن التالية يُعد عنصرًا أساسيًا في صناعة الشرائح الإلكترونية والرقائق المتقدمة، وتُعد الصين لاعبًا رئيسيًا في معالجته وتنقيته عالميًا؟',
        options: ['الإنديوم', 'الغاليوم', 'السيليكون', 'النحاس'],
        answer: 'الغاليوم',
        basePoints: 500,
      ),
      Question.multipleChoice(
        text:
            'عند اكتمال محطة براكة للطاقة النووية، ستضم المحطة ____ مفاعلات بقدرة إجمالية تبلغ 5,600 ميغاواط، وهو ما يعادل نحو ____ من ذروة الطلب على الكهرباء في الإمارات',
        options: [
          'ثلاثة مفاعلات .. 15 من مائة',
          'أربعة مفاعلات .. 25 من مائة',
          'خمسة مفاعلات .. 40 من مائة',
          'ستة مفاعلات .. 50 من مائة',
        ],
        answer: 'أربعة مفاعلات .. 25 من مائة',
        basePoints: 500,
      ),
      Question.mediaJudge(
        text: 'ما اسم هذه الطائرة المقاتلة الشبحية؟',
        basePoints: 500,
        correctAnswer: 'J-20-Fighter-from-China',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/J-20-Fighter-from-China-2.jpg',
        ),
      ),
    ],
  },

  // ================= CATEGORY 2 =================
  'جغرافيا': {
    100: [
      Question.mediaJudge(
        text: 'أين يقع هذا الجبل في الإمارات؟',
        basePoints: 100,
        correctAnswer: 'العين',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/alain.jpg',
        ),
      ),

      Question.multipleChoice(
        text:
            'تقع منطقة بلوشستان التاريخية بين ثلاث دول معاصرة، فما هي هذه الدول؟',
        options: [
          'باكستان – إيران – أفغانستان',
          'أفغانستان – باكستان – طاجيكستان',
          'إيران – أفغانستان – أوزبكستان',
          'إيران – باكستان – تركمانستان',
        ],
        answer: 'باكستان – إيران – أفغانستان',
        basePoints: 100,
      ),
      Question.multipleChoice(
        text: 'أي دولة يقع الجبل الأخضر المعروف بارتفاعه ومناخه البارد؟',
        options: [
          'الإمارات العربية المتحدة',
          'اليمن',
          'السعودية',
          'سلطنة عُمان',
        ],
        answer: 'سلطنة عُمان',
        basePoints: 100,
      ),
    ],
    200: [
      Question.multipleChoice(
        text:
            'ما اسم الحقل الغازي البحري الذي يُعدّ محل نزاع بين الكويت والسعودية من جهة، وإيران من جهة أخرى بسبب تداخل الحدود البحرية؟',
        options: ['حقل الرميلة', 'حقل الدُّرّة', 'حقل مجنون', 'حقل شيبة '],
        answer: 'حقل الدُّرّة',
        basePoints: 200,
      ),
      Question.mediaJudge(
        text:
            'في أي دولة عربية تقع مدينة البتراء الأثرية المعروفة بلون صخورها الوردي وطرازها المعماري المنحوت في الجبال؟',
        basePoints: 200,
        correctAnswer: 'الأردن',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/petra.jpg',
        ),
      ),

      Question.multipleChoice(
        text:
            'ما العامل الأبرز الذي يفسّر ارتفاع ملوحة مياه الخليج العربي مقارنة بالمسطحات البحرية الأخرى؟',
        options: [
          'قلّة الأمطار الموسمية التي تغذي الحوض المائي',
          'ضيق الممر البحري الذي يربط الخليج ببحر عُمان',
          'زيادة معدلات الرياح الموسمية التي تدفع المياه نحو الشمال',
          'ارتفاع نسبة الرسوبيات القادمة من السواحل الرملية',
        ],
        answer: 'ضيق الممر البحري الذي يربط الخليج ببحر عُمان',
        basePoints: 200,
      ),
    ],
    500: [
      Question.multipleChoice(
        text:
            'أيّ من الجزر التالية تُعدّ أكبر جزيرة طبيعية تابعة لإمارة أبوظبي؟',
        options: [
          'جزيرة دلما',
          'جزيرة السعديات',
          'جزيرة أبو الأبيض',
          'جزيرة بوطينة',
        ],
        answer: 'جزيرة أبو الأبيض',
        basePoints: 500,
      ),
      Question.multipleChoice(
        text:
            'أي من الدول التالية تمتلك أكبر احتياطي مؤكد من الغاز الطبيعي في العالم؟',
        options: ['الولايات المتحدة', 'روسيا', 'إيران', 'قطر'],
        answer: 'إيران',
        basePoints: 500,
      ),
      Question.multipleChoice(
        text:
            'من المنظور الجغرافي البحت، ما العامل الأكثر تأثيرًا الذي يفسّر اهتمام دونالد ترامب بغرينلاند لصالح الولايات المتحدة الأمريكية؟',
        options: [
          'إشرافها الجغرافي على الممرات البحرية القطبية المستقبلية المرتبطة بذوبان الجليد',
          'تحكّمها في نقاط اقتراب جوية قصيرة بين أمريكا الشمالية وأوروبا عبر القطب الشمالي',
          'موقعها فوق الصفيحة التكتونية القطبية المستقرة المناسبة للقواعد العسكرية',
          'امتدادها القريب من سواحل كندا بما يسمح بتوسّع إقليمي مباشر',
        ],
        answer:
            'إشرافها الجغرافي على الممرات البحرية القطبية المستقبلية المرتبطة بذوبان الجليد',
        basePoints: 500,
      ),
    ],
  },
  'رياضة': {
    100: [
      Question.mediaJudge(
        text: 'اذكر ثلاثة لاعبين ايطاليين فازوا بابطال اوروبا مرتين',
        basePoints: 100,
        correctAnswer: 'مالديني، نيستا، بيرلو',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/uefa.jpg',
        ),
      ),

      Question.mediaJudge(
        text:
            'ما المعنى الصحيح لاختصار EAA في مجال المكملات الغذائية والرياضة؟',
        basePoints: 100,
        correctAnswer: 'Essential Amino Acid',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/amino.png',
        ),
      ),

      Question.multipleChoice(
        text:
            'في نهائي دوري أبطال أوروبا عام 2005 بين إيه سي ميلان و ليفربول، من هو اللاعب الذي سجل هدف التعادل الثالث (3-3) لصالح ليفربول بعد تنفيذ ركلة جزاء؟',
        options: [
          'ستيفن جيرارد',
          'فلاديمير سميتشر',
          'لويس غارسيا',
          'تشابي ألونسو',
        ],
        answer: 'تشابي ألونسو',
        basePoints: 100,
      ),
    ],
    200: [
      Question.multipleChoice(
        text:
            'من اللاعب الذي أمضى أطول مدة في صدارة التصنيف العالمي للتنس عبر التاريخ؟',
        options: [
          'بيت سامبراس',
          'نوفاك دجوكوفيتش',
          'إيفان ليندل',
          'روجر فيدرير',
        ],
        answer: 'نوفاك دجوكوفيتش',
        basePoints: 200,
      ),
      Question.mediaJudge(
        text:
            ' لماذا صُممت حلبة يو اف سي بشكل ثماني الأضلاع بدل الدائرة أو المربع؟ ',
        basePoints: 200,
        correctAnswer:
            'لتقليل الزوايا الحادة التي قد تحاصر المقاتل وتزيد الإصابات',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/ufc.png',
        ),
      ),

      Question.multipleChoice(
        text: 'أي مدرب اشتهر بأسلوب الضغط العالي العكسي (Gegenpressing)؟',
        options: [
          'بيب غوارديولا',
          'أنطونيو كونتي',
          'دييغو سيميوني',
          'يورغن كلوب',
        ],
        answer: 'يورغن كلوب',
        basePoints: 200,
      ),
    ],
    500: [
      Question.multipleChoice(
        text:
            'عند إنشاء خطوط التسلل الافتراضية في أنظمة الفار الحديثة، أي مرجع جسدي يُعتمد تقنيًا لتحديد وضعية اللاعب لحظة التمرير؟',
        options: [
          'أبعد نقطة تماس أرضي',
          'أعلى نقطة بالجسم',
          'أي نقطة مسموح التسجيل بها',
          'مركز الكتلة',
        ],
        answer: 'أي نقطة مسموح التسجيل بها',
        basePoints: 500,
      ),
      Question.multipleChoice(
        text:
            'أي خطأ ميكانيكي في الجري يُعدّ الأكثر ارتباطًا بزيادة الضغط على الركبتين وحدوث الإصابات على المدى الطويل؟',
        options: [
          'تحريك الذراعين بشكل واسع للخارج أثناء الجري',
          'انخفاض تردد الخطوات مقابل زيادة طول الخطوة',
          'الهبوط بالقدم أمام مركز الجسم ',
          'التنفس السريع خلال الجري الطويل',
        ],
        answer: 'الهبوط بالقدم أمام مركز الجسم ',
        basePoints: 500,
      ),
      Question.mediaJudge(
        text:
            'في الصورة يظهر ملعب شهد عبر تاريخه معارك كروية لا تُنسى، فما هو؟',
        basePoints: 500,
        correctAnswer: 'أليانز أرينا',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/bayern.jpg',
        ),
      ),
    ],
  },
  'لغات/إسلاميات': {
    100: [
      Question.multipleChoice(
        text:
            ' قال المتنبي: \nإذا غامَرْتَ في شَرَفٍ مَرُومِ \n فلا تَقنَعْ بما دونَ النّجومِ \n\nما معنى كلمة مروم في البيت الأول؟ ',
        options: ['سهل المنال', 'مطلوب وعالٍ المنزلة', 'مجهول', 'خطير و قوي'],
        answer: 'مطلوب وعالٍ المنزلة',
        basePoints: 100,
      ),
      Question.multipleChoice(
        text: 'في اللهجة الإماراتية، ما معنى كلمة «غبشة»؟',
        options: [
          'وقت الظهيرة شديد الحر',
          'السهر لوقت متأخر من الليل',
          'وقت الصباح الباكر قبل طلوع الشمس',
          'الجو الغائم الممطر',
        ],
        answer: 'وقت الصباح الباكر قبل طلوع الشمس',
        basePoints: 100,
      ),
      Question.multipleChoice(
        text:
            'قال تعالى في القرآن الكريم:\n\n وَاللَّيْلِ إِذَا عَسْعَس\n ما معنى كلمة عَسْعَسَ في الآية؟ ',
        options: [
          'أضاء وانتشر نوره',
          'اشتدّ ظلامه وأقبل',
          'هبّت رياحه',
          'اختفى سريعًا',
        ],
        answer: 'اشتدّ ظلامه وأقبل',
        basePoints: 100,
      ),
    ],
    200: [
      Question.multipleChoice(
        text:
            'عندما يُقال: "He opened a can of worms", ما المقصد الدقيق من العبارة:',
        options: [
          'قضية مستقرة ظاهرًا لكنها معقّدة',
          'نقاش غير مهم لكنه مزعج',
          'خطأ بسيط سهل الإصلاح',
          'مشكلة صغيرة لكنها طويلة الحل',
        ],
        answer: 'قضية مستقرة ظاهرًا لكنها معقّدة',
        basePoints: 200,
      ),
      Question.mediaJudge(
        text: '-كوّن خمسة كلمات من الأحرف الموضحة بالصورة-',
        basePoints: 200,
        correctAnswer: 'net - ten - set - sent - nest',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/5words.png',
        ),
      ),

      Question.mediaJudge(
        text: 'اذكر خمسة حشرات ذكرت صراحةً في القرآن الكريم:',
        basePoints: 200,
        correctAnswer: 'النحل – النمل – الذباب – الجراد – القُمّل',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/quran02.jpg',
        ),
      ),
    ],
    500: [
      Question.multipleChoice(
        text:
            'من اللهجة الاماراتية: ماذا يسمى النبات الذي يخرج بعد سقوط المطر. يمتاز بلونه السائل المائل إلى الحمرة وطعمه المر. ويؤكل مشوياً للتغلب على مرارته',
        options: ['فقع', 'فريفرو', 'طرثوث', 'قرص'],
        answer: 'طرثوث',
        basePoints: 500,
      ),
      Question.mediaJudge(
        text: 'اشرح الآية الموضحة بالصورة',
        basePoints: 500,
        correctAnswer:
            'التفسير الميسر :  ومن شر ليل شديد الظلمة إذا دخل وتغلغل، وما فيه من الشرور والمؤذيات.',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/quran3.png',
        ),
      ),

      Question.multipleChoice(
        text:
            'إلى أي أصل لغوي تنتمي اللغة الإنجليزية ضمن العائلات اللغوية الأوروبية؟',
        options: [
          'اللغات الجرمانية',
          'اللغات الرومانسية ',
          'اللغات الكلتية',
          'اللغات اللاتينية',
        ],
        answer: 'اللغات الجرمانية',
        basePoints: 500,
      ),
    ],
  },

  'Puzzles': {
    100: [
      Question.mediaJudge(
        text: '-Solve this number visual riddle-',
        basePoints: 100,
        correctAnswer: '8',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/math01.png',
          height: 460,
        ),
      ),

      Question.mediaJudge(
        text: '-Solve the riddle-',
        basePoints: 100,
        correctAnswer:
            'All the organizations are international. MLB is national',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/inter.png',
          height: 460,
        ),
      ),
      Question.mediaJudge(
        text: 'لونين ينتج عنهم اللون الأخضر فما هم؟',
        basePoints: 100,
        correctAnswer: 'الأزرق و الأصفر',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/colors.png',
          height: 460,
        ),
      ),
    ],

    200: [
      Question.mediaJudge(
        text: '-Solve the riddle-',
        basePoints: 200,
        correctAnswer: 'الثور ليس قطعة شطرنج',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/chess.png',
          height: 460,
        ),
      ),

      Question.mediaJudge(
        text: '-خمن الدول-',
        basePoints: 200,
        correctAnswer:
            '1 مصر، 2 الأردن، 3 الإمارات، 4 لبنان، 5 المغرب، 6 تونس، 7 عُمان، 8 العراق، 9 ليبيا، 10 اليمن، 11 البحرين، 12 قطر، 13 عُمان، 14 الأردن',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/countries01.png',
          height: 460,
        ),
      ),

      Question.mediaJudge(
        text:
            'مطلوب تحقيق كش مات خلال حركتين فقط. يبدأ الأبيض بالحركة الأولى، ثم يُفترض ردّ من الأسود، وبعده ينفّذ الأبيض حركته الثانية ليُتمّ الكش مات',
        basePoints: 200,
        correctAnswer: 'الوزير ياخذ الجندي، ثم الفيل كشمات',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/chess01.png',
          height: 460,
        ),
      ),
    ],
    500: [
      Question.mediaJudge(
        text: '-Solve the sequence-',
        basePoints: 500,
        correctAnswer:
            '1×2 = 2   2×3 = 6   3×4 = 12   4×5 = 20   5×6 = 30   6×7 = 42  So the next one:  7×8 = 56',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/seq.png',
          height: 460,
        ),
      ),

      Question.mediaJudge(
        text: '"ولا كلمة"',
        basePoints: 500,
        correctAnswer: 'صدام',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/noword.jpg',
          height: 400,
        ),
      ),

      Question.mediaJudge(
        text: 'إلى أي اتجاه تتحرّك الحافلة؟ إلى اليسار أم اليمين؟',
        basePoints: 500,
        correctAnswer:
            'إلى اليمين، لأن الحافلة من المملكة المتحدة؛ فهم يقودون على الجهة اليسرى ويكون باب الحافلة على الجانب الأيسر',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/bus.png',
        ),
      ),
    ],
  },

  'Multi-media': {
    100: [
      Question.mediaJudge(
        text: 'لأي رسوم متحركة شارة البداية هذه؟',
        basePoints: 100,
        correctAnswer: 'هايدي',
        media: const MediaContent(
          type: MediaType.audio,
          assetPath: 'assets/media/haidi.mp3',
        ),
      ),

      Question.multipleChoice(
        text:
            'من هو المخرج الذي يُعد من أبرز أعماله الأفلام التالية: Seven Samurai (الساموراي السبعة)، Rashomon (راشومون)، Yojimbo (يوجيمبو)، و Ikiru (للعيش)؟',
        options: [
          'أكيرا كوروساوا',
          'ياسوجيرو أوزو',
          'هاياو ميازاكي',
          'ناغيسا أوشيما',
        ],
        answer: 'أكيرا كوروساوا',
        basePoints: 100,
      ),
      Question.mediaJudge(
        text: 'ما هو الفلم الذي جمع هؤلاء النجوم؟',
        basePoints: 100,
        correctAnswer: 'khabi khushi khabi',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/kabi.jpg',
          height: 400,
        ),
      ),
    ],
    200: [
      Question.mediaJudge(
        text: 'ورد في أي عمل هذا المقطع الصوتي؟',
        basePoints: 200,
        correctAnswer: 'Hunter x Hunter',
        media: const MediaContent(
          type: MediaType.audio,
          assetPath: 'assets/media/flute.mp3',
        ),
      ),
      Question.mediaJudge(
        text: 'ورد في أي فلم هذا المقطع الغنائي؟',
        basePoints: 200,
        correctAnswer: 'Sinners',
        media: const MediaContent(
          type: MediaType.audio,
          assetPath: 'assets/media/sinners.mp3',
        ),
      ),

      Question.mediaJudge(
        text: 'ما اسم المسلسل الذي يحمل هذه المقدمة الغنائية؟',
        basePoints: 200,
        correctAnswer: 'الطماعون',
        media: const MediaContent(
          type: MediaType.audio,
          assetPath: 'assets/media/tamaaon.mp3',
        ),
      ),
    ],

    500: [
      Question.mediaJudge(
        text: 'من المتحاوران في المقطع؟',
        basePoints: 500,
        correctAnswer: 'عمر بن الخطاب وأبو جهل',
        media: const MediaContent(
          type: MediaType.video,
          assetPath: 'assets/media/omar.mp4',
        ),
      ),

      Question.mediaJudge(
        text: 'ما هي عناوين الأفلام التي تشير إليها هذه الصور؟ ',
        basePoints: 500,
        correctAnswer:
            'Arrival - Hawls Moving Castle - Platoon - The Last Samurai',
        media: const MediaContent(
          type: MediaType.image,
          assetPath: 'assets/media/movies.png',
          height: 500,
        ),
      ),

      Question.mediaJudge(
        text: 'الى أي عمل تنتمي هذه الأغنية أو ما أسمها؟',
        basePoints: 500,
        correctAnswer: 'Castle in the Sky 1986',
        media: const MediaContent(
          type: MediaType.audio,
          assetPath: 'assets/media/castle.mp3',
        ),
      ),
    ],
  },
};
