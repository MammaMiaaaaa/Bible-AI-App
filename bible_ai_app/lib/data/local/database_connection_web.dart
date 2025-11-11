import 'package:drift/drift.dart';
import 'package:drift/web.dart';

QueryExecutor createDriftExecutor() => WebDatabase('bible_ai_db');

bool get connectionSupportsFts => false;

