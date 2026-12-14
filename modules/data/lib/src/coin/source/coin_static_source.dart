import 'package:domain/domain.dart';

class CoinStaticSource {
  static const int initialBalance = 2450;

  static String _image(String seed) =>
      "https://picsum.photos/seed/$seed/800/600";

  static String _logo(String seed) =>
      "https://picsum.photos/seed/$seed-logo/160/160";

  static final List<CoinProduct> products = [
    CoinProduct(
      id: 1,
      title: "IVI — 1 oylik obuna",
      partner: "IVI",
      image: _image("ivi-cinema"),
      partnerLogo: _logo("ivi"),
      price: 900,
      oldPrice: 1200,
      category: CoinProductCategory.subscription,
      description:
          "IVI onlayn kinoteatrida 1 oy davomida reklamasiz minglab film, serial va multfilmlarni Full HD sifatida tomosha qiling.",
      terms: [
        "Promokod faqat yangi va obunasi tugagan akkauntlarda ishlaydi",
        "ivi.uz → Profil → Promokodni faollashtirish bo'limiga kiriting",
        "Bitta akkauntga bitta promokod qo'llanadi",
      ],
      validityDays: 30,
      available: 48,
      maxPerOrder: 3,
    ),
    CoinProduct(
      id: 2,
      title: "Yandex Plus — 3 oy",
      partner: "Yandex Plus",
      image: _image("yandex-music"),
      partnerLogo: _logo("yandex"),
      price: 1800,
      category: CoinProductCategory.subscription,
      description:
          "Musiqa, kino va kitoblar bitta obunada. Yandex Plus 3 oylik obunasi uchun promokod.",
      terms: [
        "plus.yandex.uz saytida promokod maydoniga kiriting",
        "Obuna faollashgandan keyin avtomatik yangilanmaydi",
      ],
      validityDays: 60,
      available: 12,
      maxPerOrder: 2,
    ),
    CoinProduct(
      id: 3,
      title: "Evos — 50 000 so'mlik kupon",
      partner: "Evos",
      image: _image("evos-burger"),
      partnerLogo: _logo("evos"),
      price: 450,
      category: CoinProductCategory.food,
      description:
          "Evos restoranlari va ilovasida 50 000 so'mgacha bo'lgan buyurtma uchun chegirma kuponi.",
      terms: [
        "Minimal buyurtma — 80 000 so'm",
        "Kassada yoki ilovada promokodni ayting",
      ],
      validityDays: 14,
      available: 120,
      maxPerOrder: 5,
    ),
    CoinProduct(
      id: 4,
      title: "Uzum Tezkor — bepul yetkazib berish",
      partner: "Uzum Tezkor",
      image: _image("delivery-food"),
      partnerLogo: _logo("uzum"),
      price: 150,
      category: CoinProductCategory.food,
      description:
          "Uzum Tezkor orqali keyingi 3 ta buyurtmangizni bepul yetkazib beramiz.",
      terms: ["Promokod 3 marta ishlatiladi", "Faqat Toshkent shahri bo'yicha"],
      validityDays: 21,
      available: 0,
      maxPerOrder: 1,
    ),
    CoinProduct(
      id: 5,
      title: "Afrosiyob poyezdi — 10% chegirma",
      partner: "O'zbekiston temir yo'llari",
      image: _image("afrosiyob-train"),
      partnerLogo: _logo("railway"),
      price: 1500,
      oldPrice: 2000,
      category: CoinProductCategory.travel,
      description:
          "Toshkent — Samarqand — Buxoro yo'nalishidagi Afrosiyob poyezdi chiptalariga 10% chegirma.",
      terms: [
        "Chipta sotib olishda promokodni kiriting",
        "Bayram kunlari amal qilmaydi",
      ],
      validityDays: 45,
      available: 25,
      maxPerOrder: 2,
    ),
    CoinProduct(
      id: 6,
      title: "Hyatt Regency — kechki ovqat",
      partner: "Hyatt Regency Tashkent",
      image: _image("hotel-dinner"),
      partnerLogo: _logo("hyatt"),
      price: 2400,
      category: CoinProductCategory.travel,
      description:
          "Hyatt Regency Tashkent restoranida ikki kishilik kechki ovqatga 30% chegirma.",
      terms: [
        "Oldindan stol band qilish shart",
        "Ichimliklar chegirmaga kirmaydi",
      ],
      validityDays: 30,
      available: 6,
      maxPerOrder: 1,
    ),
    CoinProduct(
      id: 7,
      title: "Korzinka — 100 000 so'm sertifikat",
      partner: "Korzinka",
      image: _image("supermarket"),
      partnerLogo: _logo("korzinka"),
      price: 1100,
      category: CoinProductCategory.shopping,
      description:
          "Korzinka supermarketlarida 100 000 so'mlik xarid sertifikati.",
      terms: ["Kassada QR yoki promokodni ko'rsating", "Qaytim berilmaydi"],
      validityDays: 30,
      available: 80,
      maxPerOrder: 5,
    ),
    CoinProduct(
      id: 8,
      title: "Kinopark — 2 ta chipta",
      partner: "Kinopark",
      image: _image("cinema-hall"),
      partnerLogo: _logo("kinopark"),
      price: 700,
      oldPrice: 850,
      category: CoinProductCategory.entertainment,
      description: "Kinopark kinoteatrlarida istalgan 2D seansga 2 ta chipta.",
      terms: [
        "IMAX va VIP zallarda amal qilmaydi",
        "Kassada promokodni ayting",
      ],
      validityDays: 30,
      available: 34,
      maxPerOrder: 4,
    ),
  ];

  static List<CoinCoupon> initialCoupons() {
    final now = DateTime.now();
    return [
      CoinCoupon(
        id: 1001,
        productId: 3,
        title: "Evos — 50 000 so'mlik kupon",
        body:
            "Evos restoranlari va ilovasida 50 000 so'mgacha chegirma. Minimal buyurtma — 80 000 so'm.",
        image: _image("evos-burger"),
        partner: "Evos",
        partnerLogo: _logo("evos"),
        promoCode: "EVOS-7H2K-91QX",
        price: 450,
        purchasedAt: now.subtract(const Duration(days: 3)),
        expiresAt: now.add(const Duration(days: 11)),
        status: CoinCouponStatus.active,
      ),
      CoinCoupon(
        id: 1002,
        productId: 8,
        title: "Kinopark — 2 ta chipta",
        body:
            "Istalgan 2D seansga 2 ta chipta. IMAX va VIP zallarda amal qilmaydi.",
        image: _image("cinema-hall"),
        partner: "Kinopark",
        partnerLogo: _logo("kinopark"),
        promoCode: "KINO-2X-5540",
        price: 700,
        purchasedAt: now.subtract(const Duration(days: 40)),
        expiresAt: now.subtract(const Duration(days: 10)),
        status: CoinCouponStatus.used,
      ),
    ];
  }
}
