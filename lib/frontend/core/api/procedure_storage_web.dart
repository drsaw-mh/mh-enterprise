import 'package:web/web.dart' as web;

const _key = 'mindcare.procedureCatalog.v1';
String? readProcedureCatalog() {
  try { return web.window.localStorage.getItem(_key); } catch (_) { return null; }
}
bool writeProcedureCatalog(String value) {
  try { web.window.localStorage.setItem(_key, value); return true; } catch (_) { return false; }
}
