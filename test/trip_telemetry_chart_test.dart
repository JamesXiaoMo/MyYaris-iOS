import 'package:flutter_test/flutter_test.dart';
import 'package:myyaris_ios/api/trips_page.dart';

void main() {
  test('TripTelemetrySeries computes speed and acceleration from trip points', () {
    final series = TripTelemetrySeries.fromPoints([
      {
        'latitude': 35.6812,
        'longitude': 139.7671,
        'speed_kmh': 0.0,
        'recorded_at': '2026-11-22T00:00:00Z',
      },
      {
        'latitude': 35.6815,
        'longitude': 139.7671,
        'speed_kmh': 36.0,
        'recorded_at': '2026-11-22T00:00:10Z',
      },
      {
        'latitude': 35.6820,
        'longitude': 139.7671,
        'speed_kmh': 18.0,
        'recorded_at': '2026-11-22T00:00:20Z',
      },
    ]);

    expect(series.speedsKmh.length, 3);
    expect(series.maxSpeedKmh, 36.0);
    expect(series.avgSpeedKmh, 18.0);
    expect(series.accelsMs2.length, 2);
    // 0 -> 36 km/h (+10 m/s) in 10s = +1.0 m/s^2
    expect(series.accelsMs2[0].value, closeTo(1.0, 0.01));
    // 36 -> 18 km/h (-5 m/s) in 10s = -0.5 m/s^2
    expect(series.accelsMs2[1].value, closeTo(-0.5, 0.01));
    expect(series.maxAccelMs2, closeTo(1.0, 0.01));
    expect(series.minAccelMs2, closeTo(-0.5, 0.01));
  });

  test('groupTripsByYearAndMonth groups trips descending by year and month with totals', () {
    final groups = groupTripsByYearAndMonth([
      {
        'trip_id': 't1',
        'started_at': '2026-11-30T02:00:00Z',
        'distance_km': 12.5,
      },
      {
        'trip_id': 't2',
        'started_at': '2026-11-12T04:00:00Z',
        'distance_km': 7.5,
      },
      {
        'trip_id': 't3',
        'started_at': '2026-10-05T05:00:00Z',
        'distance_km': 20.0,
      },
      {
        'trip_id': 't4',
        'started_at': '2025-12-20T06:00:00Z',
        'distance_km': 15.2,
      },
      {
        'trip_id': 't5',
        'started_at': 'invalid',
        'distance_km': 3.0,
      },
    ]);

    expect(groups.length, 3);
    expect(groups[0].year, 2026);
    expect(groups[0].label, '2026年');
    expect(groups[0].tripCount, 3);
    expect(groups[0].totalDistanceKm, closeTo(40.0, 0.01));
    expect(groups[0].months.length, 2);
    expect(groups[0].months[0].key, '2026-11');
    expect(groups[0].months[0].label, '11月');
    expect(groups[0].months[0].trips.length, 2);
    expect(groups[0].months[0].totalDistanceKm, closeTo(20.0, 0.01));
    expect(groups[0].months[1].key, '2026-10');
    expect(groups[0].months[1].label, '10月');
    expect(groups[0].months[1].trips.length, 1);

    expect(groups[1].year, 2025);
    expect(groups[1].label, '2025年');
    expect(groups[1].months.single.key, '2025-12');
    expect(groups[1].months.single.totalDistanceKm, closeTo(15.2, 0.01));

    expect(groups[2].year, 0);
    expect(groups[2].key, 'unknown');
    expect(groups[2].months.single.label, '未知时间');
  });
}
