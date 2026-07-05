import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static final SupabaseClient client = Supabase.instance.client;

  // REGISTER
  static Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) async {
    return await client.auth.signUp(
      email: email,
      password: password,
    );
  }

  // LOGIN
  static Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // LOGOUT
  static Future<void> signOut() async {
    await client.auth.signOut();
  }

  // WORKOUT
  // WORKOUT
static Future<List<dynamic>> getWorkouts() async {
  return await client
      .from('workout_plans')
      .select()
      .order('category')
      .order('title');
}

  // MEMBERSHIP
  static Future<List<dynamic>> getMemberships() async {
    return await client.from('memberships').select();
  }

  // NUTRITION
  static Future<List<dynamic>> getNutritionPlans() async {
    return await client.from('nutrition_plans').select();
  }

  // FITNESS CLASS
  static Future<List<dynamic>> getFitnessClasses() async {
    return await client.from('fitness_classes').select();
  }
}