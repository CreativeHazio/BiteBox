
enum FoodCategory {
  meat,
  fastFood,
  coffee,
  cookies,
  iceCream,
  frieds,
  specials
}

extension CategoryExtension on FoodCategory {
  String get image {
    switch (this) {
      case FoodCategory.meat:
        return "https://images.unsplash.com/photo-1760462898692-a3d8c077ddd9?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjJ8fGNvb2tlZCUyMG1lYXR8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=900";
      case FoodCategory.fastFood:
        return "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aGFtYnVyZ2VyfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=900";
      case FoodCategory.coffee:
        return "https://plus.unsplash.com/premium_photo-1674327105074-46dd8319164b?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OXx8Y29mZmVlfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=900";
      case FoodCategory.cookies:
        return "https://images.unsplash.com/photo-1657418830273-40c19cfff4d7?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjN8fGNvb2tpZXN8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=900";
      case FoodCategory.iceCream:
        return "https://plus.unsplash.com/premium_photo-1733306657240-a398488ea835?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjF8fGljZWNyZWFtfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=900";
      case FoodCategory.frieds:
        return "https://plus.unsplash.com/premium_photo-1683121324474-83460636b0ed?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8ZnJpZXN8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=900";
      case FoodCategory.specials:
        return "https://images.unsplash.com/photo-1761138785048-9dae4abb0a0c?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjJ8fHNwZWNpYWwlMjBmb29kfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=900";

    }
  }
}