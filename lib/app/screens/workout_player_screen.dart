import 'package:flutter/material.dart';
import 'dart:async';
import '../health_theme.dart';
import '../health_data.dart';

/// Workout Player Screen
class WorkoutPlayerScreen extends StatefulWidget {
  const WorkoutPlayerScreen({super.key});

  @override
  State<WorkoutPlayerScreen> createState() => _WorkoutPlayerScreenState();
}

class _WorkoutPlayerScreenState extends State<WorkoutPlayerScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  int _currentWorkoutIndex = 0;
  int _timeRemaining = 30;
  final bool _isActive = true;
  bool _isPaused = false;
  Timer? _timer;

  List<Workout> get workouts => HealthSampleData.workouts;
  Workout get currentWorkout => workouts[_currentWorkoutIndex];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _timeRemaining = currentWorkout.durationSeconds;
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!_isPaused && _timeRemaining > 0) {
        setState(() => _timeRemaining--);
      } else if (_timeRemaining == 0) {
        _nextWorkout();
      }
    });
  }

  void _nextWorkout() {
    if (_currentWorkoutIndex < workouts.length - 1) {
      setState(() {
        _currentWorkoutIndex++;
        _timeRemaining = currentWorkout.durationSeconds;
      });
    } else {
      _timer?.cancel();
      // Show completion dialog
      _showCompletionDialog();
    }
  }

  void _togglePause() {
    setState(() => _isPaused = !_isPaused);
    if (_isPaused) {
      _pulseController.stop();
    } else {
      _pulseController.repeat(reverse: true);
    }
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: HealthTheme.radiusLarge),
        title: Row(
          children: [
            Icon(Icons.celebration, color: HealthTheme.primaryGreen),
            const SizedBox(width: 8),
            const Text('Workout Complete!'),
          ],
        ),
        content: const Text('Great job! You completed all exercises.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text(
              'Done',
              style: TextStyle(color: HealthTheme.primaryGreen),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HealthTheme.textPrimary,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(child: _buildWorkoutContent()),
            _buildControls(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: HealthTheme.radiusMedium,
              ),
              child: const Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _isActive
                  ? HealthTheme.primaryGreen.withValues(alpha: 0.3)
                  : Colors.white.withValues(alpha: 0.1),
              borderRadius: HealthTheme.radiusRound,
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _isActive ? HealthTheme.primaryGreen : Colors.grey,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  _isActive ? 'Active' : 'Paused',
                  style: HealthTheme.bodySmall.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutContent() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Current Exercise Name
          Text(
            currentWorkout.name,
            style: HealthTheme.headingLarge.copyWith(
              color: Colors.white,
              fontSize: 32,
            ),
          ),
          const SizedBox(height: 40),

          // Timer Circle
          ScaleTransition(
            scale: _pulseAnimation,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    currentWorkout.color,
                    currentWorkout.color.withValues(alpha: 0.6),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: currentWorkout.color.withValues(alpha: 0.4),
                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '00:${_timeRemaining.toString().padLeft(2, '0')}',
                      style: HealthTheme.statValue.copyWith(
                        color: Colors.white,
                        fontSize: 48,
                      ),
                    ),
                    Text(
                      'Time Remaining',
                      style: HealthTheme.bodySmall.copyWith(
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const Spacer(),

          // Next Move
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: HealthTheme.radiusLarge,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Next Move',
                  style: HealthTheme.bodySmall.copyWith(
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  currentWorkout.nextMove,
                  style: HealthTheme.headingSmall.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  '00:30 • ${currentWorkout.type}',
                  style: HealthTheme.bodySmall.copyWith(
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Previous
          GestureDetector(
            onTap: () {
              if (_currentWorkoutIndex > 0) {
                setState(() {
                  _currentWorkoutIndex--;
                  _timeRemaining = currentWorkout.durationSeconds;
                });
              }
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.skip_previous_rounded,
                color: Colors.white,
                size: 32,
              ),
            ),
          ),

          // Play/Pause
          GestureDetector(
            onTap: _togglePause,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: HealthTheme.primaryGreen,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: HealthTheme.primaryGreen.withValues(alpha: 0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Icon(
                _isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                color: Colors.white,
                size: 40,
              ),
            ),
          ),

          // Next
          GestureDetector(
            onTap: _nextWorkout,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.skip_next_rounded,
                color: Colors.white,
                size: 32,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
