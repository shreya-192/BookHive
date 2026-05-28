import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class IssueRecord {
  final String id;
  final String bookTitle;
  final String author;
  final String imageUrl;
  final String receiverName;
  final DateTime dueDate;
  final DateTime issuedDate;

  IssueRecord({
    required this.id,
    required this.bookTitle,
    required this.author,
    required this.imageUrl,
    required this.receiverName,
    required this.dueDate,
    required this.issuedDate,
  });

  factory IssueRecord.fromMap(Map<String, dynamic> map) {
    return IssueRecord(
      id: map['id'].toString(),
      bookTitle: map['book_title'] ?? '',
      author: map['author'] ?? '',
      imageUrl: map['image_url'] ?? '',
      receiverName: map['receiver_name'] ?? '',
      dueDate: DateTime.parse(map['due_date']),
      issuedDate: DateTime.parse(map['issued_date']),
    );
  }
}

class LibraryService {
  static final LibraryService _instance = LibraryService._internal();
  factory LibraryService() => _instance;
  LibraryService._internal();

  final _supabase = Supabase.instance.client;
  final ValueNotifier<List<IssueRecord>> issuedBooksNotifier = ValueNotifier<List<IssueRecord>>([]);

  Future<void> fetchIssuedBooks() async {
    try {
      final response = await _supabase
          .from('issued_books')
          .select()
          .order('issued_date', ascending: false);
      
      final records = (response as List).map((m) => IssueRecord.fromMap(m)).toList();
      issuedBooksNotifier.value = records;
    } catch (e) {
      debugPrint('Error fetching issued books: $e');
    }
  }

  Future<void> issueBook({
    required String title,
    required String author,
    required String image,
    required String receiver,
    required DateTime due,
  }) async {
    final issuedDate = DateTime.now();
    
    try {
      await _supabase.from('issued_books').insert({
        'book_title': title,
        'author': author,
        'image_url': image,
        'receiver_name': receiver,
        'due_date': due.toIso8601String(),
        'issued_date': issuedDate.toIso8601String(),
      });
      
      // Refresh local state
      await fetchIssuedBooks();
    } catch (e) {
      debugPrint('Error issuing book: $e');
      rethrow;
    }
  }

  List<IssueRecord> get issuedBooks => issuedBooksNotifier.value;
}
