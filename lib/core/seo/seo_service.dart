import 'package:flutter/foundation.dart';
import 'dart:html' as html;

class SeoService {
  static void setTitle(String title) {
    if (!kIsWeb) return;
    html.document.title = title;
  }

  static void setDescription(String description) {
    if (!kIsWeb) return;

    final head = html.document.head;
    if (head == null) return;

    html.MetaElement? meta = head.querySelector('meta[name="description"]') as html.MetaElement?;
    meta ??= html.MetaElement()..name = 'description';
    meta.content = description;

    if (meta.parent == null) {
      head.children.add(meta);
    }
  }
}