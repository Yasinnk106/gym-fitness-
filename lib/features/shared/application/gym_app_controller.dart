import 'package:flutter_riverpod/legacy.dart';

import '../../../app/theme.dart';
import '../../../core/data/mock_fitness_data.dart';
import '../../../core/models/app_models.dart';

final gymAppControllerProvider =
    StateNotifierProvider<GymAppController, GymAppState>(
      (ref) => GymAppController(),
    );

class GymAppController extends StateNotifier<GymAppState> {
  GymAppController() : super(createInitialAppState());

  void completeOnboarding() {
    state = state.copyWith(hasSeenOnboarding: true);
  }

  void signIn() {
    state = state.copyWith(isSignedIn: true);
  }

  void signOut() {
    state = state.copyWith(isSignedIn: false);
  }

  void updateProfile({required String name, required String handle}) {
    state = state.copyWith(
      profileName: name,
      profileHandle: handle.startsWith('@') ? handle : '@$handle',
    );
  }

  void selectWorkoutSplit(String splitId) {
    state = state.copyWith(selectedWorkoutSplitId: splitId);
  }

  void selectDietPlan(String dietPlanId) {
    state = state.copyWith(selectedDietPlanId: dietPlanId);
  }

  void purchaseMembership(String planId) {
    final plan = membershipPlans.firstWhere((item) => item.id == planId);
    state = state.copyWith(activeMembership: plan);
  }

  void bookGymSession(String gymId, String slot) {
    final sessions = {...state.bookedGymSessions};
    if (sessions[gymId] == slot) {
      sessions.remove(gymId);
    } else {
      sessions[gymId] = slot;
    }
    state = state.copyWith(bookedGymSessions: sessions);
  }

  void toggleClassBooking(String classId) {
    final booked = {...state.bookedClassIds};
    if (booked.contains(classId)) {
      booked.remove(classId);
    } else {
      booked.add(classId);
    }
    state = state.copyWith(bookedClassIds: booked);
  }

  void toggleWaitlist(String classId) {
    final waitlist = {...state.waitlistedClassIds};
    if (waitlist.contains(classId)) {
      waitlist.remove(classId);
    } else {
      waitlist.add(classId);
    }
    state = state.copyWith(waitlistedClassIds: waitlist);
  }

  void bookTrainer(String trainerId, String slot) {
    final bookings = {...state.trainerBookings}..[trainerId] = slot;
    state = state.copyWith(trainerBookings: bookings);
  }

  void toggleWorkout(String workoutId) {
    final joined = {...state.joinedWorkoutIds};
    if (joined.contains(workoutId)) {
      joined.remove(workoutId);
    } else {
      joined.add(workoutId);
    }
    state = state.copyWith(joinedWorkoutIds: joined);
  }

  void toggleTracker(String trackerId) {
    final trackers = {...state.connectedTrackers};
    if (trackers.contains(trackerId)) {
      trackers.remove(trackerId);
    } else {
      trackers.add(trackerId);
    }
    state = state.copyWith(
      connectedTrackers: trackers,
      caloriesBurned: trackers.contains(trackerId)
          ? state.caloriesBurned + 120
          : state.caloriesBurned,
    );
  }

  void toggleBiometric(String biometricId) {
    final biometrics = {...state.connectedBiometrics};
    if (biometrics.contains(biometricId)) {
      biometrics.remove(biometricId);
    } else {
      biometrics.add(biometricId);
    }
    state = state.copyWith(
      connectedBiometrics: biometrics,
      recoveryScore: biometrics.contains(biometricId)
          ? (state.recoveryScore + 3).clamp(0, 100)
          : state.recoveryScore,
    );
  }

  void addProgressPhoto() {
    final nextIndex = state.progressPhotos.length + 1;
    final usedImages = state.progressPhotos
        .map((photo) => photo.imagePath)
        .toSet();
    var nextImage =
        progressPhotoGallery[(nextIndex - 1) % progressPhotoGallery.length];
    for (final candidate in progressPhotoGallery) {
      if (!usedImages.contains(candidate)) {
        nextImage = candidate;
        break;
      }
    }
    final newPhoto = ProgressPhotoEntry(
      id: 'photo-$nextIndex',
      title: 'Week ${12 + nextIndex} Check-in',
      dateLabel: 'Today',
      note: 'Captured after training block refresh',
      imagePath: nextImage,
      accentColor: nextIndex.isEven ? AppColors.gold : AppColors.accent,
    );
    state = state.copyWith(progressPhotos: [newPhoto, ...state.progressPhotos]);
  }

  void updateWorkoutGoal(String goal) {
    state = state.copyWith(workoutGoal: goal, aiPlanUnlocked: true);
  }

  void logHydration() {
    final next = state.hydrationGlasses >= 8 ? 8 : state.hydrationGlasses + 1;
    state = state.copyWith(hydrationGlasses: next);
  }

  void togglePersonalizedNutrition() {
    state = state.copyWith(
      personalizedNutritionEnabled: !state.personalizedNutritionEnabled,
    );
  }

  void toggleEquipmentRental(String equipmentId) {
    final rentals = {...state.rentedEquipmentIds};
    if (rentals.contains(equipmentId)) {
      rentals.remove(equipmentId);
    } else {
      rentals.add(equipmentId);
    }
    state = state.copyWith(rentedEquipmentIds: rentals);
  }

  void toggleSmartEquipment(String equipmentId) {
    final smartBookings = {...state.bookedSmartEquipmentIds};
    if (smartBookings.contains(equipmentId)) {
      smartBookings.remove(equipmentId);
    } else {
      smartBookings.add(equipmentId);
    }
    state = state.copyWith(bookedSmartEquipmentIds: smartBookings);
  }

  void toggleChallenge(String challengeId) {
    final joined = {...state.joinedChallengeIds};
    if (joined.contains(challengeId)) {
      joined.remove(challengeId);
    } else {
      joined.add(challengeId);
    }
    state = state.copyWith(joinedChallengeIds: joined);
  }

  void toggleCorporateWellness() {
    state = state.copyWith(
      corporateWellnessActive: !state.corporateWellnessActive,
    );
  }

  void sendHighFive() {
    state = state.copyWith(socialHighFives: state.socialHighFives + 1);
  }

  void bookGroupFitness(int guests) {
    final booked = {...state.bookedClassIds, 'hiit-1'};
    state = state.copyWith(groupBookingGuests: guests, bookedClassIds: booked);
  }
}
