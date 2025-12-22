import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://pqnddiahaffjeotukulc.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBxbmRkaWFoYWZmamVvdHVrdWxjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjYzMjc2MTYsImV4cCI6MjA4MTkwMzYxNn0.VNMW4b2feuP99rlqLeVNtk7bFvCOUBcpc4TXw__XEws',
  );

  runApp(const KeyvoApp());
}
