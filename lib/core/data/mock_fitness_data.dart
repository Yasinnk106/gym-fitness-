import 'package:flutter/material.dart';

import '../../app/theme.dart';
import 'app_assets.dart';
import '../models/app_models.dart';

const membershipPlans = [
  MembershipPlan(
    id: 'ignite',
    name: 'Ignite Monthly',
    gymName: 'Pulse House',
    billing: 'Monthly',
    priceLabel: '₹1,799',
    badge: 'Most Flexible',
    perks: ['Unlimited floor access', '1 body scan', '2 guest passes'],
    accentColor: AppColors.accent,
  ),
  MembershipPlan(
    id: 'momentum',
    name: 'Momentum Quarter',
    gymName: 'Forge Studio',
    billing: 'Quarterly',
    priceLabel: '₹4,999',
    badge: 'Best Value',
    perks: ['Premium classes', '2 trainer reviews', 'Recovery lounge'],
    accentColor: AppColors.emerald,
    isPopular: true,
  ),
  MembershipPlan(
    id: 'elite',
    name: 'Elite Annual',
    gymName: 'Apex Athletic Club',
    billing: 'Annual',
    priceLabel: '₹17,999',
    badge: 'All Access',
    perks: ['Open gym + classes', 'Nutrition lab', 'Priority equipment'],
    accentColor: AppColors.gold,
  ),
];

const classSessions = [
  ClassSession(
    id: 'hiit-1',
    title: 'Sculpt HIIT',
    studio: 'Studio 02',
    coach: 'Mira Khanna',
    timeLabel: '6:30 AM',
    durationLabel: '45 min',
    intensity: 'High',
    spotsLeft: 4,
    tags: ['Fat burn', 'Full body'],
    supportsGroups: true,
  ),
  ClassSession(
    id: 'yoga-1',
    title: 'Mobility Flow',
    studio: 'Recovery Deck',
    coach: 'Aarav Nair',
    timeLabel: '8:00 AM',
    durationLabel: '50 min',
    intensity: 'Low',
    spotsLeft: 9,
    tags: ['Flexibility', 'Recovery'],
    supportsGroups: false,
  ),
  ClassSession(
    id: 'box-1',
    title: 'Conditioning Boxing',
    studio: 'Combat Arena',
    coach: 'Ishita Rao',
    timeLabel: '6:15 PM',
    durationLabel: '60 min',
    intensity: 'High',
    spotsLeft: 2,
    tags: ['Cardio', 'Technique'],
    supportsGroups: true,
  ),
];

const trainerProfiles = [
  TrainerProfile(
    id: 'trainer-1',
    name: 'Mira Khanna',
    specialty: 'Body recomposition',
    experienceLabel: '8 years',
    priceLabel: '₹1,500 / session',
    focus: 'Strength and conditioning',
    rating: 4.9,
    slots: ['7:30 AM', '12:30 PM', '6:45 PM'],
  ),
  TrainerProfile(
    id: 'trainer-2',
    name: 'Kabir Anand',
    specialty: 'Athletic performance',
    experienceLabel: '10 years',
    priceLabel: '₹1,900 / session',
    focus: 'Speed, mobility, rehab',
    rating: 4.8,
    slots: ['9:00 AM', '3:00 PM', '8:00 PM'],
  ),
  TrainerProfile(
    id: 'trainer-3',
    name: 'Sara D\'Souza',
    specialty: 'Women\'s fitness',
    experienceLabel: '6 years',
    priceLabel: '₹1,400 / session',
    focus: 'Pilates, posture, endurance',
    rating: 4.7,
    slots: ['6:00 AM', '5:30 PM', '7:15 PM'],
  ),
];

const workoutStreams = [
  WorkoutStream(
    id: 'stream-1',
    title: 'Live Sweat Circuit',
    coach: 'Coach Rey',
    formatLabel: 'Live class',
    level: 'Intermediate',
    durationLabel: '35 min',
    accentColor: AppColors.accent,
    isLive: true,
  ),
  WorkoutStream(
    id: 'stream-2',
    title: 'Recovery Mobility Reset',
    coach: 'Coach Elle',
    formatLabel: 'Recorded',
    level: 'All levels',
    durationLabel: '20 min',
    accentColor: AppColors.mint,
  ),
  WorkoutStream(
    id: 'stream-3',
    title: 'Arena VR Combat',
    coach: 'Coach Neo',
    formatLabel: 'VR immersive',
    level: 'Advanced',
    durationLabel: '18 min',
    accentColor: AppColors.emerald,
    isImmersive: true,
  ),
];

const nutritionMeals = [
  NutritionMeal(
    title: 'Protein oat bowl',
    timeLabel: 'Breakfast',
    calories: 410,
    protein: 28,
    carbs: 42,
    fat: 12,
  ),
  NutritionMeal(
    title: 'Chicken grain plate',
    timeLabel: 'Lunch',
    calories: 620,
    protein: 44,
    carbs: 51,
    fat: 18,
  ),
  NutritionMeal(
    title: 'Salmon recovery dinner',
    timeLabel: 'Dinner',
    calories: 540,
    protein: 39,
    carbs: 26,
    fat: 22,
  ),
];

const equipmentInventory = [
  EquipmentItem(
    id: 'equip-1',
    name: 'VersaLift Belt',
    category: 'Rental gear',
    priceLabel: '₹199',
    depositLabel: '₹500 deposit',
    availableUnits: 6,
    pickupWindow: 'Pickup until 9:00 PM',
  ),
  EquipmentItem(
    id: 'equip-2',
    name: 'Power Pods',
    category: 'Recovery boots',
    priceLabel: '₹399',
    depositLabel: '₹0 deposit',
    availableUnits: 3,
    pickupWindow: 'Pickup after 5:00 PM',
  ),
  EquipmentItem(
    id: 'smart-1',
    name: 'Smart Tread Pod 04',
    category: 'Connected cardio',
    priceLabel: '₹249',
    depositLabel: 'Linked to member access',
    availableUnits: 1,
    pickupWindow: 'Reserve a 30 min slot',
    isSmart: true,
  ),
  EquipmentItem(
    id: 'smart-2',
    name: 'Row Station 02',
    category: 'Connected endurance',
    priceLabel: '₹149',
    depositLabel: 'Linked to member access',
    availableUnits: 2,
    pickupWindow: 'Reserve a 20 min slot',
    isSmart: true,
  ),
];

const challengeBoard = [
  ChallengeItem(
    id: 'challenge-1',
    name: '21 Day Core Reset',
    durationLabel: '3 weeks',
    reward: 'Win a recovery kit',
    participants: 680,
    progress: 0.64,
  ),
  ChallengeItem(
    id: 'challenge-2',
    name: '10K Steps Sprint',
    durationLabel: '7 days',
    reward: 'Unlock class credits',
    participants: 1240,
    progress: 0.42,
  ),
  ChallengeItem(
    id: 'challenge-3',
    name: 'Corporate Burn League',
    durationLabel: 'Monthly',
    reward: 'Team wellness leaderboard',
    participants: 360,
    progress: 0.71,
    isCorporate: true,
  ),
];

const friendActivities = [
  FriendActivity(
    id: 'friend-1',
    name: 'Rhea',
    detail: 'completed the Sculpt HIIT challenge',
    timeLabel: '12 min ago',
  ),
  FriendActivity(
    id: 'friend-2',
    name: 'Dev',
    detail: 'booked a 7:30 PM boxing class',
    timeLabel: '28 min ago',
  ),
  FriendActivity(
    id: 'friend-3',
    name: 'Team Zenith',
    detail: 'moved into 2nd place in the corporate league',
    timeLabel: '1 hr ago',
  ),
];

const capacityForecast = [
  CapacitySlot(timeLabel: '6 AM', occupancyPercent: 82, statusLabel: 'Peak'),
  CapacitySlot(
    timeLabel: '11 AM',
    occupancyPercent: 36,
    statusLabel: 'Best time',
  ),
  CapacitySlot(timeLabel: '5 PM', occupancyPercent: 91, statusLabel: 'Busy'),
  CapacitySlot(
    timeLabel: '8 PM',
    occupancyPercent: 54,
    statusLabel: 'Balanced',
  ),
];

const injuryInsights = [
  InjuryInsight(
    area: 'Left shoulder',
    risk: RiskLevel.moderate,
    recommendation: 'Reduce overhead pressing volume for 48 hours.',
  ),
  InjuryInsight(
    area: 'Lower back',
    risk: RiskLevel.low,
    recommendation: 'Add core bracing drills before heavy sets.',
  ),
  InjuryInsight(
    area: 'Hamstrings',
    risk: RiskLevel.high,
    recommendation: 'Swap sprint intervals for bike work today.',
  ),
];

const trackerSources = [
  IntegrationSource(
    id: 'health-connect',
    title: 'Health Connect',
    subtitle: 'Steps, workouts, and calorie sync',
    icon: Icons.favorite_rounded,
    accentColor: AppColors.accent,
  ),
  IntegrationSource(
    id: 'apple-health',
    title: 'Apple Health',
    subtitle: 'Daily energy, heart rate, and training load',
    icon: Icons.monitor_heart_rounded,
    accentColor: AppColors.emerald,
  ),
  IntegrationSource(
    id: 'garmin',
    title: 'Garmin',
    subtitle: 'Recovery, VO2 max, and sleep score',
    icon: Icons.route_rounded,
    accentColor: AppColors.gold,
  ),
];

const biometricSources = [
  IntegrationSource(
    id: 'whoop',
    title: 'Whoop',
    subtitle: 'Recovery score and strain trends',
    icon: Icons.bloodtype_rounded,
    accentColor: AppColors.emerald,
  ),
  IntegrationSource(
    id: 'oura',
    title: 'Oura',
    subtitle: 'Sleep readiness and HRV',
    icon: Icons.nightlight_round,
    accentColor: AppColors.gold,
  ),
  IntegrationSource(
    id: 'body-scan',
    title: 'Body Scan Pod',
    subtitle: 'Composition and hydration trends',
    icon: Icons.accessibility_new_rounded,
    accentColor: AppColors.accent,
  ),
];

const corporateProgram = CorporateProgram(
  title: 'Corporate wellness program',
  company: 'Northstar Labs',
  completionLabel: '72% team participation',
  benefit: 'Monthly wellness stipend + challenge rewards',
  activeMembers: 148,
);

const nearbyGyms = [
  GymVenue(
    id: 'gym-1',
    name: 'Forge House',
    location: 'Bandra West',
    distanceLabel: '1.2 km',
    rating: 4.9,
    capacityPercent: 54,
    capacityLabel: 'Comfortable right now',
    sessionPriceLabel: '₹399 drop-in',
    membershipPriceLabel: '₹1,999 / month',
    availabilitySlots: ['7:00 AM', '1:30 PM', '8:15 PM'],
    highlight: 'Recovery room + smart racks',
    accentColor: AppColors.accent,
  ),
  GymVenue(
    id: 'gym-2',
    name: 'Pulse District',
    location: 'Lower Parel',
    distanceLabel: '2.7 km',
    rating: 4.8,
    capacityPercent: 82,
    capacityLabel: 'Rush hour building',
    sessionPriceLabel: '₹499 premium entry',
    membershipPriceLabel: '₹4,900 / quarter',
    availabilitySlots: ['10:00 AM', '12:00 PM', '9:00 PM'],
    highlight: 'Combat studio + ice bath',
    accentColor: AppColors.emerald,
  ),
  GymVenue(
    id: 'gym-3',
    name: 'Aero Strength Lab',
    location: 'Powai',
    distanceLabel: '4.1 km',
    rating: 4.7,
    capacityPercent: 38,
    capacityLabel: 'Low crowd window',
    sessionPriceLabel: '₹299 session',
    membershipPriceLabel: '₹17,500 / year',
    availabilitySlots: ['6:30 AM', '3:15 PM', '7:45 PM'],
    highlight: 'Sprint turf + performance lab',
    accentColor: AppColors.mint,
  ),
];

const exerciseClips = [
  ExerciseClip(
    id: 'clip-1',
    title: 'Explosive lower body complex',
    durationLabel: '12 min',
    focus: 'Strength',
    coach: 'Coach Rey',
    level: 'Intermediate',
    accentColor: AppColors.accent,
  ),
  ExerciseClip(
    id: 'clip-2',
    title: 'Recovery mobility flow',
    durationLabel: '08 min',
    focus: 'Mobility',
    coach: 'Coach Elle',
    level: 'All levels',
    accentColor: AppColors.emerald,
  ),
  ExerciseClip(
    id: 'clip-3',
    title: 'Core stamina burner',
    durationLabel: '15 min',
    focus: 'Conditioning',
    coach: 'Coach Kai',
    level: 'Advanced',
    accentColor: AppColors.gold,
  ),
];

const leaderboard = [
  LeaderboardEntry(
    rank: 1,
    name: 'Rhea',
    scoreLabel: '18,240 pts',
    streakLabel: '14 day streak',
    accentColor: AppColors.accent,
  ),
  LeaderboardEntry(
    rank: 2,
    name: 'Aarav',
    scoreLabel: '17,890 pts',
    streakLabel: '12 day streak',
    accentColor: AppColors.emerald,
  ),
  LeaderboardEntry(
    rank: 3,
    name: 'Dev',
    scoreLabel: '16,430 pts',
    streakLabel: '11 day streak',
    accentColor: AppColors.mint,
  ),
];

const communityFeed = [
  CommunityPost(
    id: 'post-1',
    author: 'Rhea',
    headline: 'Closed all rings before sunrise',
    detail: 'Knocked out a 5:45 AM HIIT block and hit a new calorie peak.',
    statLabel: '128 likes',
  ),
  CommunityPost(
    id: 'post-2',
    author: 'Team Zenith',
    headline: 'Corporate league moved into 2nd',
    detail: 'Northstar Labs added 240,000 collective steps this week.',
    statLabel: '42 comments',
  ),
  CommunityPost(
    id: 'post-3',
    author: 'Mira Khanna',
    headline: 'Trainer tip of the day',
    detail: 'If recovery dips, trim volume before you trim intensity.',
    statLabel: 'Saved 310 times',
  ),
];

const weeklyWeightTrend = [82.2, 81.8, 81.6, 81.1, 80.9, 80.7, 80.5];
const weeklyCaloriesTrend = [340.0, 520.0, 470.0, 680.0, 640.0, 720.0, 610.0];
const weeklyStrengthTrend = [62.0, 68.0, 66.0, 72.0, 78.0, 81.0, 84.0];
const weeklyTrendLabels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

final workoutPlans = <String, List<WorkoutBlock>>{
  'Lean Muscle': const [
    WorkoutBlock(
      title: 'Incline dumbbell press',
      focus: 'Upper push',
      reps: '4 x 10',
      equipment: 'Dumbbells',
    ),
    WorkoutBlock(
      title: 'Cable row',
      focus: 'Upper pull',
      reps: '4 x 12',
      equipment: 'Cable station',
    ),
    WorkoutBlock(
      title: 'Walking lunges',
      focus: 'Lower body',
      reps: '3 x 14',
      equipment: 'Bodyweight',
    ),
  ],
  'Endurance': const [
    WorkoutBlock(
      title: 'Row intervals',
      focus: 'Cardio engine',
      reps: '8 x 250m',
      equipment: 'Rower',
    ),
    WorkoutBlock(
      title: 'Tempo bike ride',
      focus: 'Threshold',
      reps: '20 min',
      equipment: 'Spin bike',
    ),
    WorkoutBlock(
      title: 'Kettlebell complex',
      focus: 'Conditioning',
      reps: '5 rounds',
      equipment: 'Kettlebell',
    ),
  ],
  'Mobility': const [
    WorkoutBlock(
      title: 'Thoracic opener flow',
      focus: 'Upper body mobility',
      reps: '3 rounds',
      equipment: 'Mat',
    ),
    WorkoutBlock(
      title: '90/90 hip transitions',
      focus: 'Hip mobility',
      reps: '2 x 90 sec',
      equipment: 'Bodyweight',
    ),
    WorkoutBlock(
      title: 'Breath-led squat holds',
      focus: 'Ankle and hip range',
      reps: '4 x 45 sec',
      equipment: 'Support rail',
    ),
  ],
  'Strength': const [
    WorkoutBlock(
      title: 'Trap bar deadlift',
      focus: 'Posterior chain',
      reps: '5 x 5',
      equipment: 'Trap bar',
    ),
    WorkoutBlock(
      title: 'Front squat',
      focus: 'Lower body force',
      reps: '4 x 6',
      equipment: 'Barbell',
    ),
    WorkoutBlock(
      title: 'Weighted pull-up',
      focus: 'Upper pull',
      reps: '5 x 4',
      equipment: 'Pull-up rack',
    ),
  ],
};

const workoutSplitDays = [
  WorkoutSplitDay(
    id: 'split-push',
    dayLabel: 'Mon',
    title: 'Push Power',
    focus: 'Chest, shoulders, triceps',
    durationLabel: '70 min',
    intensityLabel: 'High output',
    accentColor: AppColors.accent,
    blocks: [
      WorkoutBlock(
        title: 'Barbell bench press',
        focus: 'Primary strength',
        reps: '5 x 5',
        equipment: 'Barbell',
      ),
      WorkoutBlock(
        title: 'Incline dumbbell press',
        focus: 'Hypertrophy',
        reps: '4 x 10',
        equipment: 'Dumbbells',
      ),
      WorkoutBlock(
        title: 'Cable lateral raise',
        focus: 'Shoulder finisher',
        reps: '3 x 15',
        equipment: 'Cable station',
      ),
    ],
  ),
  WorkoutSplitDay(
    id: 'split-pull',
    dayLabel: 'Tue',
    title: 'Pull Build',
    focus: 'Back, biceps, grip',
    durationLabel: '65 min',
    intensityLabel: 'Progressive load',
    accentColor: AppColors.emerald,
    blocks: [
      WorkoutBlock(
        title: 'Weighted pull-up',
        focus: 'Vertical pull',
        reps: '5 x 4',
        equipment: 'Pull-up rack',
      ),
      WorkoutBlock(
        title: 'Chest supported row',
        focus: 'Mid-back density',
        reps: '4 x 10',
        equipment: 'Machine row',
      ),
      WorkoutBlock(
        title: 'Hammer curl ladder',
        focus: 'Arm finish',
        reps: '3 rounds',
        equipment: 'Dumbbells',
      ),
    ],
  ),
  WorkoutSplitDay(
    id: 'split-legs',
    dayLabel: 'Wed',
    title: 'Leg Drive',
    focus: 'Quads, glutes, posterior chain',
    durationLabel: '75 min',
    intensityLabel: 'Heavy lower body',
    accentColor: AppColors.gold,
    blocks: [
      WorkoutBlock(
        title: 'Front squat',
        focus: 'Strength',
        reps: '5 x 5',
        equipment: 'Barbell',
      ),
      WorkoutBlock(
        title: 'Romanian deadlift',
        focus: 'Hamstring load',
        reps: '4 x 8',
        equipment: 'Barbell',
      ),
      WorkoutBlock(
        title: 'Walking lunges',
        focus: 'Volume finisher',
        reps: '3 x 20 steps',
        equipment: 'Dumbbells',
      ),
    ],
  ),
  WorkoutSplitDay(
    id: 'split-recovery',
    dayLabel: 'Thu',
    title: 'Recovery Reset',
    focus: 'Mobility, zone 2, tissue care',
    durationLabel: '40 min',
    intensityLabel: 'Recovery',
    accentColor: AppColors.mint,
    isRecovery: true,
    blocks: [
      WorkoutBlock(
        title: 'Bike flush',
        focus: 'Zone 2 cardio',
        reps: '20 min',
        equipment: 'Spin bike',
      ),
      WorkoutBlock(
        title: 'Thoracic mobility flow',
        focus: 'Upper body range',
        reps: '3 rounds',
        equipment: 'Mat',
      ),
      WorkoutBlock(
        title: 'Breath-led stretch',
        focus: 'Recovery downshift',
        reps: '8 min',
        equipment: 'Bodyweight',
      ),
    ],
  ),
  WorkoutSplitDay(
    id: 'split-full',
    dayLabel: 'Fri',
    title: 'Athletic Full Body',
    focus: 'Power, conditioning, core',
    durationLabel: '60 min',
    intensityLabel: 'Explosive finish',
    accentColor: AppColors.accent,
    blocks: [
      WorkoutBlock(
        title: 'Trap bar deadlift',
        focus: 'Explosive hinge',
        reps: '5 x 3',
        equipment: 'Trap bar',
      ),
      WorkoutBlock(
        title: 'Sled push intervals',
        focus: 'Conditioning',
        reps: '6 rounds',
        equipment: 'Sled',
      ),
      WorkoutBlock(
        title: 'Core circuit',
        focus: 'Anti-rotation',
        reps: '3 rounds',
        equipment: 'Cable station',
      ),
    ],
  ),
];

const dietPlans = [
  DietPlan(
    id: 'diet-cut',
    title: 'Lean Cut',
    goalLabel: 'Fat loss with high satiety',
    caloriesLabel: '2,050 kcal',
    macroLabel: '165P • 185C • 68F',
    accentColor: AppColors.accent,
    highlights: [
      'High-protein first meal',
      'Lower-carb late evening',
      '2.8L hydration target',
    ],
    meals: [
      NutritionMeal(
        title: 'Greek yogurt berry bowl',
        timeLabel: '7:30 AM',
        calories: 360,
        protein: 32,
        carbs: 34,
        fat: 9,
      ),
      NutritionMeal(
        title: 'Chicken quinoa salad',
        timeLabel: '1:00 PM',
        calories: 540,
        protein: 46,
        carbs: 41,
        fat: 18,
      ),
      NutritionMeal(
        title: 'Salmon greens plate',
        timeLabel: '8:00 PM',
        calories: 520,
        protein: 40,
        carbs: 22,
        fat: 24,
      ),
    ],
  ),
  DietPlan(
    id: 'diet-performance',
    title: 'Performance Fuel',
    goalLabel: 'High training output and recovery',
    caloriesLabel: '2,580 kcal',
    macroLabel: '185P • 280C • 70F',
    accentColor: AppColors.gold,
    highlights: [
      'Intra-day carb distribution',
      'Electrolytes around intense sessions',
      '3.2L hydration target',
    ],
    meals: [
      NutritionMeal(
        title: 'Egg scramble sourdough plate',
        timeLabel: '7:00 AM',
        calories: 510,
        protein: 38,
        carbs: 44,
        fat: 18,
      ),
      NutritionMeal(
        title: 'Steak potato recovery meal',
        timeLabel: '2:00 PM',
        calories: 720,
        protein: 52,
        carbs: 68,
        fat: 22,
      ),
      NutritionMeal(
        title: 'Rice salmon recovery bowl',
        timeLabel: '8:30 PM',
        calories: 640,
        protein: 46,
        carbs: 58,
        fat: 18,
      ),
    ],
  ),
];

const progressPhotoGallery = [
  AppAssets.onboardingStrength,
  AppAssets.authHero,
  AppAssets.profileCover,
  AppAssets.workoutFeature,
  AppAssets.workoutMedia,
  AppAssets.trainerSession,
  AppAssets.homeHero,
  AppAssets.onboardingRunner,
];

GymAppState createInitialAppState() {
  return GymAppState(
    hasSeenOnboarding: false,
    isSignedIn: false,
    profileName: 'Ali Sherazi',
    profileHandle: '@alisherazi',
    selectedWorkoutSplitId: 'split-push',
    selectedDietPlanId: 'diet-cut',
    activeMembership: membershipPlans[1],
    bookedGymSessions: const {},
    bookedClassIds: {'hiit-1'},
    waitlistedClassIds: {'box-1'},
    trainerBookings: {'trainer-1': '12:30 PM'},
    joinedWorkoutIds: {'stream-2'},
    connectedTrackers: {'health-connect'},
    connectedBiometrics: {'body-scan'},
    progressPhotos: const [
      ProgressPhotoEntry(
        id: 'photo-1',
        title: 'Week 10 Cut',
        dateLabel: '18 Mar',
        note: 'Waist down 2.1 cm',
        imagePath: AppAssets.onboardingStrength,
        accentColor: AppColors.accent,
      ),
      ProgressPhotoEntry(
        id: 'photo-2',
        title: 'Week 08 Check-in',
        dateLabel: '04 Mar',
        note: 'Shoulders noticeably fuller',
        imagePath: AppAssets.authHero,
        accentColor: AppColors.emerald,
      ),
      ProgressPhotoEntry(
        id: 'photo-3',
        title: 'Week 06 Rebuild',
        dateLabel: '22 Feb',
        note: 'Back definition returning',
        imagePath: AppAssets.profileCover,
        accentColor: AppColors.gold,
      ),
      ProgressPhotoEntry(
        id: 'photo-4',
        title: 'Week 04 Baseline',
        dateLabel: '08 Feb',
        note: 'Starting strength block',
        imagePath: AppAssets.workoutFeature,
        accentColor: AppColors.mint,
      ),
    ],
    workoutGoal: 'Lean Muscle',
    hydrationGlasses: 5,
    aiPlanUnlocked: true,
    personalizedNutritionEnabled: true,
    rentedEquipmentIds: {'equip-1'},
    bookedSmartEquipmentIds: {'smart-1'},
    joinedChallengeIds: {'challenge-1'},
    corporateWellnessActive: true,
    socialHighFives: 12,
    weeklyCheckIns: 4,
    caloriesBurned: 2840,
    recoveryScore: 86,
    groupBookingGuests: 3,
  );
}
