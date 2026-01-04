// توابع دسته‌بندی
import '../../data/models/relay/log_model.dart';

class LogOrganizer {
  // دسته‌بندی بر اساس روز
  static Map<String, List<LogModel>> groupByDay(List<LogModel> logs) {
    final grouped = <String, List<LogModel>>{};

    for (var log in logs) {
      final dayKey = log.created_at?.day.toString() ?? "";
      grouped.putIfAbsent(dayKey, () => []).add(log);
    }

    return grouped;
  }

  // دسته‌بندی بر اساس ساعت در یک روز خاص
  static Map<String, List<LogModel>> groupByHour(List<LogModel> logs) {
    final grouped = <String, List<LogModel>>{};

    for (var log in logs) {
      final hourKey = (log.created_at?.hour ?? "").toString();
      grouped.putIfAbsent(hourKey, () => []).add(log);
    }

    return grouped;
  }

  // دسته‌بندی ترکیبی روز و ساعت
  static Map<String, Map<String, List<LogModel>>> groupByDayAndHour(List<LogModel> logs) {
    final grouped = <String, Map<String, List<LogModel>>>{};

    for (var log in logs) {
      if (log.timestamp == null) continue;

      final epoch = log.timestamp!;
      // اگر epoch برحسب میلی‌ثانیه است (13 رقم)، تبدیل به تاریخ:
      final date =  DateTime.fromMillisecondsSinceEpoch(epoch * 1000);

      final dayKey = date.day.toString() ;
      final hourKey =date.hour.toString();

      grouped.putIfAbsent(dayKey, () => {});
      grouped[dayKey]!.putIfAbsent(hourKey, () => []).add(log);
    }

    return grouped;
  }

  static Map<String, Map<String, List<LogModel>>> groupByMonthAndDay(List<LogModel> logs) {
    final grouped = <String, Map<String, List<LogModel>>>{};

    for (var log in logs) {
      // فرض: log.created_at عدد epoch است (ثانیه یا میلی‌ثانیه)
      if (log.timestamp == null) continue;

      final epoch = log.timestamp!;
      // اگر epoch برحسب میلی‌ثانیه است (13 رقم)، تبدیل به تاریخ:
      final date =  DateTime.fromMillisecondsSinceEpoch(epoch * 1000);

      final monthKey = date.month.toString();
      final dayKey = date.day.toString();

      grouped.putIfAbsent(monthKey, () => {});
      grouped[monthKey]!.putIfAbsent(dayKey, () => []).add(log);
    }

    return grouped;
  }


  // محاسبه میانگین دما برای هر گروه
  static Map<String, double> calculateAvgTempByGroup(List<LogModel> logs) {
    if (logs.isEmpty) return {};

    final sum = logs.fold(0.0, (sum, log) => sum + (log.temps?[0] ?? 0.0));
    return {'avg_temp': sum / logs.length};
  }
}
