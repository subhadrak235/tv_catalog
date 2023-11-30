class Tvdetail {
  Tvdetail({
    required this.id,
    required this.categories,
    required this.title,
    required this.imageUrl,
    required this.oldPrice,
    required this.newPrice,
    required this.launchYear,
    required this.discount,
    required this.availableSizes,
    this.resolution = '3,840 x 2,160',
    this.color = '100% Color Volume',
    this.contrast = 'Dual LED',
    this.motionTechnology = 'Motion Xcelerator',
    this.microDimming = 'Supreme UHD Dimming',
    this.soundOutput = '20W',
    this.speakerType = '2CH',
    required this.rating,
    this.quantity = 1,
  });

  final String id;
  final String categories;
  final String title;
  final String imageUrl;
  final double oldPrice;
  final double newPrice;
  final int launchYear;
  final String discount;
  final List<String> availableSizes;
  final String resolution;
  final String color;
  final String contrast;
  final String motionTechnology;
  final String microDimming;
  final String soundOutput;
  final String speakerType;
  final double rating;
  int quantity;

  @override
  String toString() {
    return 'Tvdetail(id: $id, title: $title,categories: $categories,imageUrl:$imageUrl,discount:$discount)';
  }
}
