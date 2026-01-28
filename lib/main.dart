import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

void main() {
  runApp(const MyApp());
}

/// 品牌主色（淡粉）
const Color brandPink = Color(0xFFFFC1CC);

/// ======================
/// 階梯價格（數量 → 單價）
/// ======================
class PriceTier {
  final int qty; // 數量
  final String unitPrice; // 單價（含LOGO）用字串避免格式問題

  PriceTier({
    required this.qty,
    required this.unitPrice,
  });
}

/// ======================
/// 方案 A：每張圖 = 一個款式/規格 Variant
/// ======================
class ProductVariant {
  final String variantName; // 這張圖對應的名稱（可跟著切換）
  final String image; // 這個 variant 主圖
  final String material;
  final String size;
  final List<String> specs;

  // ✅ 新增：階梯價
  final List<PriceTier> priceTiers;

  ProductVariant({
    required this.variantName,
    required this.image,
    required this.material,
    required this.size,
    required this.specs,
    required this.priceTiers,
  });
}

/// ======================
/// 商品模型（保留你原本商品層級資訊）
/// ======================
class Product {
  final String name; // 系列/商品群名稱（Grid 用）
  final String price; // Grid 卡片顯示用（建議填「起」）
  final List<String> category;

  // ✅ 方案 A 的核心：variants
  final List<ProductVariant> variants;

  Product({
    required this.name,
    required this.price,
    required this.category,
    required this.variants,
  });
}

/// ======================
/// 商品資料
/// ======================
final List<Product> demoProducts = [
  Product(
    name: '招牌燈',
    price: '\$31.50 起',
    category: ['新品'],
    variants: [
      ProductVariant(
        variantName: '招牌燈-圓形（圖案）',
        image: 'assets/products/products1_1.jpg', // ← 換成你的圖
        material: 'ABS塑膠',
        size: '3.8*5.5*2.1cm',
        specs: ['殼料黑銀白三色可選', '圖案UV印刷', '電池: LR41*2'],
        priceTiers: [
          PriceTier(qty: 300, unitPrice: '\$36.00'),
          PriceTier(qty: 500, unitPrice: '\$36.00'),
          PriceTier(qty: 1000, unitPrice: '\$33.75'),
          PriceTier(qty: 2000, unitPrice: '\$32.85'),
          PriceTier(qty: 3000, unitPrice: '\$32.85'),
        ],
      ),
      ProductVariant(
        variantName: '招牌燈-方形（圖案）',
        image: 'assets/products/products1_2.jpg',
        material: 'ABS塑膠',
        size: '3.8*5.7*1.7cm',
        specs: ['殼料黑銀白三色可選', '圖案UV印刷', '電池: LR41*2'],
        priceTiers: [
          PriceTier(qty: 300, unitPrice: '\$36.00'),
          PriceTier(qty: 500, unitPrice: '\$36.00'),
          PriceTier(qty: 1000, unitPrice: '\$33.75'),
          PriceTier(qty: 2000, unitPrice: '\$32.85'),
          PriceTier(qty: 3000, unitPrice: '\$32.85'),
        ],
      ),
      ProductVariant(
        variantName: '招牌燈-圓形（無印）',
        image: 'assets/products/products1_3.jpg',
        material: 'ABS塑膠',
        size: '3.8*5.5*2.1cm',
        specs: ['殼料黑銀白三色可選', '（無印）', '電池: LR41*2'],
        priceTiers: [
          PriceTier(qty: 300, unitPrice: '\$31.50'),
          PriceTier(qty: 500, unitPrice: '\$31.50'),
        ],
      ),
      ProductVariant(
        variantName: '招牌燈-方形（無印）',
        image: 'assets/products/products1_4.jpg',
        material: 'ABS塑膠',
        size: '3.8*5.7*1.7cm',
        specs: ['殼料黑銀白三色可選', '（無印）', '電池: LR41*2'],
        priceTiers: [
          PriceTier(qty: 300, unitPrice: '\$31.50'),
          PriceTier(qty: 500, unitPrice: '\$31.50'),
        ],
      ),
    ],
  ),
Product(
  name: '鑰匙圈-長型燈箱',
  price: '\$25.20 起',
  category: ['生活用品', '新品'],
  variants: [
    ProductVariant(
      variantName: '鑰匙圈-長型燈箱',
      image: 'assets/products/products2.jpg',
      material: 'ABS塑膠',
      size: '5*2.8*1.8cm',
      specs: [
        '殼料黑銀白三色可選',
        '圖案UV印刷',
        '電池: LR44*3',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$27.00'),
        PriceTier(qty: 500, unitPrice: '\$27.00'),
        PriceTier(qty: 1000, unitPrice: '\$26.10'),
        PriceTier(qty: 2000, unitPrice: '\$26.10'),
        PriceTier(qty: 3000, unitPrice: '\$25.20'),
      ],
    ),
  ],
),
Product(
  name: '手提文件袋',
  price: '\$27.45 起',
  category: ['生活用品', '新品'],
  variants: [
    ProductVariant(
      variantName: '手提文件袋',
      image: 'assets/products/products3.jpg',
      material: '牛津帆布',
      size: '30.5*38.3cm',
      specs: [
        '單面單色印刷',
        '格數: 216',
        '雙層袋',
        '防水',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$29.25'),
        PriceTier(qty: 500, unitPrice: '\$28.35'),
        PriceTier(qty: 1000, unitPrice: '\$27.68'),
        PriceTier(qty: 2000, unitPrice: '\$27.54'),
        PriceTier(qty: 3000, unitPrice: '\$27.45'),
      ],
    ),
  ],
),
Product(
  name: 'A4防水文件袋',
  price: '\$5.85 起',
  category: ['生活用品', '新品'],
  variants: [
    ProductVariant(
      variantName: 'A4防水文件袋',
      image: 'assets/products/products4.jpg',
      material: '外部: 防水牛津布；內部: PVC',
      size: '33*24cm',
      specs: [
        '單面單色印刷',
        '防水',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$6.75'),
        PriceTier(qty: 500, unitPrice: '\$6.75'),
        PriceTier(qty: 1000, unitPrice: '\$6.08'),
        PriceTier(qty: 2000, unitPrice: '\$5.94'),
        PriceTier(qty: 3000, unitPrice: '\$5.85'),
      ],
    ),
  ],
),
Product(
  name: '筆袋',
  price: '\$8.10 起',
  category: ['生活用品', '新品'],
  variants: [
    ProductVariant(
      variantName: '筆袋',
      image: 'assets/products/products5.jpg',
      material: '透明網紗／尼龍布邊',
      size: '22.5*10.5*6.5cm',
      specs: [
        '單價含熱轉印小面積LOGO',
        '不含LOGO 1.55/pc',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$9.45'),
        PriceTier(qty: 500, unitPrice: '\$8.78'),
        PriceTier(qty: 1000, unitPrice: '\$8.33'),
        PriceTier(qty: 2000, unitPrice: '\$8.19'),
        PriceTier(qty: 3000, unitPrice: '\$8.10'),
      ],
    ),
  ],
),
Product(
    name: '化妝包',
    price: '\$2.95 起',
    category: ['新品'],
    variants: [
      ProductVariant(
        variantName: '化妝包-大',
        image: 'assets/products/products6_1.jpg',
        material: '透明網紗／尼龍布邊',
        size: '25.5*17*8cm',
        specs: ['單價含熱轉印小面積LOGO', '不含LOGO', ' 3.25/pc'],
        priceTiers: [
          PriceTier(qty: 300, unitPrice: '\$3.80'),
          PriceTier(qty: 500, unitPrice: '\$3.65'),
          PriceTier(qty: 1000, unitPrice: '\$3.55'),
          PriceTier(qty: 2000, unitPrice: '\$3.52'),
          PriceTier(qty: 3000, unitPrice: '\$3.50'),
        ],
      ),
      ProductVariant(
        variantName: '化妝包-中',
        image: 'assets/products/products6_2.jpg',
        material: '透明網紗／尼龍布邊',
        size: '22.5*16*7cm',
        specs: ['單價含熱轉印小面積LOGO', '不含LOGO', '3/pc'],
        priceTiers: [
          PriceTier(qty: 300, unitPrice: '\$3.55'),
          PriceTier(qty: 500, unitPrice: '\$3.40'),
          PriceTier(qty: 1000, unitPrice: '\$3.30'),
          PriceTier(qty: 2000, unitPrice: '\$3.27'),
          PriceTier(qty: 3000, unitPrice: '\$3.25'),
        ],
      ),
      ProductVariant(
        variantName: '化妝包-小',
        image: 'assets/products/products6_3.jpg',
        material: '透明網紗／尼龍布邊',
        size: '16*12*5cm',
        specs: ['單價含熱轉印小面積LOGO', '不含LOGO', '2.7/pc'],
        priceTiers: [
          PriceTier(qty: 300, unitPrice: '\$3.25'),
          PriceTier(qty: 500, unitPrice: '\$3.10'),
          PriceTier(qty: 1000, unitPrice: '\$3.00'),
          PriceTier(qty: 2000, unitPrice: '\$2.97'),
          PriceTier(qty: 3000, unitPrice: '\$2.95'),
        ],
      ),
    ],
  ),
Product(
  name: 'PVC網格袋',
  price: '\$4.50 起',
  category: ['生活用品', '新品'],
  variants: [
    ProductVariant(
      variantName: 'PVC網格袋-A3',
      image: 'assets/products/products7.jpg',
      material: 'PVC',
      size: '43*31cm',
      specs: [
        '防水',
        '單價含單色單面印刷',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '9.00'),
        PriceTier(qty: 500, unitPrice: '8.10'),
        PriceTier(qty: 1000, unitPrice: '7.43'),
        PriceTier(qty: 2000, unitPrice: '7.29'),
        PriceTier(qty: 3000, unitPrice: '7.20'),
      ],
    ),
    ProductVariant(
      variantName: 'PVC網格袋-A4',
      image: 'assets/products/products7.jpg',
      material: 'PVC',
      size: '33.5*24cm',
      specs: [
        '防水',
        '單價含單色單面印刷',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '7.20'),
        PriceTier(qty: 500, unitPrice: '6.30'),
        PriceTier(qty: 1000, unitPrice: '5.63'),
        PriceTier(qty: 2000, unitPrice: '5.49'),
        PriceTier(qty: 3000, unitPrice: '5.40'),
      ],
    ),
    ProductVariant(
      variantName: 'PVC網格袋-A5',
      image: 'assets/products/products7.jpg',
      material: 'PVC',
      size: '24*18cm',
      specs: [
        '防水',
        '單價含單色單面印刷',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '6.30'),
        PriceTier(qty: 500, unitPrice: '5.40'),
        PriceTier(qty: 1000, unitPrice: '4.73'),
        PriceTier(qty: 2000, unitPrice: '4.59'),
        PriceTier(qty: 3000, unitPrice: '4.50'),
      ],
    ),
  ],
),
Product(
  name: '陶瓷旅行茶具組',
  price: '\$157.50 起',
  category: ['生活用品', '禮贈品'],
  variants: [
    ProductVariant(
      variantName: '心想事橙手抓壺旅行組',
      image: 'assets/products/products8_1.jpg',
      material: '陶瓷',
      size: '',
      specs: [
        '一壺三杯收納茶具+茶葉罐+旅行包',
        '景德鎮陶瓷',
        '單價不含LOGO',
      ],
      priceTiers: [
        PriceTier(qty: 500, unitPrice: '\$225.00'),
        PriceTier(qty: 1000, unitPrice: '\$189.00'),
        PriceTier(qty: 2000, unitPrice: '\$171.00'),
        PriceTier(qty: 3000, unitPrice: '\$157.50'),
      ],
    ),
    ProductVariant(
      variantName: '哥窯西施壺旅行茶具',
      image: 'assets/products/products8_2.jpg',
      material: '陶瓷',
      size: '',
      specs: [
        '一壺四杯+茶葉罐+密胺盤+茶夹茶巾+旅行包',
        '景德鎮陶瓷',
        '單價不含LOGO',
      ],
      priceTiers: [
        PriceTier(qty: 500, unitPrice: '\$297.00'),
        PriceTier(qty: 1000, unitPrice: '\$261.00'),
        PriceTier(qty: 2000, unitPrice: '\$225.00'),
        PriceTier(qty: 3000, unitPrice: '\$202.50'),
      ],
    ),
  ],
),
Product(
  name: '陶瓷杯',
  price: '\$112.50 起',
  category: ['生活用品', '禮贈品'],
  variants: [
    ProductVariant(
      variantName: '陶瓷杯',
      image: 'assets/products/products9.jpg',
      material: '陶瓷',
      size: '',
      specs: [
        '杯子+木蓋+湯勺',
        '景德鎮陶瓷',
        '單價不含LOGO',
      ],
      priceTiers: [
        PriceTier(qty: 1000, unitPrice: '\$135.00'),
        PriceTier(qty: 2000, unitPrice: '\$126.00'),
        PriceTier(qty: 3000, unitPrice: '\$112.50'),
      ],
    ),
  ],
),
Product(
  name: '兩用被',
  price: '\$115.65 起',
  category: ['生活用品'],
  variants: [
    ProductVariant(
      variantName: '兩用被',
      image: 'assets/products/products10.jpg',
      material: '磨毛被',
      size: '100*150cm',
      specs: [
        '中間圖案可印刷或電繡',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$150.75'),
        PriceTier(qty: 500, unitPrice: '\$132.75'),
        PriceTier(qty: 1000, unitPrice: '\$123.75'),
        PriceTier(qty: 2000, unitPrice: '\$119.25'),
        PriceTier(qty: 3000, unitPrice: '\$115.65'),
      ],
    ),
  ],
),
Product(
  name: '野餐墊',
  price: '\$72.00 起',
  category: ['生活用品'],
  variants: [
    ProductVariant(
      variantName: '野餐墊 100*145cm',
      image: 'assets/products/products11_1.jpg',
      material: '表面：牛津布 / 底部：防水PVC',
      size: '100*145cm',
      specs: [
        '圖案可訂製',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$108.00'),
        PriceTier(qty: 500, unitPrice: '\$90.00'),
        PriceTier(qty: 1000, unitPrice: '\$81.00'),
        PriceTier(qty: 2000, unitPrice: '\$76.50'),
        PriceTier(qty: 3000, unitPrice: '\$72.00'),
      ],
    ),
    ProductVariant(
      variantName: '野餐墊 200*245cm',
      image: 'assets/products/products11_2.jpg',
      material: '表面：牛津布 / 底部：防水PVC',
      size: '200*245cm',
      specs: [
        '圖案可訂製',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$252.00'),
        PriceTier(qty: 500, unitPrice: '\$238.50'),
        PriceTier(qty: 1000, unitPrice: '\$229.50'),
        PriceTier(qty: 2000, unitPrice: '\$225.00'),
        PriceTier(qty: 3000, unitPrice: '\$220.50'),
      ],
    ),
  ],
),
Product(
  name: '壓克力吊飾',
  price: '\$5.40 起',
  category: ['配件', '新品'],
  variants: [
    ProductVariant(
      variantName: '4*4cm',
      image: 'assets/products/products12_1.jpg',
      material: '壓克力',
      size: '4*4cm',
      specs: [
        '厚度3mm（2mm+1mm）',
        '圖案置中',
        '配圓形扣',
      ],
      priceTiers: [
        PriceTier(qty: 500, unitPrice: '\$6.75'),
        PriceTier(qty: 1000, unitPrice: '\$6.30'),
        PriceTier(qty: 2000, unitPrice: '\$5.40'),
        PriceTier(qty: 3000, unitPrice: '\$5.40'),
      ],
    ),
    ProductVariant(
      variantName: '5*5cm',
      image: 'assets/products/products12_1.jpg',
      material: '壓克力',
      size: '5*5cm',
      specs: [
        '厚度3mm（2mm+1mm）',
        '圖案置中',
        '配圓形扣',
      ],
      priceTiers: [
        PriceTier(qty: 500, unitPrice: '\$6.75'),
        PriceTier(qty: 1000, unitPrice: '\$6.30'),
        PriceTier(qty: 2000, unitPrice: '\$5.85'),
        PriceTier(qty: 3000, unitPrice: '\$5.85'),
      ],
    ),
    ProductVariant(
      variantName: '6*6cm',
      image: 'assets/products/products12_1.jpg',
      material: '壓克力',
      size: '6*6cm',
      specs: [
        '厚度3mm（2mm+1mm）',
        '圖案置中',
        '配圓形扣',
      ],
      priceTiers: [
        PriceTier(qty: 500, unitPrice: '\$7.65'),
        PriceTier(qty: 1000, unitPrice: '\$6.75'),
        PriceTier(qty: 2000, unitPrice: '\$6.30'),
        PriceTier(qty: 3000, unitPrice: '\$6.30'),
      ],
    ),
  ],
),
Product(
  name: '壓克力冰箱貼',
  price: '\$6.75 起',
  category: ['生活用品'],
  variants: [
    ProductVariant(
      variantName: '5*5cm',
      image: 'assets/products/products13.jpg',
      material: '壓克力／軟磁鐵',
      size: '5*5cm',
      specs: [
        '3mm壓克力',
        '1mm軟磁鐵',
      ],
      priceTiers: [
        PriceTier(qty: 500, unitPrice: '\$9.00'),
        PriceTier(qty: 1000, unitPrice: '\$8.10'),
        PriceTier(qty: 2000, unitPrice: '\$6.75'),
        PriceTier(qty: 3000, unitPrice: '\$6.75'),
      ],
    ),
    ProductVariant(
      variantName: '7*7cm',
      image: 'assets/products/products13.jpg',
      material: '壓克力／軟磁鐵',
      size: '7*7cm',
      specs: [
        '3mm壓克力',
        '1mm軟磁鐵',
      ],
      priceTiers: [
        PriceTier(qty: 500, unitPrice: '\$9.90'),
        PriceTier(qty: 1000, unitPrice: '\$9.00'),
        PriceTier(qty: 2000, unitPrice: '\$8.10'),
        PriceTier(qty: 3000, unitPrice: '\$8.10'),
      ],
    ),
  ],
),
Product(
  name: '多功能刨絲組',
  price: '\$19.04',
  category: ['廚房用品'],
  variants: [
    ProductVariant(
      variantName: '多功能刨絲組',
      image: 'assets/products/products14.jpg',
      material: '塑膠／不鏽鋼',
      size: '1.5*27.7cm',
      specs: [
        '細絲／粗絲／切片／薯格/磨蓉/削皮刀',
        '印單色LOGO +0.4/pc',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$20.52'),
        PriceTier(qty: 500, unitPrice: '\$20.52'),
        PriceTier(qty: 1000, unitPrice: '\$19.04'),
        PriceTier(qty: 2000, unitPrice: '\$19.04'),
        PriceTier(qty: 3000, unitPrice: '\$19.04'),
      ],
    ),
  ],
),
Product(
  name: '兩用砧板',
  price: '\$19.35',
  category: ['廚房用品'],
  variants: [
    ProductVariant(
      variantName: '兩用砧板',
      image: 'assets/products/products15.jpg',
      material: 'PP',
      size: '38*22cm',
      specs: [
        '可折疊成瀝水盤',
        '印單色LOGO +0.2/pc',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$20.25'),
        PriceTier(qty: 500, unitPrice: '\$20.25'),
        PriceTier(qty: 1000, unitPrice: '\$20.25'),
        PriceTier(qty: 2000, unitPrice: '\$19.35'),
        PriceTier(qty: 3000, unitPrice: '\$19.35'),
      ],
    ),
  ],
),
Product(
  name: '不鏽鋼砧板',
  price: '\$93.15',
  category: ['廚房用品'],
  variants: [
    ProductVariant(
      variantName: '不鏽鋼砧板',
      image: 'assets/products/products16.jpg',
      material: '304不鏽鋼麥桿 + TPR',
      size: '25*37cm*1cm',
      specs: [
        '切菜/磨刀/磨蓉三用',
        '一面不鏽鋼／一面麥桿',
        '印單色LOGO +0.2/pc',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$94.05'),
        PriceTier(qty: 500, unitPrice: '\$94.05'),
        PriceTier(qty: 1000, unitPrice: '\$93.15'),
        PriceTier(qty: 2000, unitPrice: '\$93.15'),
        PriceTier(qty: 3000, unitPrice: '\$93.15'),
      ],
    ),
  ],
),
Product(
  name: '解凍砧板',
  price: '\$85.05 起',
  category: ['廚房用品'],
  variants: [
    ProductVariant(
      variantName: '大尺寸',
      image: 'assets/products/products17.jpg',
      material: '鋁板 + PP',
      size: '37*25cm / 621g',
      specs: [
        '切菜／磨刀／磨蓉／解凍',
        '印單色LOGO +0.2/pc',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$113.40'),
        PriceTier(qty: 500, unitPrice: '\$113.40'),
        PriceTier(qty: 1000, unitPrice: '\$108.45'),
        PriceTier(qty: 2000, unitPrice: '\$108.45'),
        PriceTier(qty: 3000, unitPrice: '\$108.45'),
      ],
    ),
    ProductVariant(
      variantName: '小尺寸',
      image: 'assets/products/products17.jpg',
      material: '鋁板 + PP',
      size: '31*21cm / 444g',
      specs: [
        '切菜／磨刀／磨蓉／解凍',
        '印單色LOGO +0.2/pc',
      ],
      priceTiers: [
        PriceTier(qty: 300, unitPrice: '\$89.10'),
        PriceTier(qty: 500, unitPrice: '\$89.10'),
        PriceTier(qty: 1000, unitPrice: '\$85.05'),
        PriceTier(qty: 2000, unitPrice: '\$85.05'),
        PriceTier(qty: 3000, unitPrice: '\$85.05'),
      ],
    ),
  ],
),

];

/// ======================
/// App 主體
/// ======================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '艾普拉司 Apluslite',
      theme: ThemeData(
        primaryColor: brandPink,
        scaffoldBackgroundColor: const Color(0xFFF8F8F8),
        appBarTheme: const AppBarTheme(
          backgroundColor: brandPink,
          foregroundColor: Colors.white,
          elevation: 1,
          centerTitle: true,
        ),
      ),
      home: const ProductGridPage(),
    );
  }
}

/// ======================
/// 商品 Grid 頁
/// ======================
class ProductGridPage extends StatefulWidget {
  const ProductGridPage({super.key});

  @override
  State<ProductGridPage> createState() => _ProductGridPageState();
}

class _ProductGridPageState extends State<ProductGridPage>
    with SingleTickerProviderStateMixin {
  final List<String> categories = [
    '全部',
    '新品',
    '生活用品',
    '熱銷',
  ];

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Product> _filterProducts(String category) {
    if (category == '全部') return demoProducts;
    return demoProducts.where((p) => p.category.contains(category)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/logo/logo.png',
              height: 48,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 12),
            const Text(
              '艾普拉司 Apluslite',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: categories.map((c) => Tab(text: c)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: categories.map((category) {
          final filteredProducts = _filterProducts(category);

          return Padding(
            padding: const EdgeInsets.all(16),
            child: GridView.builder(
              itemCount: filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 220,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailPage(product: product),
                      ),
                    );
                  },
                  child: ProductCard(product: product),
                );
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// ======================
/// 商品卡片（使用第一個 variant 的圖當封面）
/// ======================
class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cover =
        product.variants.isNotEmpty ? product.variants.first.image : '';
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: cover.isEmpty
                  ? const SizedBox.shrink()
                  : Image.asset(cover, fit: BoxFit.contain),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              product.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              product.price,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: brandPink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ======================
/// 商品詳情頁（✅滑動 variant 圖片，資訊 & 價格表同步切換）
/// ======================
class ProductDetailPage extends StatefulWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _currentVariantIndex = 0;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final variants = product.variants;
    final current = variants[_currentVariantIndex];

    // 放大檢視用：把所有 variants 的主圖丟進 viewer（可左右切）
    final viewerImages = variants.map((v) => v.image).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(current.variantName),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ PageView：滑動切換 variant
            SizedBox(
              height: 300,
              child: PageView.builder(
                itemCount: variants.length,
                onPageChanged: (index) {
                  setState(() => _currentVariantIndex = index);
                },
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      showImageViewer(
                        context,
                        viewerImages,
                        _currentVariantIndex,
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Image.asset(
                        variants[index].image,
                        fit: BoxFit.contain,
                      ),
                    ),
                  );
                },
              ),
            ),

            // 產品名稱（variant 名稱）
            _title(current.variantName),

            // 材質
            _sectionTitle('材質'),
            _paragraph(current.material),

            // 尺寸
            _sectionTitle('尺寸'),
            _paragraph(current.size),

            // 其他規格
            if (current.specs.isNotEmpty) ...[
              _sectionTitle('其他規格'),
              _bulletList(current.specs),
            ],

            // ✅ 價格表
            if (current.priceTiers.isNotEmpty) ...[
              _sectionTitle('價目表'),
              _priceTierTable(current.priceTiers),
            ],

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

/// ======================
/// 區塊元件
/// ======================
Widget _sectionTitle(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );

Widget _bulletList(List<String> items) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: items
            .map(
              (e) => Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  ', style: TextStyle(fontSize: 16)),
                  Expanded(
                    child: Text(
                      e,
                      style: const TextStyle(fontSize: 16, height: 1.5),
                    ),
                  ),
                ],
              ),
            )
            .toList(),
      ),
    );

Widget _paragraph(String text) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(text, style: const TextStyle(fontSize: 16, height: 1.6)),
    );

Widget _title(String text) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );

/// ✅ 階梯價表格（數量 / 單價）
Widget _priceTierTable(List<PriceTier> tiers) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            // 表頭
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              color: brandPink.withOpacity(0.25),
              child: const Row(
                children: [
                  Expanded(
                    child: Text(
                      '數量',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      '單價 NT',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            // 表身
            ...tiers.map((t) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.grey.shade200),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(child: Text('${t.qty}')),
                    Expanded(
                      child: Text(
                        t.unitPrice,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    ),
  );
}

/// ======================
/// 圖片放大檢視（PhotoView + 下拉關閉）
/// ======================
void showImageViewer(
  BuildContext context,
  List<String> images,
  int initialIndex,
) {
  showDialog(
    context: context,
    barrierColor: Colors.black,
    builder: (_) {
      return _ImageViewer(
        images: images,
        initialIndex: initialIndex,
      );
    },
  );
}

class _ImageViewer extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const _ImageViewer({
    required this.images,
    required this.initialIndex,
  });

  @override
  State<_ImageViewer> createState() => _ImageViewerState();
}

class _ImageViewerState extends State<_ImageViewer> {
  late PageController _controller;
  int _currentIndex = 0;
  double _verticalDragOffset = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _controller = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.black,
      insetPadding: EdgeInsets.zero,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onVerticalDragUpdate: (details) {
          _verticalDragOffset += details.delta.dy;
        },
        onVerticalDragEnd: (details) {
          if (_verticalDragOffset > 120) {
            Navigator.pop(context); // 👇 下拉關閉
          }
          _verticalDragOffset = 0;
        },
        child: Stack(
          children: [
            PhotoViewGallery.builder(
              pageController: _controller,
              itemCount: widget.images.length,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
              },
              builder: (context, index) {
                return PhotoViewGalleryPageOptions(
                  imageProvider: AssetImage(widget.images[index]),
                  minScale: PhotoViewComputedScale.contained,
                  maxScale: PhotoViewComputedScale.covered * 3,
                  heroAttributes: PhotoViewHeroAttributes(
                    tag: widget.images[index],
                  ),
                );
              },
              backgroundDecoration: const BoxDecoration(color: Colors.black),
            ),

            // ❌ 關閉按鈕
            Positioned(
              top: 40,
              right: 20,
              child: IconButton(
                icon: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            // ● 圓點指示器
            Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.images.length,
                  (index) => Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          _currentIndex == index ? Colors.white : Colors.white54,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
