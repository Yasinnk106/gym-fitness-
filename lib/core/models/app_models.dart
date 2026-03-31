import 'package:flutter/material.dart';

enum RiskLevel { low, moderate, high }

class MembershipPlan {
  const MembershipPlan({
    required this.id,
    required this.name,
    required this.gymName,
    required this.billing,
    required this.priceLabel,
    required this.badge,
    required this.perks,
    required this.accentColor,
    this.isPopular = false,
  });

  final String id;
  final String name;
  final String gymName;
  final String billing;
  final String priceLabel;
  final String badge;
  final List<String> perks;
  final Color accentColor;
  final bool isPopular;
}

class ClassSession {
  const ClassSession({
    required this.id,
    required this.title,
    required this.studio,
    required this.coach,
    required this.timeLabel,
    required this.durationLabel,
    required this.intensity,
    required this.spotsLeft,
    required this.tags,
    this.supportsGroups = false,
  });

  final String id;
  final String title;
  final String studio;
  final String coach;
  final String timeLabel;
  final String durationLabel;
  final String intensity;
  final int spotsLeft;
  final List<String> tags;
  final bool supportsGroups;
}

class TrainerProfile {
  const TrainerProfile({
    required this.id,
    required this.name,
    required this.specialty,
    required this.experienceLabel,
    required this.priceLabel,
    required this.focus,
    required this.rating,
    required this.slots,
  });

  final String id;
  final String name;
  final String specialty;
  final String experienceLabel;
  final String priceLabel;
  final String focus;
  final double rating;
  final List<String> slots;
}

class WorkoutStream {
  const WorkoutStream({
    required this.id,
    required this.title,
    required this.coach,
    required this.formatLabel,
    required this.level,
    required this.durationLabel,
    required this.accentColor,
    this.isLive = false,
    this.isImmersive = false,
  });

  final String id;
  final String title;
  final String coach;
  final String formatLabel;
  final String level;
  final String durationLabel;
  final Color accentColor;
  final bool isLive;
  final bool isImmersive;
}

class NutritionMeal {
  const NutritionMeal({
    required this.title,
    required this.timeLabel,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  final String title;
  final String timeLabel;
  final int calories;
  final int protein;
  final int carbs;
  final int fat;
}

class WorkoutSplitDay {
  const WorkoutSplitDay({
    required this.id,
    required this.dayLabel,
    required this.title,
    required this.focus,
    required this.durationLabel,
    required this.intensityLabel,
    required this.accentColor,
    required this.blocks,
    this.isRecovery = false,
  });

  final String id;
  final String dayLabel;
  final String title;
  final String focus;
  final String durationLabel;
  final String intensityLabel;
  final Color accentColor;
  final List<WorkoutBlock> blocks;
  final bool isRecovery;
}

class DietPlan {
  const DietPlan({
    required this.id,
    required this.title,
    required this.goalLabel,
    required this.caloriesLabel,
    required this.macroLabel,
    required this.meals,
    required this.highlights,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String goalLabel;
  final String caloriesLabel;
  final String macroLabel;
  final List<NutritionMeal> meals;
  final List<String> highlights;
  final Color accentColor;
}

class ProgressPhotoEntry {
  const ProgressPhotoEntry({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.note,
    required this.imagePath,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String dateLabel;
  final String note;
  final String imagePath;
  final Color accentColor;
}

class EquipmentItem {
  const EquipmentItem({
    required this.id,
    required this.name,
    required this.category,
    required this.priceLabel,
    required this.depositLabel,
    required this.availableUnits,
    required this.pickupWindow,
    this.isSmart = false,
  });

  final String id;
  final String name;
  final String category;
  final String priceLabel;
  final String depositLabel;
  final int availableUnits;
  final String pickupWindow;
  final bool isSmart;
}

class ChallengeItem {
  const ChallengeItem({
    required this.id,
    required this.name,
    required this.durationLabel,
    required this.reward,
    required this.participants,
    required this.progress,
    this.isCorporate = false,
  });

  final String id;
  final String name;
  final String durationLabel;
  final String reward;
  final int participants;
  final double progress;
  final bool isCorporate;
}

class FriendActivity {
  const FriendActivity({
    required this.id,
    required this.name,
    required this.detail,
    required this.timeLabel,
  });

  final String id;
  final String name;
  final String detail;
  final String timeLabel;
}

class CapacitySlot {
  const CapacitySlot({
    required this.timeLabel,
    required this.occupancyPercent,
    required this.statusLabel,
  });

  final String timeLabel;
  final int occupancyPercent;
  final String statusLabel;
}

class InjuryInsight {
  const InjuryInsight({
    required this.area,
    required this.risk,
    required this.recommendation,
  });

  final String area;
  final RiskLevel risk;
  final String recommendation;
}

class WorkoutBlock {
  const WorkoutBlock({
    required this.title,
    required this.focus,
    required this.reps,
    required this.equipment,
  });

  final String title;
  final String focus;
  final String reps;
  final String equipment;
}

class CorporateProgram {
  const CorporateProgram({
    required this.title,
    required this.company,
    required this.completionLabel,
    required this.benefit,
    required this.activeMembers,
  });

  final String title;
  final String company;
  final String completionLabel;
  final String benefit;
  final int activeMembers;
}

class IntegrationSource {
  const IntegrationSource({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
}

class GymVenue {
  const GymVenue({
    required this.id,
    required this.name,
    required this.location,
    required this.distanceLabel,
    required this.rating,
    required this.capacityPercent,
    required this.capacityLabel,
    required this.sessionPriceLabel,
    required this.membershipPriceLabel,
    required this.availabilitySlots,
    required this.highlight,
    required this.accentColor,
  });

  final String id;
  final String name;
  final String location;
  final String distanceLabel;
  final double rating;
  final int capacityPercent;
  final String capacityLabel;
  final String sessionPriceLabel;
  final String membershipPriceLabel;
  final List<String> availabilitySlots;
  final String highlight;
  final Color accentColor;
}

class ExerciseClip {
  const ExerciseClip({
    required this.id,
    required this.title,
    required this.durationLabel,
    required this.focus,
    required this.coach,
    required this.level,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String durationLabel;
  final String focus;
  final String coach;
  final String level;
  final Color accentColor;
}

class LeaderboardEntry {
  const LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.scoreLabel,
    required this.streakLabel,
    required this.accentColor,
  });

  final int rank;
  final String name;
  final String scoreLabel;
  final String streakLabel;
  final Color accentColor;
}

class CommunityPost {
  const CommunityPost({
    required this.id,
    required this.author,
    required this.headline,
    required this.detail,
    required this.statLabel,
  });

  final String id;
  final String author;
  final String headline;
  final String detail;
  final String statLabel;
}

class GymAppState {
  const GymAppState({
    required this.hasSeenOnboarding,
    required this.isSignedIn,
    required this.profileName,
    required this.profileHandle,
    required this.selectedWorkoutSplitId,
    required this.selectedDietPlanId,
    required this.activeMembership,
    required this.bookedGymSessions,
    required this.bookedClassIds,
    required this.waitlistedClassIds,
    required this.trainerBookings,
    required this.joinedWorkoutIds,
    required this.connectedTrackers,
    required this.connectedBiometrics,
    required this.progressPhotos,
    required this.workoutGoal,
    required this.hydrationGlasses,
    required this.aiPlanUnlocked,
    required this.personalizedNutritionEnabled,
    required this.rentedEquipmentIds,
    required this.bookedSmartEquipmentIds,
    required this.joinedChallengeIds,
    required this.corporateWellnessActive,
    required this.socialHighFives,
    required this.weeklyCheckIns,
    required this.caloriesBurned,
    required this.recoveryScore,
    required this.groupBookingGuests,
  });

  final bool hasSeenOnboarding;
  final bool isSignedIn;
  final String profileName;
  final String profileHandle;
  final String selectedWorkoutSplitId;
  final String selectedDietPlanId;
  final MembershipPlan? activeMembership;
  final Map<String, String> bookedGymSessions;
  final Set<String> bookedClassIds;
  final Set<String> waitlistedClassIds;
  final Map<String, String> trainerBookings;
  final Set<String> joinedWorkoutIds;
  final Set<String> connectedTrackers;
  final Set<String> connectedBiometrics;
  final List<ProgressPhotoEntry> progressPhotos;
  final String workoutGoal;
  final int hydrationGlasses;
  final bool aiPlanUnlocked;
  final bool personalizedNutritionEnabled;
  final Set<String> rentedEquipmentIds;
  final Set<String> bookedSmartEquipmentIds;
  final Set<String> joinedChallengeIds;
  final bool corporateWellnessActive;
  final int socialHighFives;
  final int weeklyCheckIns;
  final int caloriesBurned;
  final int recoveryScore;
  final int groupBookingGuests;

  GymAppState copyWith({
    bool? hasSeenOnboarding,
    bool? isSignedIn,
    String? profileName,
    String? profileHandle,
    String? selectedWorkoutSplitId,
    String? selectedDietPlanId,
    MembershipPlan? activeMembership,
    Map<String, String>? bookedGymSessions,
    Set<String>? bookedClassIds,
    Set<String>? waitlistedClassIds,
    Map<String, String>? trainerBookings,
    Set<String>? joinedWorkoutIds,
    Set<String>? connectedTrackers,
    Set<String>? connectedBiometrics,
    List<ProgressPhotoEntry>? progressPhotos,
    String? workoutGoal,
    int? hydrationGlasses,
    bool? aiPlanUnlocked,
    bool? personalizedNutritionEnabled,
    Set<String>? rentedEquipmentIds,
    Set<String>? bookedSmartEquipmentIds,
    Set<String>? joinedChallengeIds,
    bool? corporateWellnessActive,
    int? socialHighFives,
    int? weeklyCheckIns,
    int? caloriesBurned,
    int? recoveryScore,
    int? groupBookingGuests,
  }) {
    return GymAppState(
      hasSeenOnboarding: hasSeenOnboarding ?? this.hasSeenOnboarding,
      isSignedIn: isSignedIn ?? this.isSignedIn,
      profileName: profileName ?? this.profileName,
      profileHandle: profileHandle ?? this.profileHandle,
      selectedWorkoutSplitId:
          selectedWorkoutSplitId ?? this.selectedWorkoutSplitId,
      selectedDietPlanId: selectedDietPlanId ?? this.selectedDietPlanId,
      activeMembership: activeMembership ?? this.activeMembership,
      bookedGymSessions: bookedGymSessions ?? this.bookedGymSessions,
      bookedClassIds: bookedClassIds ?? this.bookedClassIds,
      waitlistedClassIds: waitlistedClassIds ?? this.waitlistedClassIds,
      trainerBookings: trainerBookings ?? this.trainerBookings,
      joinedWorkoutIds: joinedWorkoutIds ?? this.joinedWorkoutIds,
      connectedTrackers: connectedTrackers ?? this.connectedTrackers,
      connectedBiometrics: connectedBiometrics ?? this.connectedBiometrics,
      progressPhotos: progressPhotos ?? this.progressPhotos,
      workoutGoal: workoutGoal ?? this.workoutGoal,
      hydrationGlasses: hydrationGlasses ?? this.hydrationGlasses,
      aiPlanUnlocked: aiPlanUnlocked ?? this.aiPlanUnlocked,
      personalizedNutritionEnabled:
          personalizedNutritionEnabled ?? this.personalizedNutritionEnabled,
      rentedEquipmentIds: rentedEquipmentIds ?? this.rentedEquipmentIds,
      bookedSmartEquipmentIds:
          bookedSmartEquipmentIds ?? this.bookedSmartEquipmentIds,
      joinedChallengeIds: joinedChallengeIds ?? this.joinedChallengeIds,
      corporateWellnessActive:
          corporateWellnessActive ?? this.corporateWellnessActive,
      socialHighFives: socialHighFives ?? this.socialHighFives,
      weeklyCheckIns: weeklyCheckIns ?? this.weeklyCheckIns,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      recoveryScore: recoveryScore ?? this.recoveryScore,
      groupBookingGuests: groupBookingGuests ?? this.groupBookingGuests,
    );
  }
}
