import 'package:get/get.dart';
import 'package:real_estate_app/model/prperty_model.dart';

class PropertyController extends GetxController {
  var featuredProperties = <Property>[].obs;
  var latestProperties = <Property>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() {
    featuredProperties.value = [
      Property(
        title: "شقة تمليك فاخرة",
        location: "الرياض",
        price: 2000000,
        area: 300,
        bathrooms: 2,
        rooms: 2,
        rating: 4,
        mainImage: "assets/images/Selection (7).png", // صورة الكارد
        images: [
          "assets/images/Selection (6).png",
          "assets/images/Selection (5).png",
          "assets/images/Selection (4).png",
        ],
        description:
            'تجربة سكنية استثنائية تجمع بين الفخامة والراحة في هذه الفيلا المميزة.\nتتميز بواجهة أنيقة ذات طابع حديث مع مساحات زجاجية واسعة تسمح بدخول الضوء الطبيعي وتمنح إطلالة خلابة على الحديقة والمسبح.',
      ),
      Property(
        title: "منزل حديث",
        location: "جدة",
        price: 1800000,
        area: 300,
        bathrooms: 2,
        rooms: 2,
        rating: 4,
        mainImage: "assets/images/Selection (8).png",
        images: [
          "assets/images/Selection (3).png",
          "assets/images/Selection (8).png",
        ],
        description:
            'تجربة سكنية استثنائية تجمع بين الفخامة والراحة في هذه الفيلا المميزة.\nتتميز بواجهة أنيقة ذات طابع حديث مع مساحات زجاجية واسعة تسمح بدخول الضوء الطبيعي وتمنح إطلالة خلابة على الحديقة والمسبح.',
      ),
    ];

    latestProperties.value = [
      Property(
        title: "منزل واسع مع حديقة",
        location: "الدمام",
        price: 950000,
        area: 300,
        bathrooms: 2,
        rooms: 2,
        rating: 4,
        mainImage: "assets/images/Selection (4).png",
        images: [
          "assets/images/Selection (3).png",
          "assets/images/Selection (4).png",
        ],
        description:
            'تجربة سكنية استثنائية تجمع بين الفخامة والراحة في هذه الفيلا المميزة.\nتتميز بواجهة أنيقة ذات طابع حديث مع مساحات زجاجية واسعة تسمح بدخول الضوء الطبيعي وتمنح إطلالة خلابة على الحديقة والمسبح.',
      ),
      Property(
        title: "شقة استوديو",
        location: "الرياض",
        price: 750000,
        area: 300,
        bathrooms: 2,
        rooms: 2,
        rating: 4,
        mainImage: "assets/images/Selection (5).png",
        images: [
          "assets/images/Selection (8).png",
          "assets/images/Selection (5).png",
        ],
        description:
            'تجربة سكنية استثنائية تجمع بين الفخامة والراحة في هذه الفيلا المميزة.\nتتميز بواجهة أنيقة ذات طابع حديث مع مساحات زجاجية واسعة تسمح بدخول الضوء الطبيعي وتمنح إطلالة خلابة على الحديقة والمسبح.',
      ),
      Property(
        title: "فلة راقية",
        location: "المدينة",
        price: 3000000,
        area: 300,
        bathrooms: 2,
        rooms: 2,
        rating: 4,
        mainImage: "assets/images/Selection (3).png",
        images: [
          "assets/images/Selection (6).png",
          "assets/images/Selection (3).png",
        ],
        description:
            'تجربة سكنية استثنائية تجمع بين الفخامة والراحة في هذه الفيلا المميزة.\nتتميز بواجهة أنيقة ذات طابع حديث مع مساحات زجاجية واسعة تسمح بدخول الضوء الطبيعي وتمنح إطلالة خلابة على الحديقة والمسبح.',
      ),
    ];
  }
}
