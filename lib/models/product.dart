/// Mirrors one prediction block from the Flask API, e.g. the "halal"
/// entry inside `predictions`:
/// { "status": "success", "prediction": "Halal", "confidence": 91.2 }
class ModelPrediction {
  final String status; // success | error | unavailable
  final String? prediction;
  final double? confidence;
  final String? message;

  ModelPrediction({
    required this.status,
    this.prediction,
    this.confidence,
    this.message,
  });

  factory ModelPrediction.fromJson(Map<String, dynamic> json) {
    return ModelPrediction(
      status: json['status']?.toString() ?? 'unavailable',
      prediction: json['prediction']?.toString(),
      confidence: json['confidence'] == null
          ? null
          : double.tryParse(json['confidence'].toString()),
      message: json['message']?.toString(),
    );
  }

  bool get isSuccess => status == 'success';

  /// Dummy/demo constructor used while the frontend is not yet
  /// wired to the real Flask API.
  factory ModelPrediction.dummy(String prediction, double confidence) {
    return ModelPrediction(
      status: 'success',
      prediction: prediction,
      confidence: confidence,
    );
  }
}

/// One product, combining the raw dataset row (`product`) with the
/// four model predictions (`predictions`) returned by
/// GET /api/product/<barcode> on the Flask backend.
///
/// Field names below match the actual columns in
/// SmartScan_Master_Dataset_M2_5.csv so that swapping dummy data for
/// the real API later requires no UI changes.
class Product {
  final String barcode;
  final String productName;
  final String brand;
  final String? category;
  final String? ingredients;
  final String? nutritionGrade;

  final String? halalStatus; // Halal / Haram / Suspicious
  final String? halalReason;

  final String? ecoLevel; // Excellent / Good / Average / Poor
  final String? packaging;

  final String? ethicalLabel;
  final String? overallEthics;

  final String? healthLevel; // Excellent / Good / Poor
  final String? nutritionWarning;

  final double? smartscanScore; // 0-100 overall score
  final String? productGrade; // A / B / C ...
  final String? recommendation;
  final String? scanVerdict;

  final ModelPrediction halal;
  final ModelPrediction eco;
  final ModelPrediction ethics;
  final ModelPrediction health;

  Product({
    required this.barcode,
    required this.productName,
    required this.brand,
    this.category,
    this.ingredients,
    this.nutritionGrade,
    this.halalStatus,
    this.halalReason,
    this.ecoLevel,
    this.packaging,
    this.ethicalLabel,
    this.overallEthics,
    this.healthLevel,
    this.nutritionWarning,
    this.smartscanScore,
    this.productGrade,
    this.recommendation,
    this.scanVerdict,
    required this.halal,
    required this.eco,
    required this.ethics,
    required this.health,
  });

  /// Parses the full JSON body returned by
  /// GET /api/product/<barcode> — i.e. { success, barcode, product, predictions }
  factory Product.fromApiResponse(Map<String, dynamic> json) {
    final Map<String, dynamic> p =
        Map<String, dynamic>.from(json['product'] as Map);
    final Map<String, dynamic> preds =
        Map<String, dynamic>.from(json['predictions'] as Map);

    ModelPrediction predOrEmpty(String key) {
      final raw = preds[key];
      if (raw == null) return ModelPrediction(status: 'unavailable');
      return ModelPrediction.fromJson(Map<String, dynamic>.from(raw as Map));
    }

    return Product(
      barcode: p['barcode']?.toString() ?? '',
      productName: p['product_name']?.toString() ?? 'Unknown product',
      brand: p['brand']?.toString() ?? 'Unknown brand',
      category: p['category']?.toString(),
      ingredients: p['ingredients']?.toString(),
      nutritionGrade: p['nutrition_grade']?.toString(),
      halalStatus: p['halal_status']?.toString(),
      halalReason: p['halal_reason']?.toString(),
      ecoLevel: p['eco_level']?.toString(),
      packaging: p['packaging']?.toString(),
      ethicalLabel: p['ethical_label']?.toString(),
      overallEthics: p['overall_ethics']?.toString(),
      healthLevel: p['health_level']?.toString(),
      nutritionWarning: p['nutrition_warning']?.toString(),
      smartscanScore: p['smartscan_score'] == null
          ? null
          : double.tryParse(p['smartscan_score'].toString()),
      productGrade: p['product_grade']?.toString(),
      recommendation: p['recommendation']?.toString(),
      scanVerdict: p['scan_verdict']?.toString(),
      halal: predOrEmpty('halal'),
      eco: predOrEmpty('eco'),
      ethics: predOrEmpty('ethics'),
      health: predOrEmpty('health'),
    );
  }

  /// Demo/dummy product used to build and preview the UI before the
  /// Flask API is connected. Shape matches Product.fromApiResponse
  /// exactly, so no screen code changes when we go live later.
  factory Product.dummy() {
    return Product(
      barcode: '4530',
      productName: 'Banana Chips (Sweetened)',
      brand: 'Unknown Brand',
      category: 'Sugary snacks, Confectioneries',
      ingredients:
          'Bananas, vegetable oil (coconut oil, corn oil and/or palm oil), sugar, natural banana flavor.',
      nutritionGrade: 'D',
      halalStatus: 'Halal',
      halalReason: 'No haram ingredient detected',
      ecoLevel: 'Very Poor',
      packaging: 'Plastic',
      ethicalLabel: 'Average',
      overallEthics: 'Average',
      healthLevel: 'Poor',
      nutritionWarning: 'High Fat',
      smartscanScore: 62.62,
      productGrade: 'C',
      recommendation: 'Use Occasionally',
      scanVerdict: 'Average Choice',
      halal: ModelPrediction.dummy('Halal', 91.4),
      eco: ModelPrediction.dummy('Poor', 78.0),
      ethics: ModelPrediction.dummy('Average', 65.5),
      health: ModelPrediction.dummy('Poor', 83.2),
    );
  }

  /// A short list of varied demo products for list/search/history screens.
  static List<Product> dummyList() {
    return [
      Product.dummy(),
      Product(
        barcode: '4559',
        productName: 'Peanuts',
        brand: 'Torn & Glasser',
        category: 'Snacks',
        ingredients: 'Peanuts, wheat flour, sugar, rice flour, salt.',
        nutritionGrade: 'B',
        halalStatus: 'Halal',
        halalReason: 'No haram ingredient detected',
        ecoLevel: 'Very Poor',
        packaging: 'Plastic',
        ethicalLabel: 'Average',
        overallEthics: 'Average',
        healthLevel: 'Good',
        nutritionWarning: 'High Sugar, High Fat',
        smartscanScore: 75.90,
        productGrade: 'B',
        recommendation: 'Recommended',
        scanVerdict: 'Good Choice',
        halal: ModelPrediction.dummy('Halal', 96.1),
        eco: ModelPrediction.dummy('Poor', 71.0),
        ethics: ModelPrediction.dummy('Average', 60.2),
        health: ModelPrediction.dummy('Good', 88.5),
      ),
      Product(
        barcode: '16087',
        productName: 'Organic Salted Nut Mix',
        brand: 'Grizzlies',
        category: 'Snacks',
        ingredients:
            'Organic hazelnuts, organic cashews, organic walnuts, almonds, organic sunflower oil, sea salt.',
        nutritionGrade: 'D',
        halalStatus: 'Halal',
        halalReason: 'No haram ingredient detected',
        ecoLevel: 'Very Poor',
        packaging: 'Plastic',
        ethicalLabel: 'Average',
        overallEthics: 'Average',
        healthLevel: 'Poor',
        nutritionWarning: 'High Fat',
        smartscanScore: 72.22,
        productGrade: 'B',
        recommendation: 'Recommended',
        scanVerdict: 'Good Choice',
        halal: ModelPrediction.dummy('Halal', 94.7),
        eco: ModelPrediction.dummy('Poor', 69.3),
        ethics: ModelPrediction.dummy('Average', 58.9),
        health: ModelPrediction.dummy('Poor', 80.1),
      ),
    ];
  }
}