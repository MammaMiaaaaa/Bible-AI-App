import 'package:drift/drift.dart';

import 'database_connection_stub.dart'
    if (dart.library.js) 'database_connection_web.dart'
    if (dart.library.io) 'database_connection_io.dart';

QueryExecutor openDriftExecutor() => createDriftExecutor();

bool get driftSupportsFts => connectionSupportsFts;

