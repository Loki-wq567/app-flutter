class Dish {
  const Dish({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
  });

  final String id;
  final String name;
  final String subtitle;
  final String description;
  final double price;
  final String imageUrl;
  final double rating;
  final int reviewCount;
}

final mockDishes = <Dish>[
  const Dish(
    id: 'ceviche',
    name: 'Ceviche Clásico',
    subtitle: 'Peruvian seafood dish',
    description:
        'Our signature dish featuring fresh white fish marinated in zesty lime juice, mixed with sliced red onions, cilantro, and a touch of Peruvian chili for that perfect kick. Served chilled.',
    price: 18.50,
    imageUrl:
        'https://images.unsplash.com/photo-1604908177522-a13651b80e09?auto=format&fit=crop&w=800&q=80',
    rating: 4.8,
    reviewCount: 420,
  ),
  const Dish(
    id: 'tacos',
    name: 'Tacos Al Pastor',
    subtitle: 'Pork tacos with pineapple',
    description:
        'Soft corn tortillas filled with marinated pork, grilled pineapple, and fresh cilantro, topped with onions and a squeeze of lime.',
    price: 12.90,
    imageUrl:
        'https://images.unsplash.com/photo-1562967916-eb82221dfb35?auto=format&fit=crop&w=800&q=80',
    rating: 4.6,
    reviewCount: 310,
  ),
  const Dish(
    id: 'ceviche2',
    name: 'Ceviche Mixto',
    subtitle: 'Mixed seafood ceviche',
    description:
        'A generous mix of shrimp, calamari and fish in a spicy citrus marinade, served with sweet potato and corn.',
    price: 14.20,
    imageUrl:
        'https://images.unsplash.com/photo-1553621042-f6e147245754?auto=format&fit=crop&w=800&q=80',
    rating: 4.7,
    reviewCount: 289,
  ),
];
