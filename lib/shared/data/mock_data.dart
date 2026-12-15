import '../../features/auth/domain/entities/user_entity.dart';
import '../../features/home/domain/entities/service_category_entity.dart';
import '../../features/requests/domain/entities/request_entity.dart';
import '../../features/offers/domain/entities/offer_entity.dart';

class WalletTransaction {
  final String id;
  final String titleAr;
  final String titleEn;
  final double amount;
  final bool isCredit;
  final DateTime date;

  const WalletTransaction({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.amount,
    required this.isCredit,
    required this.date,
  });
}

class PromoBannerItem {
  final String id;
  final String badgeAr;
  final String badgeEn;
  final String titleAr;
  final String titleEn;
  final String subtitleAr;
  final String subtitleEn;
  final int startColor;
  final int endColor;
  final String categoryId;

  const PromoBannerItem({
    required this.id,
    required this.badgeAr,
    required this.badgeEn,
    required this.titleAr,
    required this.titleEn,
    required this.subtitleAr,
    required this.subtitleEn,
    required this.startColor,
    required this.endColor,
    required this.categoryId,
  });
}

/// Rich in-memory mock data for Fanny (فاني).
/// All lists are mutable so create/accept/status-update actions work live at runtime.
class MockData {
  MockData._();

  // ─────────────────────── CATEGORIES ──────────────────────────────────────
  static final List<ServiceCategoryEntity> categories = [
    const ServiceCategoryEntity(id: 'plumbing',       nameEn: 'Plumbing',        nameAr: 'سباكة',          iconName: 'plumbing',            colorValue: 0xFF1565C0),
    const ServiceCategoryEntity(id: 'electrical',     nameEn: 'Electrical',      nameAr: 'كهرباء',         iconName: 'electrical_services', colorValue: 0xFFE65100),
    const ServiceCategoryEntity(id: 'ac_repair',      nameEn: 'AC Repair',       nameAr: 'تكييف وتبريد',   iconName: 'ac_unit',             colorValue: 0xFF00796B),
    const ServiceCategoryEntity(id: 'carpentry',      nameEn: 'Carpentry',       nameAr: 'نجارة',          iconName: 'carpenter',           colorValue: 0xFF5D4037),
    const ServiceCategoryEntity(id: 'painting',       nameEn: 'Painting',        nameAr: 'دهانات وديكور',  iconName: 'format_paint',        colorValue: 0xFF7B1FA2),
    const ServiceCategoryEntity(id: 'cleaning',       nameEn: 'Cleaning',        nameAr: 'تنظيف شامل',     iconName: 'cleaning_services',   colorValue: 0xFF2E7D32),
    const ServiceCategoryEntity(id: 'appliances',     nameEn: 'Appliances',      nameAr: 'صيانة أجهزة',    iconName: 'kitchen',             colorValue: 0xFF0277BD),
    const ServiceCategoryEntity(id: 'general_repair', nameEn: 'General Repair',  nameAr: 'إصلاح عام',      iconName: 'build',               colorValue: 0xFFC2185B),
    const ServiceCategoryEntity(id: 'aluminum',       nameEn: 'Aluminum & Glass',nameAr: 'ألوميتال وزجاج', iconName: 'window',              colorValue: 0xFF455A64),
    const ServiceCategoryEntity(id: 'masonry',        nameEn: 'Masonry & Tiles', nameAr: 'محارة وسيراميك', iconName: 'home_repair_service', colorValue: 0xFF37474F),
  ];

  // ─────────────────────── PROMO BANNERS ───────────────────────────────────
  static final List<PromoBannerItem> promoBanners = [
    const PromoBannerItem(
      id: 'promo_1',
      badgeAr: 'عرض الصيف',
      badgeEn: 'Summer Deal',
      titleAr: 'خصم 20% على صيانة التكييف',
      titleEn: '20% Off AC Maintenance & Freon',
      subtitleAr: 'فحص شامل وتنظيف وغسيل الوحدات بضمان 30 يوم',
      subtitleEn: 'Full inspection, deep cleaning & 30-day warranty',
      startColor: 0xFF0F766E,
      endColor: 0xFF2DBD6E,
      categoryId: 'ac_repair',
    ),
    const PromoBannerItem(
      id: 'promo_2',
      badgeAr: 'استجابة فورية',
      badgeEn: 'Fast Dispatch',
      titleAr: 'فنيون معتمدون في أقل من 45 دقيقة',
      titleEn: 'Verified Technicians Under 45 Min',
      subtitleAr: 'تغطية شاملة للقاهرة الكبرى والجيزة والإسكندرية',
      subtitleEn: 'Full coverage across Greater Cairo, Giza & Alex',
      startColor: 0xFF1E3A8A,
      endColor: 0xFF2563EB,
      categoryId: 'plumbing',
    ),
    const PromoBannerItem(
      id: 'promo_3',
      badgeAr: 'ضمان فاني',
      badgeEn: 'Fanny Guarantee',
      titleAr: 'أسعار شفافة وعروض متعددة قبل التنفيذ',
      titleEn: 'Compare Quotes Before You Book',
      subtitleAr: 'اختر الفني الأنسب حسب السعر والتقييم والخبرة',
      subtitleEn: 'Pick the best pro by price, rating & completed jobs',
      startColor: 0xFF7C2D12,
      endColor: 0xFFEA580C,
      categoryId: 'electrical',
    ),
  ];

  // ─────────────────────── WALLET TRANSACTIONS ─────────────────────────────
  static final List<WalletTransaction> walletTransactions = [
    WalletTransaction(
      id: 'tx_1',
      titleAr: 'مكافأة استرداد نقدي - صيانة تكييف',
      titleEn: 'Cashback Reward - AC Service',
      amount: 150,
      isCredit: true,
      date: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    WalletTransaction(
      id: 'tx_2',
      titleAr: 'دفع طلب #req_003 - تركيب باب خشبي',
      titleEn: 'Payment #req_003 - Wooden Door Install',
      amount: 1200,
      isCredit: false,
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    WalletTransaction(
      id: 'tx_3',
      titleAr: 'شحن رصيد المحفظة (فودافون كاش)',
      titleEn: 'Wallet Top-up (Vodafone Cash)',
      amount: 2500,
      isCredit: true,
      date: DateTime.now().subtract(const Duration(days: 4)),
    ),
    WalletTransaction(
      id: 'tx_4',
      titleAr: 'استرداد تأمين طلب ملغى',
      titleEn: 'Refund - Cancelled Request Deposit',
      amount: 400,
      isCredit: true,
      date: DateTime.now().subtract(const Duration(days: 7)),
    ),
  ];

  // ─────────────────────── USERS ────────────────────────────────────────────
  static final List<UserEntity> users = [
    // Customers
    const UserEntity(
      id: 'user_customer_1',
      name: 'أحمد حسن',
      email: 'ahmed@example.com',
      phone: '01012345678',
      role: UserRole.customer,
      avatarUrl: 'https://ui-avatars.com/api/?name=Ahmed+Hassan&background=1A9554&color=fff&size=200',
    ),
    const UserEntity(
      id: 'user_customer_2',
      name: 'سارة محمود',
      email: 'sara@example.com',
      phone: '01123456789',
      role: UserRole.customer,
      avatarUrl: 'https://ui-avatars.com/api/?name=Sara+Mahmoud&background=7B1FA2&color=fff&size=200',
    ),
    const UserEntity(
      id: 'user_customer_3',
      name: 'خالد إبراهيم',
      email: 'khaled@example.com',
      phone: '01234567890',
      role: UserRole.customer,
      avatarUrl: 'https://ui-avatars.com/api/?name=Khaled+Ibrahim&background=1565C0&color=fff&size=200',
    ),

    // Technicians (10 verified pros)
    const UserEntity(
      id: 'user_tech_1',
      name: 'محمد علي',
      email: 'mohamed@example.com',
      phone: '01098765432',
      role: UserRole.technician,
      avatarUrl: 'https://ui-avatars.com/api/?name=Mohamed+Ali&background=E65100&color=fff&size=200',
      specialty: 'plumbing',
      rating: 4.9,
      completedJobs: 248,
      bio: 'سباك محترف بخبرة 12 عاماً في كشف التسربات وتأسيس السباكة الحديثة بالقاهرة الكبرى.',
    ),
    const UserEntity(
      id: 'user_tech_2',
      name: 'كريم سعد',
      email: 'karim@example.com',
      phone: '01234567891',
      role: UserRole.technician,
      avatarUrl: 'https://ui-avatars.com/api/?name=Karim+Saad&background=1565C0&color=fff&size=200',
      specialty: 'electrical',
      rating: 4.8,
      completedJobs: 184,
      bio: 'مهندس وفني كهرباء معتمد، متخصص في لوحات التوزيع وحماية الأحمال والسمارت هوم.',
    ),
    const UserEntity(
      id: 'user_tech_3',
      name: 'سامي محمود',
      email: 'sami@example.com',
      phone: '01555567892',
      role: UserRole.technician,
      avatarUrl: 'https://ui-avatars.com/api/?name=Sami+Mahmoud&background=5D4037&color=fff&size=200',
      specialty: 'carpentry',
      rating: 4.95,
      completedJobs: 312,
      bio: 'نجار موبيليا وأبواب مصمتة بخبرة 15 عاماً وتشطيبات خشبية فاخرة.',
    ),
    const UserEntity(
      id: 'user_tech_4',
      name: 'طارق فؤاد',
      email: 'tarek@example.com',
      phone: '01066554433',
      role: UserRole.technician,
      avatarUrl: 'https://ui-avatars.com/api/?name=Tarek+Fouad&background=00796B&color=fff&size=200',
      specialty: 'ac_repair',
      rating: 4.85,
      completedJobs: 215,
      bio: 'فني تكييف وتبريد معتمد لجميع الماركات (كاريير، شارب، LG) شحن فريون وصيانة دورية.',
    ),
    const UserEntity(
      id: 'user_tech_5',
      name: 'حسن الجندي',
      email: 'hassan@example.com',
      phone: '01177889900',
      role: UserRole.technician,
      avatarUrl: 'https://ui-avatars.com/api/?name=Hassan+Elgendy&background=7B1FA2&color=fff&size=200',
      specialty: 'painting',
      rating: 4.75,
      completedJobs: 134,
      bio: 'متخصص دهانات حديثة وديكورات جبس بورد ومعالجة الرطوبة والشروخ.',
    ),
    const UserEntity(
      id: 'user_tech_6',
      name: 'يوسف عادل',
      email: 'youssef@example.com',
      phone: '01288990011',
      role: UserRole.technician,
      avatarUrl: 'https://ui-avatars.com/api/?name=Youssef+Adel&background=2E7D32&color=fff&size=200',
      specialty: 'cleaning',
      rating: 4.7,
      completedJobs: 167,
      bio: 'فريق تنظيف متكامل للشقق والفيلات بعد التشطيب مع تعقيم بالبخار.',
    ),
    const UserEntity(
      id: 'user_tech_7',
      name: 'عمرو نبيل',
      email: 'amr@example.com',
      phone: '01022334455',
      role: UserRole.technician,
      avatarUrl: 'https://ui-avatars.com/api/?name=Amr+Nabil&background=0277BD&color=fff&size=200',
      specialty: 'appliances',
      rating: 4.82,
      completedJobs: 190,
      bio: 'صيانة الغسالات الأوتوماتيك والثلاجات والبوتاجازات بقطع غيار أصلية.',
    ),
    const UserEntity(
      id: 'user_tech_8',
      name: 'مصطفى شريف',
      email: 'mostafa@example.com',
      phone: '01144556677',
      role: UserRole.technician,
      avatarUrl: 'https://ui-avatars.com/api/?name=Mostafa+Sherif&background=455A64&color=fff&size=200',
      specialty: 'aluminum',
      rating: 4.65,
      completedJobs: 92,
      bio: 'تفصيل وصيانة شبابيك وأبواب ألوميتال PS وقطاع جامبو وزجاج سيكوريت.',
    ),
    const UserEntity(
      id: 'user_tech_9',
      name: 'إبراهيم كمال',
      email: 'ibrahim@example.com',
      phone: '01599887766',
      role: UserRole.technician,
      avatarUrl: 'https://ui-avatars.com/api/?name=Ibrahim+Kamal&background=37474F&color=fff&size=200',
      specialty: 'masonry',
      rating: 4.78,
      completedJobs: 121,
      bio: 'تركيب سيراميك وبورسلين ورخام وترميمات المطبخ والحمام.',
    ),
    const UserEntity(
      id: 'user_tech_10',
      name: 'وليد أنور',
      email: 'walid@example.com',
      phone: '01033445566',
      role: UserRole.technician,
      avatarUrl: 'https://ui-avatars.com/api/?name=Walid+Anwar&background=C2185B&color=fff&size=200',
      specialty: 'general_repair',
      rating: 4.88,
      completedJobs: 276,
      bio: 'فني صيانة منزلية شاملة: تعليق شاشات، ستائر، أرفف، وإصلاحات سريعة.',
    ),

    // Admin
    const UserEntity(
      id: 'user_admin_1',
      name: 'فريق فاني',
      email: 'admin@fanny.app',
      phone: '01000000000',
      role: UserRole.admin,
      avatarUrl: 'https://ui-avatars.com/api/?name=Fanny+Admin&background=0F172A&color=fff&size=200',
    ),
  ];

  // ─────────────────────── REQUESTS (12 realistic requests) ────────────────
  static final List<RequestEntity> requests = [
    RequestEntity(
      id: 'req_001',
      customerId: 'user_customer_1',
      customerName: 'أحمد حسن',
      customerAvatar: 'https://ui-avatars.com/api/?name=Ahmed+Hassan&background=1A9554&color=fff&size=200',
      title: 'تسرب مياه أسفل حوض المطبخ',
      description: 'يوجد تسرب مستمر في وصلة الصرف تحت الحوض مع تنقيط خفيف من المحبس العمومي، يحتاج فحص وتغيير الجوان.',
      category: 'plumbing',
      categoryNameAr: 'سباكة',
      categoryNameEn: 'Plumbing',
      location: 'مدينة نصر، القاهرة',
      status: RequestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      photoUrls: ['https://images.unsplash.com/photo-1585704032915-c3400ca199e7?w=400'],
      budget: 500,
      offersCount: 3,
    ),
    RequestEntity(
      id: 'req_002',
      customerId: 'user_customer_1',
      customerName: 'أحمد حسن',
      customerAvatar: 'https://ui-avatars.com/api/?name=Ahmed+Hassan&background=1A9554&color=fff&size=200',
      title: 'عطل في لوحة الكهرباء الرئيسية',
      description: 'القاطع الرئيسي يفصل باستمرار عند تشغيل الغسالة والتكييف معاً، نحتاج فحص الأحمال وتغيير المفتاح الأوتوماتيك.',
      category: 'electrical',
      categoryNameAr: 'كهرباء',
      categoryNameEn: 'Electrical',
      location: 'المعادي، القاهرة',
      status: RequestStatus.inProgress,
      createdAt: DateTime.now().subtract(const Duration(hours: 18)),
      photoUrls: [],
      budget: 400,
      offersCount: 2,
      assignedTechnicianId: 'user_tech_2',
      assignedTechnicianName: 'كريم سعد',
    ),
    RequestEntity(
      id: 'req_003',
      customerId: 'user_customer_1',
      customerName: 'أحمد حسن',
      customerAvatar: 'https://ui-avatars.com/api/?name=Ahmed+Hassan&background=1A9554&color=fff&size=200',
      title: 'تركيب باب خشبي مصمت للغرفة',
      description: 'تركيب باب خشب زان مقاس 90×210 مع الكالون والمفصلات وضبط البرور.',
      category: 'carpentry',
      categoryNameAr: 'نجارة',
      categoryNameEn: 'Carpentry',
      location: 'الرحاب، القاهرة الجديدة',
      status: RequestStatus.completed,
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      photoUrls: ['https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400'],
      budget: 1200,
      offersCount: 3,
      assignedTechnicianId: 'user_tech_3',
      assignedTechnicianName: 'سامي محمود',
    ),
    RequestEntity(
      id: 'req_004',
      customerId: 'user_customer_1',
      customerName: 'أحمد حسن',
      customerAvatar: 'https://ui-avatars.com/api/?name=Ahmed+Hassan&background=1A9554&color=fff&size=200',
      title: 'صيانة وشحن فريون تكييف شارب 2.25 حصان',
      description: 'التكييف لا يبرد بشكل كافٍ ويصدر صوتاً خفيفاً من الوحدة الداخلية، يحتاج غسيل وشحن فريون R410.',
      category: 'ac_repair',
      categoryNameAr: 'تكييف وتبريد',
      categoryNameEn: 'AC Repair',
      location: 'مصر الجديدة، القاهرة',
      status: RequestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(minutes: 40)),
      photoUrls: [],
      budget: 750,
      offersCount: 2,
    ),
    RequestEntity(
      id: 'req_005',
      customerId: 'user_customer_1',
      customerName: 'أحمد حسن',
      customerAvatar: 'https://ui-avatars.com/api/?name=Ahmed+Hassan&background=1A9554&color=fff&size=200',
      title: 'دهان حائطين في غرفة المعيشة',
      description: 'تغيير لون حائطين إلى جراي فاتح مط مع معجنة شروخ بسيطة قبل الدهان (مساحة 24 متر).',
      category: 'painting',
      categoryNameAr: 'دهانات وديكور',
      categoryNameEn: 'Painting',
      location: 'التجمع الخامس، القاهرة',
      status: RequestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      photoUrls: [],
      budget: 950,
      offersCount: 2,
    ),
    RequestEntity(
      id: 'req_006',
      customerId: 'user_customer_1',
      customerName: 'أحمد حسن',
      customerAvatar: 'https://ui-avatars.com/api/?name=Ahmed+Hassan&background=1A9554&color=fff&size=200',
      title: 'تنظيف شامل لشقة بعد التشطيب',
      description: 'تنظيف شقة 150 متر (3 غرف + ريسيبشن + 2 حمام) إزالة بقايا دهان وتلميع الزجاج والأرضيات.',
      category: 'cleaning',
      categoryNameAr: 'تنظيف شامل',
      categoryNameEn: 'Cleaning',
      location: '6 أكتوبر، الجيزة',
      status: RequestStatus.inProgress,
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      photoUrls: [],
      budget: 1400,
      offersCount: 2,
      assignedTechnicianId: 'user_tech_6',
      assignedTechnicianName: 'يوسف عادل',
    ),
    RequestEntity(
      id: 'req_007',
      customerId: 'user_customer_1',
      customerName: 'أحمد حسن',
      customerAvatar: 'https://ui-avatars.com/api/?name=Ahmed+Hassan&background=1A9554&color=fff&size=200',
      title: 'تصليح غسالة LG أوتوماتيك لا تصرف المياه',
      description: 'تظهر رسالة خطأ OE على الشاشة عند مرحلة العصر، غالباً طلمبة الصرف أو الفلتر مسدود.',
      category: 'appliances',
      categoryNameAr: 'صيانة أجهزة',
      categoryNameEn: 'Appliances',
      location: 'الدقي، الجيزة',
      status: RequestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 9)),
      photoUrls: [],
      budget: 600,
      offersCount: 2,
    ),
    RequestEntity(
      id: 'req_008',
      customerId: 'user_customer_1',
      customerName: 'أحمد حسن',
      customerAvatar: 'https://ui-avatars.com/api/?name=Ahmed+Hassan&background=1A9554&color=fff&size=200',
      title: 'تغيير سلك ناموسية وضبط شباك ألوميتال',
      description: 'شباك البلكونة يحتاج تغيير السلك وتظبيط العجل والمقبض لأنه ثقيل في الفتح.',
      category: 'aluminum',
      categoryNameAr: 'ألوميتال وزجاج',
      categoryNameEn: 'Aluminum & Glass',
      location: 'الشيخ زايد، الجيزة',
      status: RequestStatus.completed,
      createdAt: DateTime.now().subtract(const Duration(days: 6)),
      photoUrls: [],
      budget: 450,
      offersCount: 1,
      assignedTechnicianId: 'user_tech_8',
      assignedTechnicianName: 'مصطفى شريف',
    ),
    RequestEntity(
      id: 'req_009',
      customerId: 'user_customer_2',
      customerName: 'سارة محمود',
      customerAvatar: 'https://ui-avatars.com/api/?name=Sara+Mahmoud&background=7B1FA2&color=fff&size=200',
      title: 'تعليق شاشة 65 بوصة و3 أرفف ديكور',
      description: 'مطلوب فني معه هيلتي وميزان مياه لتعليق الشاشة على حائط خرساني وإخفاء الأسلاك.',
      category: 'general_repair',
      categoryNameAr: 'إصلاح عام',
      categoryNameEn: 'General Repair',
      location: 'الزمالك، القاهرة',
      status: RequestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
      photoUrls: [],
      budget: 350,
      offersCount: 2,
    ),
    RequestEntity(
      id: 'req_010',
      customerId: 'user_customer_3',
      customerName: 'خالد إبراهيم',
      customerAvatar: 'https://ui-avatars.com/api/?name=Khaled+Ibrahim&background=1565C0&color=fff&size=200',
      title: 'إعادة لصق 4 بلاطات سيراميك في الحمام',
      description: 'توجد 4 بلاطات مفكوكة بجوار البانيو تحتاج فك وتنظيف وإعادة تركيب وسقية ضد الماء.',
      category: 'masonry',
      categoryNameAr: 'محارة وسيراميك',
      categoryNameEn: 'Masonry & Tiles',
      location: 'سموحة، الإسكندرية',
      status: RequestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 11)),
      photoUrls: [],
      budget: 550,
      offersCount: 1,
    ),
    RequestEntity(
      id: 'req_011',
      customerId: 'user_customer_2',
      customerName: 'سارة محمود',
      customerAvatar: 'https://ui-avatars.com/api/?name=Sara+Mahmoud&background=7B1FA2&color=fff&size=200',
      title: 'تركيب خلاط دش جروهي وسخان فوري',
      description: 'تركيب خلاط مدفون جديد واختبار ضغط المياه في حمام الضيوف.',
      category: 'plumbing',
      categoryNameAr: 'سباكة',
      categoryNameEn: 'Plumbing',
      location: 'مدينتي، القاهرة الجديدة',
      status: RequestStatus.inProgress,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      photoUrls: [],
      budget: 650,
      offersCount: 2,
      assignedTechnicianId: 'user_tech_1',
      assignedTechnicianName: 'محمد علي',
    ),
    RequestEntity(
      id: 'req_012',
      customerId: 'user_customer_1',
      customerName: 'أحمد حسن',
      customerAvatar: 'https://ui-avatars.com/api/?name=Ahmed+Hassan&background=1A9554&color=fff&size=200',
      title: 'تركيب نجفة كريستال وإضاءة LED مخفية',
      description: 'تركيب نجفة صالون وتوصيل شريط ليد في بيت النور مع مفتاح ديمر.',
      category: 'electrical',
      categoryNameAr: 'كهرباء',
      categoryNameEn: 'Electrical',
      location: 'حدائق الأهرام، الجيزة',
      status: RequestStatus.cancelled,
      createdAt: DateTime.now().subtract(const Duration(days: 9)),
      photoUrls: [],
      budget: 500,
      offersCount: 1,
    ),
  ];

  // ─────────────────────── OFFERS (16 realistic offers) ────────────────────
  static final List<OfferEntity> offers = [
    // Offers for req_001
    OfferEntity(
      id: 'offer_001',
      requestId: 'req_001',
      technicianId: 'user_tech_1',
      technicianName: 'محمد علي',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Mohamed+Ali&background=E65100&color=fff&size=200',
      technicianRating: 4.9,
      technicianCompletedJobs: 248,
      technicianSpecialty: 'سباكة',
      price: 350,
      estimatedDuration: 'ساعتان',
      note: 'سأفحص المحبس والوصلات بالكامل مع تغيير الجوان بقطع أصلية وضمان شهر.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
    ),
    OfferEntity(
      id: 'offer_002',
      requestId: 'req_001',
      technicianId: 'user_tech_10',
      technicianName: 'وليد أنور',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Walid+Anwar&background=C2185B&color=fff&size=200',
      technicianRating: 4.88,
      technicianCompletedJobs: 276,
      technicianSpecialty: 'إصلاح عام وسباكة',
      price: 300,
      estimatedDuration: 'ساعة ونصف',
      note: 'قريب من مدينة نصر وأقدر أوصل خلال 30 دقيقة.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    OfferEntity(
      id: 'offer_003',
      requestId: 'req_001',
      technicianId: 'user_tech_2',
      technicianName: 'كريم سعد',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Karim+Saad&background=1565C0&color=fff&size=200',
      technicianRating: 4.8,
      technicianCompletedJobs: 184,
      technicianSpecialty: 'صيانة منزلية',
      price: 420,
      estimatedDuration: 'ساعتان',
      note: 'يشمل قطع الغيار الإيطالي واختبار ضغط المياه.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(minutes: 40)),
    ),

    // Offer for req_002 (accepted)
    OfferEntity(
      id: 'offer_004',
      requestId: 'req_002',
      technicianId: 'user_tech_2',
      technicianName: 'كريم سعد',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Karim+Saad&background=1565C0&color=fff&size=200',
      technicianRating: 4.8,
      technicianCompletedJobs: 184,
      technicianSpecialty: 'كهرباء',
      price: 380,
      estimatedDuration: 'ساعتان',
      note: 'تركيب قاطع شنيدر أصلي وفحص توزيع الأحمال بالكمبيوتر.',
      isAccepted: true,
      createdAt: DateTime.now().subtract(const Duration(hours: 16)),
    ),

    // Offers for req_004 (AC repair)
    OfferEntity(
      id: 'offer_005',
      requestId: 'req_004',
      technicianId: 'user_tech_4',
      technicianName: 'طارق فؤاد',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Tarek+Fouad&background=00796B&color=fff&size=200',
      technicianRating: 4.85,
      technicianCompletedJobs: 215,
      technicianSpecialty: 'تكييف وتبريد',
      price: 680,
      estimatedDuration: 'ساعتان',
      note: 'غسيل بالضغط + فحص تسريب + شحن فريون هندي أصلي مع ضمان 3 شهور.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(minutes: 25)),
    ),
    OfferEntity(
      id: 'offer_006',
      requestId: 'req_004',
      technicianId: 'user_tech_7',
      technicianName: 'عمرو نبيل',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Amr+Nabil&background=0277BD&color=fff&size=200',
      technicianRating: 4.82,
      technicianCompletedJobs: 190,
      technicianSpecialty: 'تكييف وأجهزة',
      price: 720,
      estimatedDuration: 'ساعتان ونصف',
      note: 'فحص شامل للكمبريسور والمروحة وتنظيف الفلاتر ومواسير الصرف.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(minutes: 15)),
    ),

    // Offers for req_005 (Painting)
    OfferEntity(
      id: 'offer_007',
      requestId: 'req_005',
      technicianId: 'user_tech_5',
      technicianName: 'حسن الجندي',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Hassan+Elgendy&background=7B1FA2&color=fff&size=200',
      technicianRating: 4.75,
      technicianCompletedJobs: 134,
      technicianSpecialty: 'دهانات وديكور',
      price: 850,
      estimatedDuration: 'يوم عمل',
      note: 'شامل المعجون والسنفرة ووشين بلاستيك جوتن فينوماستيك بدون روائح.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    OfferEntity(
      id: 'offer_008',
      requestId: 'req_005',
      technicianId: 'user_tech_9',
      technicianName: 'إبراهيم كمال',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Ibrahim+Kamal&background=37474F&color=fff&size=200',
      technicianRating: 4.78,
      technicianCompletedJobs: 121,
      technicianSpecialty: 'تشطيبات ودهانات',
      price: 920,
      estimatedDuration: 'يوم عمل',
      note: 'معالجة الشروخ بشاش فايبر قبل الدهان وتغليف الأثاث.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),

    // Offers for req_007 (Appliances)
    OfferEntity(
      id: 'offer_009',
      requestId: 'req_007',
      technicianId: 'user_tech_7',
      technicianName: 'عمرو نبيل',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Amr+Nabil&background=0277BD&color=fff&size=200',
      technicianRating: 4.82,
      technicianCompletedJobs: 190,
      technicianSpecialty: 'صيانة أجهزة',
      price: 480,
      estimatedDuration: 'ساعة ونصف',
      note: 'معاينة وتغيير طلمبة الصرف الكوري الأصلية في نفس الزيارة.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 7)),
    ),
    OfferEntity(
      id: 'offer_010',
      requestId: 'req_007',
      technicianId: 'user_tech_4',
      technicianName: 'طارق فؤاد',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Tarek+Fouad&background=00796B&color=fff&size=200',
      technicianRating: 4.85,
      technicianCompletedJobs: 215,
      technicianSpecialty: 'أجهزة منزلية',
      price: 550,
      estimatedDuration: 'ساعتان',
      note: 'فحص الكارتة والخرطوم وضمان 6 شهور على الطلمبة.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),

    // Offers for req_009 (General repair)
    OfferEntity(
      id: 'offer_011',
      requestId: 'req_009',
      technicianId: 'user_tech_10',
      technicianName: 'وليد أنور',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Walid+Anwar&background=C2185B&color=fff&size=200',
      technicianRating: 4.88,
      technicianCompletedJobs: 276,
      technicianSpecialty: 'إصلاح عام',
      price: 300,
      estimatedDuration: 'ساعة',
      note: 'معي حامل متحرك أصلي وفيشر فولاذي وضغط نظيف بالمكنسة.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    OfferEntity(
      id: 'offer_012',
      requestId: 'req_009',
      technicianId: 'user_tech_3',
      technicianName: 'سامي محمود',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Sami+Mahmoud&background=5D4037&color=fff&size=200',
      technicianRating: 4.95,
      technicianCompletedJobs: 312,
      technicianSpecialty: 'نجارة وتركيبات',
      price: 340,
      estimatedDuration: 'ساعة ونصف',
      note: 'تركيب الأرفف بميزان ليزر وإخفاء الكابلات بضغط احترافي.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),

    // Offer for req_010 (Masonry)
    OfferEntity(
      id: 'offer_013',
      requestId: 'req_010',
      technicianId: 'user_tech_9',
      technicianName: 'إبراهيم كمال',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Ibrahim+Kamal&background=37474F&color=fff&size=200',
      technicianRating: 4.78,
      technicianCompletedJobs: 121,
      technicianSpecialty: 'محارة وسيراميك',
      price: 500,
      estimatedDuration: '3 ساعات',
      note: 'لصق بمادة سيكا المقاومة للرطوبة وسقية إيبوكسي.',
      isAccepted: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    ),

    // Offer for req_011 (accepted)
    OfferEntity(
      id: 'offer_014',
      requestId: 'req_011',
      technicianId: 'user_tech_1',
      technicianName: 'محمد علي',
      technicianAvatarUrl: 'https://ui-avatars.com/api/?name=Mohamed+Ali&background=E65100&color=fff&size=200',
      technicianRating: 4.9,
      technicianCompletedJobs: 248,
      technicianSpecialty: 'سباكة',
      price: 600,
      estimatedDuration: '3 ساعات',
      note: 'تركيب الخلاط المدفون وضبط الميزان واختبار ضغط 10 بار.',
      isAccepted: true,
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 20)),
    ),
  ];

  // ─────────────────────── HELPERS ──────────────────────────────────────────

  static UserEntity? findUserByEmail(String email, UserRole role) {
    try {
      return users.firstWhere((u) => u.email == email && u.role == role);
    } catch (_) {
      return null;
    }
  }

  static List<UserEntity> getAllTechnicians() =>
      users.where((u) => u.role == UserRole.technician).toList()
        ..sort((a, b) => (b.rating ?? 0).compareTo(a.rating ?? 0));

  static List<RequestEntity> getRequestsForCustomer(String customerId) =>
      requests.where((r) => r.customerId == customerId).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  static List<RequestEntity> getAllRequests() =>
      List<RequestEntity>.from(requests)
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  static List<RequestEntity> getAllPendingRequests() =>
      requests.where((r) => r.status == RequestStatus.pending).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  static List<RequestEntity> getRequestsForTechnician(String technicianId) =>
      requests.where((r) => r.assignedTechnicianId == technicianId).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  static List<OfferEntity> getOffersForRequest(String requestId) =>
      offers.where((o) => o.requestId == requestId).toList()
        ..sort((a, b) => a.price.compareTo(b.price));

  static List<OfferEntity> getOffersForTechnician(String technicianId) =>
      offers.where((o) => o.technicianId == technicianId).toList();
}
