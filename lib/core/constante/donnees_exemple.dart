import 'package:flutter/material.dart';

/// Données d'exemple (sans backend) : catégories, médecins, RDV, conseils santé.

@immutable
class Category {
  const Category({
    required this.id,
    required this.label,
    required this.icon,
    required this.imageUrl,
  });

  final String id;
  final String label;
  final IconData icon;
  final String imageUrl;
}

@immutable
class Doctor {
  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.categoryId,
    required this.rating,
    required this.distanceKm,
    required this.photoUrl,
    required this.bio,
    required this.hospital,
  });

  final String id;
  final String name;
  final String specialty;
  final String categoryId;
  final double rating;
  final double distanceKm;
  final String photoUrl;
  final String hospital;
  final String bio;
}

@immutable
class Appointment {
  const Appointment({
    required this.id,
    required this.doctor,
    required this.start,
    required this.location,
    required this.type,
    required this.status,
  });

  final String id;
  final Doctor doctor;
  final DateTime start;
  final String location;
  final String type; // Présentiel / Téléconsultation
  final String status; // Confirmé / En attente / Terminé
}

@immutable
class HealthTip {
  const HealthTip({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.bullets,
    required this.note,
  });

  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final List<String> bullets;
  final String note;
}

/// Contient toutes les données d'exemple (catégories, médecins, rendez-vous, conseils).
class DonneesExemple {
  DonneesExemple._();

  static const categories = <Category>[
    Category(
      id: 'cat_general',
      label: 'Généraliste',
      icon: Icons.medical_services_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1584515933487-779824d29309?auto=format&fit=crop&w=900&q=60',
    ),
    Category(
      id: 'cat_cardio',
      label: 'Cardiologie',
      icon: Icons.favorite_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1579154204601-01588f351e67?auto=format&fit=crop&w=900&q=60',
    ),
    Category(
      id: 'cat_derma',
      label: 'Dermato',
      icon: Icons.spa_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1551601651-2a8555f1a136?auto=format&fit=crop&w=900&q=60',
    ),
    Category(
      id: 'cat_pedia',
      label: 'Pédiatrie',
      icon: Icons.child_care_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1580281657527-47f249e8f2ab?auto=format&fit=crop&w=900&q=60',
    ),
    Category(
      id: 'cat_dent',
      label: 'Dentiste',
      icon: Icons.medical_information_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1588776814546-1ffcf47267a5?auto=format&fit=crop&w=900&q=60',
    ),
    Category(
      id: 'cat_ophtalmo',
      label: 'Ophtalmo',
      icon: Icons.visibility_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1582719478175-2ff6eafcc79b?auto=format&fit=crop&w=900&q=60',
    ),
    Category(
      id: 'cat_ortho',
      label: 'Orthopédie',
      icon: Icons.accessibility_new_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1580281780460-82d277b0e3f8?auto=format&fit=crop&w=900&q=60',
    ),
    Category(
      id: 'cat_psy',
      label: 'Psychologie',
      icon: Icons.psychology_alt_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1526256262350-7da7584cf5eb?auto=format&fit=crop&w=900&q=60',
    ),
    Category(
      id: 'cat_nutri',
      label: 'Nutrition',
      icon: Icons.restaurant_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=900&q=60',
    ),
  ];

  static final doctors = <Doctor>[
    const Doctor(
      id: 'd1',
      name: 'Dr. Inès Ben Salah',
      specialty: 'Cardiologie',
      categoryId: 'cat_cardio',
      rating: 4.8,
      distanceKm: 1.2,
      hospital: 'Clinique El Amal',
      photoUrl:
          'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?auto=format&fit=crop&w=900&q=60',
      bio:
          'Spécialiste en prévention cardiovasculaire. Consultations claires, plan de suivi simple et efficace.',
    ),
    const Doctor(
      id: 'd2',
      name: 'Dr. Mehdi Trabelsi',
      specialty: 'Médecine générale',
      categoryId: 'cat_general',
      rating: 4.6,
      distanceKm: 2.4,
      hospital: 'Centre Médical Horizon',
      photoUrl:
          'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=900&q=60',
      bio:
          'Suivi adulte/enfant, certificats et prévention. Disponible en téléconsultation certains jours.',
    ),
    const Doctor(
      id: 'd3',
      name: 'Dr. Sarah Khelifi',
      specialty: 'Dermatologie',
      categoryId: 'cat_derma',
      rating: 4.9,
      distanceKm: 3.1,
      hospital: 'Polyclinique Azur',
      photoUrl:
          'https://images.unsplash.com/photo-1585842378054-ee2e52f94ba2?auto=format&fit=crop&w=900&q=60',
      bio:
          'Acné, eczéma, dépistage. Approche douce et traitements adaptés au rythme de vie.',
    ),
    const Doctor(
      id: 'd4',
      name: 'Dr. Youssef Gharbi',
      specialty: 'Pédiatrie',
      categoryId: 'cat_pedia',
      rating: 4.7,
      distanceKm: 4.3,
      hospital: 'Clinique Maternité Nova',
      photoUrl:
          'https://images.unsplash.com/photo-1607746882042-944635dfe10e?auto=format&fit=crop&w=900&q=60',
      bio: 'Suivi nourrisson/enfant, vaccinations et prévention. Approche rassurante pour les parents.',
    ),
    const Doctor(
      id: 'd5',
      name: 'Dr. Amina Cherif',
      specialty: 'Dentisterie',
      categoryId: 'cat_dent',
      rating: 4.7,
      distanceKm: 2.1,
      hospital: 'Cabinet Dentaire SmileCare',
      photoUrl:
          'https://images.unsplash.com/photo-1551601651-2a8555f1a136?auto=format&fit=crop&w=900&q=60',
      bio: 'Soins conservateurs, esthétique et urgences dentaires. Explications simples, plan de traitement clair.',
    ),
    const Doctor(
      id: 'd6',
      name: 'Dr. Hichem Mansouri',
      specialty: 'Ophtalmologie',
      categoryId: 'cat_ophtalmo',
      rating: 4.6,
      distanceKm: 5.0,
      hospital: 'Centre Vision Plus',
      photoUrl:
          'https://images.unsplash.com/photo-1594824476967-48c8b964273f?auto=format&fit=crop&w=900&q=60',
      bio: "Contrôle de la vision, lunettes/lentilles et dépistage. Suivi rapide et précis.",
    ),
    const Doctor(
      id: 'd7',
      name: 'Dr. Lina Saidi',
      specialty: 'Nutrition',
      categoryId: 'cat_nutri',
      rating: 4.8,
      distanceKm: 1.8,
      hospital: 'Cabinet NutriBalance',
      photoUrl:
          'https://images.unsplash.com/photo-1544717305-2782549b5136?auto=format&fit=crop&w=900&q=60',
      bio: 'Perte/prise de poids, diabète et équilibre alimentaire. Programmes réalistes et personnalisés.',
    ),
    const Doctor(
      id: 'd8',
      name: 'Dr. Karim Jouini',
      specialty: 'Orthopédie',
      categoryId: 'cat_ortho',
      rating: 4.5,
      distanceKm: 3.7,
      hospital: 'Clinique OrthoSport',
      photoUrl:
          'https://images.unsplash.com/photo-1582750433449-648ed127bb54?auto=format&fit=crop&w=900&q=60',
      bio: 'Douleurs articulaires, traumatologie et rééducation. Objectif: reprise rapide et sûre.',
    ),
    const Doctor(
      id: 'd9',
      name: 'Dr. Nour El Fekih',
      specialty: 'Psychologie',
      categoryId: 'cat_psy',
      rating: 4.9,
      distanceKm: 2.9,
      hospital: 'Centre Bien-Être',
      photoUrl:
          'https://images.unsplash.com/photo-1548142813-c348350df52b?auto=format&fit=crop&w=900&q=60',
      bio: 'Stress, anxiété, accompagnement. Séances structurées et outils pratiques au quotidien.',
    ),
  ];

  static Category categorieParId(String id) =>
      categories.firstWhere((c) => c.id == id);

  static const tips = <HealthTip>[
    HealthTip(
      id: 't_hydration',
      title: 'Hydratation',
      subtitle: '6–8 verres/jour • énergie & concentration',
      imageUrl:
          'https://images.unsplash.com/photo-1528823872057-9c018a7a7553?auto=format&fit=crop&w=900&q=60',
      bullets: [
        'Boire un verre au réveil et à chaque repas.',
        'Garder une bouteille visible au bureau.',
        'Limiter les boissons sucrées; préférer eau, infusion.',
      ],
      note: "Astuce: augmentez l'eau si chaleur, sport ou fièvre.",
    ),
    HealthTip(
      id: 't_sleep',
      title: 'Sommeil',
      subtitle: 'Routine 7–8h • récupération',
      imageUrl:
          'https://images.unsplash.com/photo-1511295742362-92c96b1cf484?auto=format&fit=crop&w=900&q=60',
      bullets: [
        'Heure de coucher régulière (même week-end).',
        'Écrans off 30 min avant dormir.',
        'Chambre fraîche et sombre.',
      ],
      note: 'Si insomnie persistante, consultez un professionnel.',
    ),
    HealthTip(
      id: 't_walk',
      title: 'Bouger un peu',
      subtitle: '20–30 min • cœur & moral',
      imageUrl:
          'https://images.unsplash.com/photo-1526402460106-9fdbf3b2d8a1?auto=format&fit=crop&w=900&q=60',
      bullets: [
        'Marche rapide après le repas.',
        'Prendre les escaliers quand possible.',
        'Mini-pause étirements toutes les 60 min.',
      ],
      note: "Commencez petit, la régularité est plus importante que l'intensité.",
    ),
    HealthTip(
      id: 't_food',
      title: 'Assiette équilibrée',
      subtitle: 'Protéines + légumes + féculents',
      imageUrl:
          'https://images.unsplash.com/photo-1543339308-43e59d6b73a6?auto=format&fit=crop&w=900&q=60',
      bullets: [
        '1/2 assiette légumes, 1/4 protéines, 1/4 féculents.',
        'Privilégier aliments peu transformés.',
        'Collation simple: fruit + yaourt/noléagineux.',
      ],
      note: 'Objectif: simple et durable, pas parfait.',
    ),
  ];

  static List<Appointment> rendezVous() {
    final now = DateTime.now();
    final d1 = doctors[0];
    final d2 = doctors[1];
    return [
      Appointment(
        id: 'a1',
        doctor: d1,
        start: DateTime(now.year, now.month, now.day, 10, 30)
            .add(const Duration(days: 1)),
        location: d1.hospital,
        type: 'Présentiel',
        status: 'Confirmé',
      ),
      Appointment(
        id: 'a2',
        doctor: d2,
        start: DateTime(now.year, now.month, now.day, 18, 00)
            .add(const Duration(days: 4)),
        location: 'Téléconsultation',
        type: 'Téléconsultation',
        status: 'En attente',
      ),
    ];
  }
}

