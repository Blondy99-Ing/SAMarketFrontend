import 'models/models.dart';

// ── Onboarding ─────────────────────────────────────────────────
final List<OnboardingSlide> onboardingSlides = [
  const OnboardingSlide(
    icon: '🛍️',
    title: 'Achetez, vendez et trouvez des services au même endroit',
    text: 'Une seule app pour les produits, l\'immobilier, les boutiques, les services et les contacts directs.',
  ),
  const OnboardingSlide(
    icon: '💬',
    title: 'Discutez directement avec vendeurs, bailleurs et prestataires',
    text: 'Ouvrez un chat lié à une annonce, appelez rapidement et retrouvez vos anciennes conversations.',
  ),
  const OnboardingSlide(
    icon: '🚀',
    title: 'Faites grandir votre activité avec Premium',
    text: 'Boost, badge vérifié, statistiques avancées, plus de visibilité et meilleure crédibilité.',
  ),
];

// ── Categories ─────────────────────────────────────────────────
final List<Map<String, String>> categories = [
  {'key': 'all', 'label': 'Tout'},
  {'key': 'products', 'label': 'Produits'},
  {'key': 'services', 'label': 'Services'},
  {'key': 'shops', 'label': 'Boutiques'},
  {'key': 'real_estate', 'label': 'Immobilier'},
];

// ── Sellers ────────────────────────────────────────────────────
final List<Seller> sellers = [
  const Seller(
    id: 's-1', name: 'Léo Tech', type: 'Vendeur', city: 'Douala',
    phone: '+237 678 112 233', verified: true, premium: true,
    rating: 4.8, reviewCount: 142, responseTime: '3 min', responseRate: '97%',
    memberSince: 'Janv. 2022', publications: 34, totalViews: 8240,
    bio: 'Spécialiste smartphones, accessoires et appareils reconditionnés haut de gamme. Livraison rapide à Douala.',
    avatar: 'LT',
    cover: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=1200&auto=format&fit=crop',
    shopId: 'sh-3',
  ),
  const Seller(
    id: 's-2', name: 'ImmoPlus', type: 'Bailleur / Agence', city: 'Douala',
    phone: '+237 655 443 322', verified: true, premium: false,
    rating: 4.6, reviewCount: 89, responseTime: '12 min', responseRate: '88%',
    memberSince: 'Fév. 2021', publications: 21, totalViews: 15300,
    bio: 'Agence immobilière spécialisée dans les studios, appartements, locaux commerciaux et terrains au Cameroun.',
    avatar: 'IM',
    cover: 'https://images.unsplash.com/photo-1460317442991-0ec209397118?q=80&w=1200&auto=format&fit=crop',
    agencyId: 'a-1',
  ),
  const Seller(
    id: 's-3', name: 'Pixel Studio', type: 'Prestataire', city: 'Yaoundé',
    phone: '+237 699 771 120', verified: true, premium: true,
    rating: 4.9, reviewCount: 67, responseTime: '6 min', responseRate: '99%',
    memberSince: 'Août 2022', publications: 12, totalViews: 4850,
    bio: 'Branding, flyers, logos, visuels réseaux sociaux et identité de marque. Projets professionnels uniquement.',
    avatar: 'PS',
    cover: 'https://images.unsplash.com/photo-1516321165247-4aa89a48be28?q=80&w=1200&auto=format&fit=crop',
    shopId: 'sh-2',
  ),
  const Seller(
    id: 's-4', name: 'Jean-Marie Nkolo', type: 'Vendeur', city: 'Yaoundé',
    phone: '+237 674 000 111', verified: true, premium: true,
    rating: 4.7, reviewCount: 198, responseTime: '4 min', responseRate: '95%',
    memberSince: 'Oct. 2021', publications: 56, totalViews: 22100,
    bio: 'Gérant de JM Store, boutique électronique spécialisée en téléphones, audio et gadgets connectés.',
    avatar: 'JN',
    cover: 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?q=80&w=1200&auto=format&fit=crop',
    shopId: 'sh-1',
  ),
];

// ── Shops ──────────────────────────────────────────────────────
final List<Shop> shops = [
  const Shop(
    id: 'sh-1', ownerId: 's-4', name: 'JM Store', tagline: 'Électronique & Accessoires',
    category: 'Électronique', city: 'Yaoundé', phone: '+237 674 000 111', email: 'jmstore@samarket.cm',
    verified: true, premium: true, rating: 4.7, reviewCount: 198, articleCount: 128, sales: 412,
    memberSince: 'Oct. 2021', responseTime: '4 min',
    description: 'Boutique spécialisée en téléphones, écouteurs, accessoires et petits équipements connectés. Tous nos articles sont testés avant expédition.',
    logo: 'JM', cover: 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?q=80&w=1200&auto=format&fit=crop',
    trustLevel: 92, lastActive: "Aujourd'hui", returnPolicy: 'Retours acceptés sous 7 jours',
    deliveryZone: 'Douala, Yaoundé, Bafoussam',
  ),
  const Shop(
    id: 'sh-2', ownerId: 's-3', name: 'Pixel Studio', tagline: 'Design & Création visuelle',
    category: 'Services créatifs', city: 'Yaoundé', phone: '+237 699 771 120', email: 'pixel@samarket.cm',
    verified: true, premium: true, rating: 4.9, reviewCount: 67, articleCount: 12, sales: 134,
    memberSince: 'Août 2022', responseTime: '6 min',
    description: 'Studio de design freelance proposant des services de branding, identité visuelle, flyers, visuels sociaux et supports print.',
    logo: 'PS', cover: 'https://images.unsplash.com/photo-1516321165247-4aa89a48be28?q=80&w=1200&auto=format&fit=crop',
    trustLevel: 98, lastActive: "Aujourd'hui", returnPolicy: 'Corrections illimitées incluses',
    deliveryZone: 'Tout le Cameroun (digital)',
  ),
  const Shop(
    id: 'sh-3', ownerId: 's-1', name: 'Léo Tech Store', tagline: 'Téléphones reconditionnés premium',
    category: 'Électronique', city: 'Douala', phone: '+237 678 112 233', email: 'leotech@samarket.cm',
    verified: true, premium: true, rating: 4.8, reviewCount: 142, articleCount: 34, sales: 287,
    memberSince: 'Janv. 2022', responseTime: '3 min',
    description: 'Spécialiste en smartphones Apple et Samsung reconditionnés. Garantie 3 mois, test complet avant vente.',
    logo: 'LT', cover: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=1200&auto=format&fit=crop',
    trustLevel: 95, lastActive: "Aujourd'hui", returnPolicy: 'Échange sous 14 jours',
    deliveryZone: 'Douala & environs',
  ),
];

// ── Agencies ───────────────────────────────────────────────────
final List<Agency> agencies = [
  const Agency(
    id: 'a-1', ownerId: 's-2', name: 'ImmoPlus', tagline: 'Votre partenaire immobilier',
    city: 'Douala', phone: '+237 655 443 322', verified: true, rating: 4.6, reviewCount: 89,
    propertyCount: 21, dealsClosed: 74, memberSince: 'Fév. 2021', responseTime: '12 min',
    description: 'Agence immobilière professionnelle opérant à Douala et environs. Studios, appartements, locaux commerciaux, terrains titrés.',
    logo: 'IP', cover: 'https://images.unsplash.com/photo-1460317442991-0ec209397118?q=80&w=1200&auto=format&fit=crop',
    trustLevel: 88, zones: ['Akwa', 'Bonapriso', 'Bonanjo', 'Makepe', 'Logpom'],
    licenseNumber: 'MINTP-2021-0478',
  ),
];

// ── Listings ───────────────────────────────────────────────────
final List<Listing> listings = [
  Listing(
    id: 1, sellerId: 's-1', shopId: 'sh-3', type: 'products',
    title: 'iPhone 13 Pro Max 256 Go', subtitle: 'Téléphone reconditionné, excellent état',
    price: '410 000 FCFA', city: 'Douala', badge: 'Premium', verified: true, seller: 'Léo Tech',
    views: 382, contacts: 41, favorite: true,
    image: 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?q=80&w=800&auto=format&fit=crop',
    images: [
      'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1591337676887-a217a6970a8a?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1565849904461-04a58ad377e0?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1556656793-08538906a9f8?q=80&w=800&auto=format&fit=crop',
    ],
    description: 'iPhone 13 Pro Max, batterie 89%, Face ID fonctionnel, livré avec coque de protection. Testé et contrôlé.',
    condition: 'Occasion très propre', visits: 1280, postedAt: "Aujourd'hui", address: 'Akwa, Douala',
    tags: ['Apple', 'iPhone', 'reconditionné'],
  ),
  Listing(
    id: 2, sellerId: 's-3', shopId: 'sh-2', type: 'services',
    title: 'Infographe & designer logo', subtitle: 'Branding, flyers, affiches, identité visuelle',
    price: 'À partir de 20 000 FCFA', city: 'Yaoundé', badge: 'Recommandé', verified: true, seller: 'Pixel Studio',
    views: 221, contacts: 17, favorite: true,
    image: 'https://images.unsplash.com/photo-1558655146-d09347e92766?q=80&w=800&auto=format&fit=crop',
    images: [
      'https://images.unsplash.com/photo-1558655146-d09347e92766?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1626785774573-4b799315345d?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1572044162444-ad60f128bdea?q=80&w=800&auto=format&fit=crop',
    ],
    description: 'Création de logos, chartes graphiques, flyers, catalogues, affiches et visuels pour réseaux sociaux.',
    condition: 'Service disponible', visits: 642, postedAt: 'Hier', address: 'Centre-ville, Yaoundé',
    tags: ['design', 'logo', 'branding'],
  ),
  Listing(
    id: 3, sellerId: 's-4', shopId: 'sh-1', type: 'shops',
    title: 'JM Store', subtitle: 'Boutique en ligne - électronique et accessoires',
    price: '128 produits', city: 'Yaoundé', badge: 'Certifiée', verified: true, seller: 'Jean-Marie Nkolo',
    views: 1402, contacts: 210, favorite: true,
    image: 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?q=80&w=800&auto=format&fit=crop',
    images: [
      'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1487079239520-8f39b66c8b9a?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1511499767150-a48a237f0083?q=80&w=800&auto=format&fit=crop',
    ],
    description: 'Boutique spécialisée en téléphones, écouteurs, accessoires et petits équipements connectés.',
    condition: 'Boutique certifiée', visits: 2310, postedAt: 'Cette semaine', address: 'Bastos, Yaoundé',
  ),
  Listing(
    id: 4, sellerId: 's-2', agencyId: 'a-1', type: 'real_estate',
    title: 'Studio moderne meublé', subtitle: 'Bonapriso, parking et sécurité inclus',
    price: '95 000 FCFA / mois', city: 'Douala', badge: 'Boost', verified: true, seller: 'ImmoPlus',
    views: 520, contacts: 67, favorite: false,
    image: 'https://images.unsplash.com/photo-1494526585095-c41746248156?q=80&w=800&auto=format&fit=crop',
    images: [
      'https://images.unsplash.com/photo-1494526585095-c41746248156?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1560185007-5f0bb1866cab?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1484154218962-a197022b5858?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1507089947368-19c1da9775ae?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?q=80&w=800&auto=format&fit=crop',
    ],
    description: 'Studio meublé avec eau chaude, sécurité 24h, parking, proche des axes et commerces.',
    condition: 'Disponible immédiatement', visits: 910, postedAt: 'Il y a 2 jours', address: 'Bonapriso, Douala',
    propertyType: 'Studio', surface: '28 m²', rooms: 1, furnished: true,
  ),
  Listing(
    id: 5, sellerId: 's-1', shopId: 'sh-3', type: 'products',
    title: 'AirPods Pro 2', subtitle: 'Écouteurs premium, réduction de bruit',
    price: '145 000 FCFA', city: 'Douala', badge: 'Top vente', verified: true, seller: 'Léo Tech',
    views: 191, contacts: 28, favorite: false,
    image: 'https://images.unsplash.com/photo-1606220588913-b3aacb4d2f46?q=80&w=800&auto=format&fit=crop',
    images: [
      'https://images.unsplash.com/photo-1606220588913-b3aacb4d2f46?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1588423771073-b8903fead85b?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1600294036581-65e11e9f29fc?q=80&w=800&auto=format&fit=crop',
    ],
    description: 'AirPods Pro 2 avec boîtier MagSafe, excellente qualité audio, très bon état.',
    condition: 'Occasion récente', visits: 520, postedAt: "Aujourd'hui", address: 'Akwa, Douala',
  ),
  Listing(
    id: 6, sellerId: 's-2', agencyId: 'a-1', type: 'real_estate',
    title: 'Terrain titré 500 m²', subtitle: 'Zone en développement, accès facile',
    price: '12 000 000 FCFA', city: 'Kribi', badge: 'Nouveau', verified: true, seller: 'ImmoPlus',
    views: 88, contacts: 9, favorite: false,
    image: 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?q=80&w=800&auto=format&fit=crop',
    images: [
      'https://images.unsplash.com/photo-1500382017468-9049fed747ef?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1426604966848-d7adac402bff?q=80&w=800&auto=format&fit=crop',
    ],
    description: 'Terrain titré de 500 m², emplacement stratégique pour habitation ou projet commercial.',
    condition: 'Titre foncier disponible', visits: 302, postedAt: 'Cette semaine', address: 'Kribi centre',
    propertyType: 'Terrain', surface: '500 m²', furnished: false,
  ),
  Listing(
    id: 7, sellerId: 's-3', shopId: 'sh-2', type: 'services',
    title: 'Pack branding complet', subtitle: 'Logo, flyers, posts réseaux sociaux',
    price: '65 000 FCFA', city: 'Yaoundé', badge: 'Business', verified: true, seller: 'Pixel Studio',
    views: 101, contacts: 14, favorite: true,
    image: 'https://images.unsplash.com/photo-1516321497487-e288fb19713f?q=80&w=800&auto=format&fit=crop',
    images: [
      'https://images.unsplash.com/photo-1516321497487-e288fb19713f?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1611532736597-de2d4265fba3?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1634942537034-2531766767d1?q=80&w=800&auto=format&fit=crop',
    ],
    description: 'Pack complet pour marque ou petite entreprise avec identité visuelle cohérente et moderne.',
    condition: 'Service sur commande', visits: 410, postedAt: 'Hier', address: 'Yaoundé centre',
  ),
  Listing(
    id: 8, sellerId: 's-4', shopId: 'sh-1', type: 'products',
    title: 'Samsung Galaxy S24 Ultra', subtitle: 'Neuf sous blister, garantie 1 an',
    price: '720 000 FCFA', city: 'Yaoundé', badge: 'Nouveau', verified: true, seller: 'JM Store',
    views: 540, contacts: 62, favorite: false,
    image: 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?q=80&w=800&auto=format&fit=crop',
    images: [
      'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1615380547900-28c21e44d177?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1567581935884-3349723552ca?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1605236453806-6ff36851218e?q=80&w=800&auto=format&fit=crop',
    ],
    description: 'Samsung Galaxy S24 Ultra, 256 Go, stylet S-Pen inclus. Import officiel avec garantie.',
    condition: 'Neuf', visits: 1480, postedAt: "Aujourd'hui", address: 'Bastos, Yaoundé',
  ),
  Listing(
    id: 9, sellerId: 's-2', agencyId: 'a-1', type: 'real_estate',
    title: 'Appartement F3 meublé', subtitle: 'Makepe, 2 chambres, sécurité résidence',
    price: '175 000 FCFA / mois', city: 'Douala', badge: 'Top', verified: true, seller: 'ImmoPlus',
    views: 310, contacts: 45, favorite: true,
    image: 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?q=80&w=800&auto=format&fit=crop',
    images: [
      'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1502005229762-cf1b2da7c5d6?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1556020685-ae41abfc9365?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?q=80&w=800&auto=format&fit=crop',
    ],
    description: 'Bel appartement F3 meublé dans résidence sécurisée. Eau chaude, parking, gardiennage 24h.',
    condition: 'Disponible le 1er', visits: 680, postedAt: 'Il y a 3 jours', address: 'Makepe, Douala',
    propertyType: 'Appartement', surface: '68 m²', rooms: 2, furnished: true,
  ),
  Listing(
    id: 10, sellerId: 's-4', shopId: 'sh-1', type: 'products',
    title: 'Pack accessoires JM Store', subtitle: 'Chargeurs, coques, power banks, câbles',
    price: 'Dès 3 500 FCFA', city: 'Yaoundé', badge: 'Promo', verified: true, seller: 'JM Store',
    views: 340, contacts: 37, favorite: false,
    image: 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?q=80&w=800&auto=format&fit=crop',
    images: [
      'https://images.unsplash.com/photo-1511499767150-a48a237f0083?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1608751819407-8c8672b69a05?q=80&w=800&auto=format&fit=crop',
      'https://images.unsplash.com/photo-1585790050230-5dd28404ccb9?q=80&w=800&auto=format&fit=crop',
    ],
    description: 'Accessoires originaux et compatibles pour téléphones, tablettes et écouteurs. Stock disponible.',
    condition: 'Neuf', visits: 1180, postedAt: "Aujourd'hui", address: 'Bastos, Yaoundé',
  ),
];

// ── Chat threads ───────────────────────────────────────────────
final List<ChatThread> chatThreads = [
  ChatThread(
    id: 't-1', sellerId: 's-1', listingId: 1, name: 'Léo Tech', avatar: 'LT',
    contextLabel: 'iPhone 13 Pro Max 256 Go',
    contextImage: 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?q=80&w=200&auto=format&fit=crop',
    phone: '+237 678 112 233', unread: 2, lastTime: '20:14',
    messages: [
      const ChatMessage(id: 'm-1', author: 'other', text: 'Bonsoir, il est toujours disponible ?', time: '20:12'),
      const ChatMessage(id: 'm-2', author: 'me', text: 'Oui, toujours disponible.', time: '20:13'),
      const ChatMessage(id: 'm-3', author: 'other', text: 'Je peux passer demain à Akwa ?', time: '20:14'),
    ],
  ),
  ChatThread(
    id: 't-2', sellerId: 's-2', listingId: 4, name: 'ImmoPlus', avatar: 'IM',
    contextLabel: 'Studio moderne meublé',
    contextImage: 'https://images.unsplash.com/photo-1494526585095-c41746248156?q=80&w=200&auto=format&fit=crop',
    phone: '+237 655 443 322', unread: 0, lastTime: '18:36',
    messages: [
      const ChatMessage(id: 'm-4', author: 'other', text: 'La visite est possible demain à 10h.', time: '18:32'),
      const ChatMessage(id: 'm-5', author: 'me', text: 'Oui, cela me convient.', time: '18:36'),
    ],
  ),
  ChatThread(
    id: 't-3', sellerId: 's-3', listingId: 2, name: 'Pixel Studio', avatar: 'PS',
    contextLabel: 'Infographe & designer logo',
    contextImage: 'https://images.unsplash.com/photo-1558655146-d09347e92766?q=80&w=200&auto=format&fit=crop',
    phone: '+237 699 771 120', unread: 1, lastTime: '16:08',
    messages: [
      const ChatMessage(id: 'm-6', author: 'other', text: 'Je peux livrer le logo avant vendredi.', time: '16:08'),
    ],
  ),
];

// ── Reviews ────────────────────────────────────────────────────
final List<Review> reviews = [
  const Review(id: 'r-1', targetId: 's-1', author: 'Alice M.', rating: 5, text: 'Livraison rapide, produit conforme. Je recommande!', date: 'Il y a 2 jours'),
  const Review(id: 'r-2', targetId: 's-1', author: 'Paul K.', rating: 5, text: 'Super vendeur, très réactif et honnête.', date: 'Il y a 1 semaine'),
  const Review(id: 'r-3', targetId: 's-2', author: 'Chloé B.', rating: 4, text: 'Visite organisée rapidement. Studio propre et conforme.', date: 'Il y a 3 jours'),
  const Review(id: 'r-4', targetId: 's-3', author: 'Marc T.', rating: 5, text: 'Travail exceptionnel, logo professionnel et livré à temps.', date: 'Hier'),
  const Review(id: 'r-5', targetId: 'sh-1', author: 'Sophie A.', rating: 5, text: 'Boutique sérieuse, produits de qualité et service impeccable.', date: 'Il y a 4 jours'),
  const Review(id: 'r-6', targetId: 'sh-1', author: 'Didier F.', rating: 4, text: 'Bon rapport qualité/prix. Livraison rapide.', date: 'Il y a 1 semaine'),
];

// ── Premium plans ──────────────────────────────────────────────
final List<PremiumPlan> premiumPlans = [
  const PremiumPlan(
    id: 'p-1', name: 'Solo', price: '5 000', period: '/ mois',
    features: ['30 publications actives', 'Boost 3x / mois', 'Badge vérifié', 'Statistiques avancées', 'Support prioritaire'],
  ),
  const PremiumPlan(
    id: 'p-2', name: 'Business', price: '15 000', period: '/ mois', popular: true,
    features: ['Publications illimitées', 'Boutique certifiable', 'Boost 15x / mois', 'Badge Vérifié Business', 'Statistiques & export', 'Support 24/7', 'Mise en avant hebdo'],
  ),
  const PremiumPlan(
    id: 'p-3', name: 'Agence', price: '35 000', period: '/ mois',
    features: ['Tout Business inclus', 'Multi-comptes (5 agents)', 'CRM intégré basique', 'API d\'export données', 'Manager dédié'],
  ),
];
