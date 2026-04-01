import 'package:flutter/material.dart';
import '../views/activity/ac.dart';
import '../views/activityrecord/ac.dart';
import '../views/aibmibodymetricsanalyzer/ai.dart';
import '../views/aibodyfatscanner/ai.dart';
import '../views/aidietcoach/ai.dart';
import '../views/aifatlossbot/ai.dart';
import '../views/aihealthsuggestion/ai.dart';
import '../views/aiinjurypreventionbot/ai.dart';
import '../views/aimusclebuildercoach/ai.dart';
import '../views/aimusclemassestimator/ai.dart';
import '../views/aiposturescanner/ai.dart';
import '../views/aisuplimentadvisor/ai.dart';
import '../views/aitrainerchatbot/ai.dart';
import '../views/alltrainers/all.dart';
import '../views/analysis/ana.dart';
import '../views/articles/ar.dart';
import '../views/bidywarmup/b.dart';
import '../views/bookings/bookings.dart';
import '../views/calendarschedule/c.dart';
import '../views/caloriedashboard/c.dart';
import '../views/classesshedule/cl.dart';
import '../views/clients/cl.dart';
import '../views/community/com.dart';
import '../views/courses/c.dart';
import '../views/dailyactivity/d.dart';
import '../views/dailyanalytics/d.dart';
import '../views/dailychallenges/d.dart';
import '../views/dailydiettracking/d.dart';
import '../views/dailygoalssss/d.dart';
import '../views/dailyquest/d.dart';
import '../views/dailyreport/d.dart';
import '../views/dailystretches/d.dart';
import '../views/dailytasks/d.dart';
import '../views/dailywalking/d.dart';
import '../views/dietplans/d.dart';
import '../views/earnings/e.dart';
import '../views/exercises/ex.dart';
import '../views/explore/ex.dart';
import '../views/goalstracker/g.dart';
import '../views/gymshedule/gym.dart';
import '../views/heartrate/h.dart';
import '../views/homeroutine/hom.dart';
import '../views/lowerbodypwer/l.dart';
import '../views/mealplanner/m.dart';
import '../views/mydiary/my.dart';
import '../views/myplan/my.dart';
import '../views/myresulst/m.dart';
import '../views/nutrition/n.dart';
import '../views/nutritioncircle/n.dart';
import '../views/planprogress/p.dart';
import '../views/programs/pr.dart';
import '../views/runing/r.dart';
import '../views/search/s.dart';
import '../views/sessions/s.dart';
import '../views/splitstraining/sp.dart';
import '../views/trainer/tr.dart';
import '../views/workoutdiary/w.dart';
import '../views/workoutreport/w.dart';
import '../views/workouttracking/w.dart';
import '../views/yoga/y.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  String selectedMenuItem = 'Homepage';

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 60),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      padding: const EdgeInsets.only(left: 20, right: 5, top: 10),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: Image.network(
                'https://randomuser.me/api/portraits/men/11.jpg',
              ),
            ),
            title: const Text('Hey!', style: TextStyle()),
            subtitle: const Text('James Powell'),
          ),
          const SizedBox(height: 10.0),


          buildMenuItem(
            title: "Exercises",
            icon: Icons.fitness_center,
            onTap: () => navigateTo(const ExercisesScreen()),
          ),

          buildMenuItem(
            title: "Programs",
            icon: Icons.view_list_outlined,
            onTap: () => navigateTo(const ProgramsScreen()),
          ),

          buildMenuItem(
            title: "Full Body Warm Up",
            icon: Icons.whatshot_outlined,
            onTap: () => navigateTo(FullBodyWarmUpScreen()),
          ),

          buildMenuItem(
            title: "Home Routine",
            icon: Icons.home_work_outlined,
            onTap: () => navigateTo(const HomeRoutineScreen()),
          ),
          buildMenuItem(
            title: "Lower Body Power",
            icon: Icons.directions_run_outlined,
            onTap: () => navigateTo(LowerBodyPower()),
          ),
          buildMenuItem(
            title: "Workout Tracker",
            icon: Icons.track_changes_outlined,
            onTap: () => navigateTo(WorkoutTrackerScreen()),
          ),

          buildMenuItem(
            title: "Workout Diary",
            icon: Icons.book_outlined,
            onTap: () => navigateTo(WorkoutDiaryScreen()),
          ),

          buildMenuItem(
            title: "Workout Report",
            icon: Icons.bar_chart_outlined,
            onTap: () => navigateTo(WorkoutReportScreen()),
          ),
          buildMenuItem(
            title: "Trainer",
            icon: Icons.person_outline,
            onTap: () => navigateTo(TrainerScreen()),
          ),
          buildMenuItem(
            title: "Sessions",
            icon: Icons.schedule_outlined,
            onTap: () => navigateTo(const SessionsOverviewScreen()),
          ),

          buildMenuItem(
            title: "Calendar Schedule",
            icon: Icons.calendar_month_outlined,
            onTap: () => navigateTo(const CalendarScheduleScreen()),
          ),

          buildMenuItem(
            title: "All Trainers",
            icon: Icons.badge_outlined,
            onTap: () => navigateTo(const AllTrainersScreenmjhess()),
          ),
          buildMenuItem(
            title: "Gym Schedule",
            icon: Icons.event_note_outlined,
            onTap: () => navigateTo(const GymScheduleScreen()),
          ),

          buildMenuItem(
            title: "Gym Search",
            icon: Icons.search_outlined,
            onTap: () => navigateTo(const GymSearchScreen()),
          ),

          buildMenuItem(
            title: "Courses",
            icon: Icons.school_outlined,
            onTap: () => navigateTo(CoursesScreen()),
          ),

          buildMenuItem(
            title: "Explore",
            icon: Icons.explore,
            onTap: () => navigateTo(const ExploreeeeeeeeScreen()),
          ),

          buildMenuItem(
            title: "My Diary",
            icon: Icons.book_outlined,
            onTap: () => navigateTo(const MyDiaryScreen()),
          ),

          buildMenuItem(
            title: "My Plan",
            icon: Icons.assignment_turned_in_outlined,
            onTap: () => navigateTo(const MyPlanScreen()),
          ),
          buildMenuItem(
            title: "Daily Task",
            icon: Icons.check_circle_outline,
            onTap: () => navigateTo(const DailyTaskScreen()),
          ),
          buildMenuItem(
            title: "Nutrition",
            icon: Icons.restaurant_outlined,
            onTap: () => navigateTo(const NutritionDashboardScreen()),
          ),
          buildMenuItem(
            title: "Diet Plans",
            icon: Icons.assignment_outlined,
            onTap: () => navigateTo(const DietPlanScreenmmmmm()),
          ),

          buildMenuItem(
            title: "Daily Diet",
            icon: Icons.food_bank_outlined,
            onTap: () => navigateTo(const DietDashboardScreen()),
          ),
          buildMenuItem(
            title: "Daily Goals",
            icon: Icons.track_changes,
            onTap: () => navigateTo(const DailyGoalsScreen()),
          ),






















          buildMenuItem(
            title: "Split Training",
            icon: Icons.call_split_outlined,
            onTap: () => navigateTo(SplitsTrainingScreen()),
          ),



          buildMenuItem(
            title: "Running",
            icon: Icons.directions_run,
            onTap: () => navigateTo(const RunningDashboard()),
          ),

          buildMenuItem(
            title: "Yoga",
            icon: Icons.self_improvement,
            onTap: () => navigateTo(YogaDashboardScreen()),
          ),


          buildMenuItem(
            title: "Meal Planner",
            icon: Icons.menu_book_outlined,
            onTap: () => navigateTo(const MealPlannerScreen()),
          ),



          buildMenuItem(
            title: "Calorie Tracker",
            icon: Icons.local_dining_outlined,
            onTap: () => navigateTo(const CalorieDashboardScreen()),
          ),

          buildMenuItem(
            title: "Nutrition Circle",
            icon: Icons.donut_large_outlined,
            onTap: () => navigateTo(const NutritionCircleScreen()),
          ),

          buildMenuItem(
            title: "Goal Tracker",
            icon: Icons.flag_outlined,
            onTap: () => navigateTo(const GoalTrackerScreen()),
          ),

          buildMenuItem(
            title: "Plan Progress",
            icon: Icons.trending_up_outlined,
            onTap: () => navigateTo(const PlanProgressScreen()),
          ),

          buildMenuItem(
            title: "My Results",
            icon: Icons.emoji_events_outlined,
            onTap: () => navigateTo(const MyResultsScreen()),
          ),

          buildMenuItem(
            title: "Heart Rate Live",
            icon: Icons.favorite_border_outlined,
            onTap: () => navigateTo(const HeartRateLiveScreen()),
          ),

          buildMenuItem(
            title: "Daily Analytics",
            icon: Icons.analytics_outlined,
            onTap: () => navigateTo(DailyAnalyticsScreen()),
          ),

          buildMenuItem(
            title: "Analysis",
            icon: Icons.insights_outlined,
            onTap: () => navigateTo(const AnalysisScreenjshwsss()),
          ),

          // ======================
          // 📅 DAILY & ACTIVITY
          // ======================
          buildMenuItem(
            title: "Activity",
            icon: Icons.local_activity_outlined,
            onTap: () => navigateTo(const ActivityScreenmngw()),
          ),

          buildMenuItem(
            title: "Activity Record",
            icon: Icons.history_outlined,
            onTap: () => navigateTo(const ActivityRecordScreen()),
          ),

          buildMenuItem(
            title: "Daily Activity",
            icon: Icons.directions_walk_outlined,
            onTap: () => navigateTo(DailyActivityScreen()),
          ),

          buildMenuItem(
            title: "Daily Walking",
            icon: Icons.directions_walk,
            onTap: () => navigateTo(const DailyWalking()),
          ),

          buildMenuItem(
            title: "Daily Stretches",
            icon: Icons.accessibility_outlined,
            onTap: () => navigateTo(const DailyStretchesScreen()),
          ),



          buildMenuItem(
            title: "Daily Challenge",
            icon: Icons.emoji_events_outlined,
            onTap: () => navigateTo(const DailyChallengeScreen()),
          ),

          buildMenuItem(
            title: "Daily Quest",
            icon: Icons.explore_outlined,
            onTap: () => navigateTo(const QuestScreenqwertt()),
          ),

          buildMenuItem(
            title: "Daily Report",
            icon: Icons.description_outlined,
            onTap: () => navigateTo(const DailyReportScreen()),
          ),

          // ======================
          // 👥 COMMUNITY & MANAGEMENT
          // ======================
          buildMenuItem(
            title: "Community",
            icon: Icons.groups_outlined,
            onTap: () => navigateTo(const CommunityScreen()),
          ),


          buildMenuItem(
            title: "Clients",
            icon: Icons.people_outline,
            onTap: () => navigateTo(ClientsListScreen()),
          ),

          buildMenuItem(
            title: "Bookings",
            icon: Icons.event_outlined,
            onTap: () => navigateTo(const BookingsScreenmnn()),
          ),


          buildMenuItem(
            title: "Class Schedule",
            icon: Icons.calendar_today_outlined,
            onTap: () => navigateTo(ClassScheduleScreen()),
          ),




          buildMenuItem(
            title: "Articles",
            icon: Icons.article_outlined,
            onTap: () => navigateTo(const ArticlesListScreen()),
          ),



          buildMenuItem(
            title: "Earnings",
            icon: Icons.payments_outlined,
            onTap: () => navigateTo(const EarningsScreen()),
          ),

          buildMenuItem(
            title: "AI Health Suggestions",
            icon: Icons.psychology_outlined,
            onTap: () => navigateTo(const AiHealthSuggestionsScreen()),
          ),
          buildMenuItem(
            title: "AI Trainer Bot",
            icon: Icons.fitness_center_outlined,
            onTap: () => navigateTo(const AITrainerBot()),
          ),

          buildMenuItem(
            title: "AI Diet Coach",
            icon: Icons.restaurant_menu_outlined,
            onTap: () => navigateTo(const AIDietCoach()),
          ),

          buildMenuItem(
            title: "AI Supplement Advisor",
            icon: Icons.medication_outlined,
            onTap: () => navigateTo(const AISupplementAdvisor()),
          ),

          buildMenuItem(
            title: "AI Fat Loss Coach",
            icon: Icons.local_fire_department_outlined,
            onTap: () => navigateTo(const AIFatLossSpecialist()),
          ),

          buildMenuItem(
            title: "AI Muscle Coach",
            icon: Icons.sports_gymnastics_outlined,
            onTap: () => navigateTo(const AIMuscleBuilderCoach()),
          ),

          buildMenuItem(
            title: "AI Injury Prevention",
            icon: Icons.health_and_safety_outlined,
            onTap: () => navigateTo(const AIInjuryPreventionBot()),
          ),

          // ======================
          // 📸 AI BODY SCAN
          // ======================
          buildMenuItem(
            title: "Body Fat Scanner",
            icon: Icons.camera_alt_outlined,
            onTap: () => navigateTo(const AIBodyFatScanner()),
          ),

          buildMenuItem(
            title: "BMI Analyzer",
            icon: Icons.monitor_weight_outlined,
            onTap: () => navigateTo(const AIBMIAnalyzer()),
          ),

          buildMenuItem(
            title: "Muscle Estimator",
            icon: Icons.accessibility_new_outlined,
            onTap: () => navigateTo(const AIMuscleEstimator()),
          ),

          buildMenuItem(
            title: "Posture Scanner",
            icon: Icons.self_improvement_outlined,
            onTap: () => navigateTo(const AIPostureScanner()),
          ),


          const SizedBox(height: 10),
          const Divider(thickness: 1),
          ListTile(
            onTap: () {},
            leading: const Icon(
              Icons.logout,
              color: Colors.redAccent,
              size: 20,
            ),
            title: const Text(
              "Logout",
              style: TextStyle(
                fontSize: 16,
                color: Colors.redAccent,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMenuItem({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    bool isSelected = title == selectedMenuItem;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      margin: const EdgeInsets.only(right: 30, top: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: isSelected ? Colors.green : null,
      ),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedMenuItem = title;
          });
          onTap();
        },
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? Colors.white : Colors.black,
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.navigate_next,
              size: 20,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ],
        ),
      ),
    );
  }

  void navigateTo(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }
}
