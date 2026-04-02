// ── Listing (annonce) ──────────────────────────────────────────
class Listing {
  final int id;
  final String sellerId;
  final String? shopId;
  final String? agencyId;
  final String type; // products | services | shops | real_estate
  final String title;
  final String subtitle;
  final String price;
  final String city;
  final String? badge;
  final bool verified;
  final String seller;
  final int views;
  final int contacts;
  bool favorite;
  final String image;
  final List<String> images;
  final String description;
  final String condition;
  final int visits;
  final String postedAt;
  final String address;
  final List<String> tags;
  // real_estate extras
  final String? propertyType;
  final String? surface;
  final int? rooms;
  final bool? furnished;

  Listing({
    required this.id, required this.sellerId, this.shopId, this.agencyId,
    required this.type, required this.title, required this.subtitle,
    required this.price, required this.city, this.badge, required this.verified,
    required this.seller, required this.views, required this.contacts,
    required this.favorite, required this.image, required this.images,
    required this.description, required this.condition, required this.visits,
    required this.postedAt, required this.address, this.tags = const [],
    this.propertyType, this.surface, this.rooms, this.furnished,
  });
}

// ── Seller ─────────────────────────────────────────────────────
class Seller {
  final String id;
  final String name;
  final String type;
  final String city;
  final String phone;
  final bool verified;
  final bool premium;
  final double rating;
  final int reviewCount;
  final String responseTime;
  final String responseRate;
  final String memberSince;
  final int publications;
  final int totalViews;
  final String bio;
  final String avatar;
  final String cover;
  final String? shopId;
  final String? agencyId;

  const Seller({
    required this.id, required this.name, required this.type, required this.city,
    required this.phone, required this.verified, required this.premium,
    required this.rating, required this.reviewCount, required this.responseTime,
    required this.responseRate, required this.memberSince, required this.publications,
    required this.totalViews, required this.bio, required this.avatar,
    required this.cover, this.shopId, this.agencyId,
  });
}

// ── Shop ───────────────────────────────────────────────────────
class Shop {
  final String id;
  final String ownerId;
  final String name;
  final String tagline;
  final String category;
  final String city;
  final String phone;
  final String email;
  final bool verified;
  final bool premium;
  final double rating;
  final int reviewCount;
  final int articleCount;
  final int sales;
  final String memberSince;
  final String responseTime;
  final String description;
  final String logo;
  final String cover;
  final int trustLevel;
  final String lastActive;
  final String returnPolicy;
  final String deliveryZone;

  const Shop({
    required this.id, required this.ownerId, required this.name, required this.tagline,
    required this.category, required this.city, required this.phone, required this.email,
    required this.verified, required this.premium, required this.rating,
    required this.reviewCount, required this.articleCount, required this.sales,
    required this.memberSince, required this.responseTime, required this.description,
    required this.logo, required this.cover, required this.trustLevel,
    required this.lastActive, required this.returnPolicy, required this.deliveryZone,
  });
}

// ── Agency ─────────────────────────────────────────────────────
class Agency {
  final String id;
  final String ownerId;
  final String name;
  final String tagline;
  final String city;
  final String phone;
  final bool verified;
  final double rating;
  final int reviewCount;
  final int propertyCount;
  final int dealsClosed;
  final String memberSince;
  final String responseTime;
  final String description;
  final String logo;
  final String cover;
  final int trustLevel;
  final List<String> zones;
  final String licenseNumber;

  const Agency({
    required this.id, required this.ownerId, required this.name, required this.tagline,
    required this.city, required this.phone, required this.verified, required this.rating,
    required this.reviewCount, required this.propertyCount, required this.dealsClosed,
    required this.memberSince, required this.responseTime, required this.description,
    required this.logo, required this.cover, required this.trustLevel,
    required this.zones, required this.licenseNumber,
  });
}

// ── ChatThread ─────────────────────────────────────────────────
class ChatMessage {
  final String id;
  final String author; // 'me' | 'other'
  final String text;
  final String time;

  const ChatMessage({required this.id, required this.author, required this.text, required this.time});
}

class ChatThread {
  final String id;
  final String sellerId;
  final int listingId;
  final String name;
  final String avatar;
  final String contextLabel;
  final String contextImage;
  final String phone;
  final int unread;
  final String lastTime;
  final List<ChatMessage> messages;

  ChatThread({
    required this.id, required this.sellerId, required this.listingId,
    required this.name, required this.avatar, required this.contextLabel,
    required this.contextImage, required this.phone, required this.unread,
    required this.lastTime, required this.messages,
  });
}

// ── Review ─────────────────────────────────────────────────────
class Review {
  final String id;
  final String targetId;
  final String author;
  final double rating;
  final String text;
  final String date;

  const Review({
    required this.id, required this.targetId, required this.author,
    required this.rating, required this.text, required this.date,
  });
}

// ── PremiumPlan ────────────────────────────────────────────────
class PremiumPlan {
  final String id;
  final String name;
  final String price;
  final String period;
  final bool popular;
  final List<String> features;

  const PremiumPlan({
    required this.id, required this.name, required this.price, required this.period,
    this.popular = false, required this.features,
  });
}

// ── OnboardingSlide ────────────────────────────────────────────
class OnboardingSlide {
  final String icon;
  final String title;
  final String text;

  const OnboardingSlide({required this.icon, required this.title, required this.text});
}
