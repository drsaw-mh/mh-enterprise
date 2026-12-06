import 'package:flutter/foundation.dart';

import '../data/project_history_repository.dart';

class ProjectHistoryViewModel extends ChangeNotifier {
  ProjectHistoryViewModel({this.repository = const ProjectHistoryRepository()});

  final ProjectHistoryRepository repository;
  final records = <Map<String, dynamic>>[];
  var isLoading = false;
  var lastError = '';

  Future<void> load() async {
    isLoading = true;
    lastError = '';
    notifyListeners();

    try {
      records
        ..clear()
        ..addAll(await repository.listInvoices());
    } catch (error) {
      lastError = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> save(Map<String, Object> invoice) async {
    lastError = '';
    try {
      final saved = await repository.saveInvoice(invoice);
      records.insert(0, saved);
      notifyListeners();
      return true;
    } catch (error) {
      lastError = error.toString();
      notifyListeners();
      return false;
    }
  }
}
