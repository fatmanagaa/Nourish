import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nourish/core/domain/entity/body_weight_unit_entity.dart';
import 'package:nourish/core/domain/entity/user_gender_entity.dart';
import 'package:nourish/features/home/domain/entity/water_intake_entity.dart';
import 'package:nourish/core/utils/locator.dart';
import 'package:nourish/features/home/presentation/bloc/home_bloc.dart';
import 'package:nourish/features/home/presentation/widgets/log_water_dialog.dart';
import 'package:nourish/generated/l10n.dart';

import '../../../../helpers/test_l10n.dart';

class _FakeHomeBloc extends Fake implements HomeBloc {
  HomeState _currentState;
  final _controller = StreamController<HomeState>.broadcast();
  final List<String> deletedIds = [];

  _FakeHomeBloc(this._currentState);

  @override
  HomeState get state => _currentState;

  @override
  Stream<HomeState> get stream => _controller.stream;

  void emit(HomeState state) {
    _currentState = state;
    _controller.add(state);
  }

  @override
  Future<void> deleteWaterIntake(String id) async {
    deletedIds.add(id);
    if (_currentState is HomeLoadedState) {
      final currentLoaded = _currentState as HomeLoadedState;
      final updated = currentLoaded.waterIntakes
          .where((e) => e.id != id)
          .toList();
      emit(_copyState(currentLoaded, updated));
    }
  }

  @override
  Future<void> addWaterIntake(int amountMl) async {}

  @override
  Future<bool> undoLastWaterIntake() async => true;

  HomeLoadedState _copyState(
    HomeLoadedState s,
    List<WaterIntakeEntity> entries,
  ) {
    return HomeLoadedState(
      showDisclaimerDialog: s.showDisclaimerDialog,
      totalKcalDaily: s.totalKcalDaily,
      totalKcalLeft: s.totalKcalLeft,
      totalKcalSupplied: s.totalKcalSupplied,
      totalKcalBurned: s.totalKcalBurned,
      totalCarbsIntake: s.totalCarbsIntake,
      totalFatsIntake: s.totalFatsIntake,
      totalProteinsIntake: s.totalProteinsIntake,
      totalCarbsGoal: s.totalCarbsGoal,
      totalFatsGoal: s.totalFatsGoal,
      totalProteinsGoal: s.totalProteinsGoal,
      userActivityList: s.userActivityList,
      breakfastIntakeList: s.breakfastIntakeList,
      lunchIntakeList: s.lunchIntakeList,
      dinnerIntakeList: s.dinnerIntakeList,
      snackIntakeList: s.snackIntakeList,
      usesImperialUnits: s.usesImperialUnits,
      bodyWeightUnit: s.bodyWeightUnit,
      userWeightKg: s.userWeightKg,
      breakfastKcalTarget: s.breakfastKcalTarget,
      lunchKcalTarget: s.lunchKcalTarget,
      dinnerKcalTarget: s.dinnerKcalTarget,
      snackKcalTarget: s.snackKcalTarget,
      breakfastSharePct: s.breakfastSharePct,
      lunchSharePct: s.lunchSharePct,
      dinnerSharePct: s.dinnerSharePct,
      snackSharePct: s.snackSharePct,
      userGender: s.userGender,
      userCaloriesProfile: s.userCaloriesProfile,
      waterMlToday: s.waterMlToday,
      waterGoalMl: s.waterGoalMl,
      waterIntakes: entries,
    );
  }
}

HomeLoadedState _dummyLoadedState(
  List<WaterIntakeEntity> waterIntakes, {
  bool imperial = false,
}) {
  return HomeLoadedState(
    showDisclaimerDialog: false,
    totalKcalDaily: 2000,
    totalKcalLeft: 500,
    totalKcalSupplied: 1500,
    totalKcalBurned: 0,
    totalCarbsIntake: 200,
    totalFatsIntake: 50,
    totalProteinsIntake: 75,
    totalCarbsGoal: 250,
    totalFatsGoal: 70,
    totalProteinsGoal: 100,
    userActivityList: const [],
    breakfastIntakeList: const [],
    lunchIntakeList: const [],
    dinnerIntakeList: const [],
    snackIntakeList: const [],
    usesImperialUnits: imperial,
    bodyWeightUnit: BodyWeightUnit.kg,
    userWeightKg: 70,
    breakfastKcalTarget: 500,
    lunchKcalTarget: 700,
    dinnerKcalTarget: 600,
    snackKcalTarget: 200,
    breakfastSharePct: 25,
    lunchSharePct: 35,
    dinnerSharePct: 30,
    snackSharePct: 10,
    userGender: UserGenderEntity.male,
    userCaloriesProfile: null,
    waterMlToday: waterIntakes.fold<int>(0, (sum, e) => sum + e.amountMl),
    waterGoalMl: 2000,
    waterIntakes: waterIntakes,
  );
}

Widget _app(Widget child) => MaterialApp(
  localizationsDelegates: const [S.delegate],
  supportedLocales: S.supportedLocales,
  home: Scaffold(body: Center(child: child)),
);

void main() {
  late _FakeHomeBloc homeBloc;

  tearDown(() async => locator.reset());

  testWidgets('shows empty state when water intakes list is empty', (
    tester,
  ) async {
    homeBloc = _FakeHomeBloc(_dummyLoadedState([]));
    locator.registerSingleton<HomeBloc>(homeBloc);

    await tester.pumpWidget(_app(const LogWaterDialog()));
    await tester.pumpAndSettle();

    expect(find.text(l10nEn.logWaterNoEntries), findsOneWidget);
  });

  testWidgets(
    'displays today water entries newest first with formatted amounts',
    (tester) async {
      final now = DateTime.now();
      final entryOlder = WaterIntakeEntity(
        id: 'w1',
        dateTime: now.subtract(const Duration(hours: 2)),
        amountMl: 250,
      );
      final entryNewer = WaterIntakeEntity(
        id: 'w2',
        dateTime: now.subtract(const Duration(minutes: 30)),
        amountMl: 500,
      );

      homeBloc = _FakeHomeBloc(_dummyLoadedState([entryOlder, entryNewer]));
      locator.registerSingleton<HomeBloc>(homeBloc);

      await tester.pumpWidget(_app(const LogWaterDialog()));
      await tester.pumpAndSettle();

      expect(find.text('500 ml'), findsOneWidget);
      expect(find.text('250 ml'), findsOneWidget);

      // Verify ordering (500 ml appears above 250 ml)
      final posNewer = tester.getTopLeft(find.text('500 ml')).dy;
      final posOlder = tester.getTopLeft(find.text('250 ml')).dy;
      expect(posNewer < posOlder, isTrue);
    },
  );

  testWidgets(
    'deleting an entry calls deleteWaterIntake and updates UI to empty state',
    (tester) async {
      final entry = WaterIntakeEntity(
        id: 'w1',
        dateTime: DateTime.now(),
        amountMl: 300,
      );

      homeBloc = _FakeHomeBloc(_dummyLoadedState([entry]));
      locator.registerSingleton<HomeBloc>(homeBloc);

      await tester.pumpWidget(_app(const LogWaterDialog()));
      await tester.pumpAndSettle();

      expect(find.text('300 ml'), findsOneWidget);

      // Tap delete button on the entry tile
      final deleteBtn = find.bySemanticsLabel('Delete water entry');
      expect(deleteBtn, findsOneWidget);
      await tester.tap(deleteBtn);
      await tester.pumpAndSettle();

      expect(homeBloc.deletedIds, ['w1']);
      // Dialog remains open and shows empty state
      expect(find.byType(LogWaterDialog), findsOneWidget);
      expect(find.text(l10nEn.logWaterNoEntries), findsOneWidget);
    },
  );

  testWidgets('displays imperial fl.oz when usesImperialUnits is true', (
    tester,
  ) async {
    final entry = WaterIntakeEntity(
      id: 'w1',
      dateTime: DateTime.now(),
      amountMl: 237, // ~8 fl.oz
    );

    homeBloc = _FakeHomeBloc(_dummyLoadedState([entry], imperial: true));
    locator.registerSingleton<HomeBloc>(homeBloc);

    await tester.pumpWidget(
      _app(const LogWaterDialog(usesImperialUnits: true)),
    );
    await tester.pumpAndSettle();

    expect(find.text('8 fl.oz'), findsOneWidget);
  });
}
