import '../utils/safe_json_ext.dart';

/// Normalised paginated payload.
class PaginatedResponse<T> {
  const PaginatedResponse({
    required this.items,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.hasMore,
  });

  final List<T> items;
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final bool hasMore;

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic> json) fromJsonT,
  ) {
    // Some endpoints nest the list under `data`, others return it at the root.
    Map<String, dynamic> listContainer = json;
    final nestedData = json.getMap(['data']);
    if (nestedData != null &&
        (nestedData.containsKey('data') || nestedData.containsKey('items'))) {
      listContainer = nestedData;
    }

    final rawList = listContainer.getList([
      'data',
      'items',
      'results',
      'list',
      'records',
    ]);

    final items =
        rawList
            .whereType<Map>()
            .map((item) => fromJsonT(Map<String, dynamic>.from(item)))
            .toList();

    final meta =
        listContainer.getMap(['meta', 'pagination']) ??
        json.getMap(['meta', 'pagination']) ??
        listContainer;

    final currentPage = meta.getInt([
      'current_page',
      'currentPage',
      'page',
    ], defaultValue: 1);
    final totalPages = meta.getInt([
      'last_page',
      'total_pages',
      'totalPages',
      'pages',
    ], defaultValue: currentPage);
    final totalItems = meta.getInt([
      'total',
      'totalItems',
      'total_count',
      'count',
    ], defaultValue: items.length);

    return PaginatedResponse<T>(
      items: items,
      currentPage: currentPage,
      totalPages: totalPages,
      totalItems: totalItems,
      hasMore: currentPage < totalPages,
    );
  }

  factory PaginatedResponse.demo({
    required List<T> items,
    int currentPage = 1,
    int totalPages = 3,
  }) {
    return PaginatedResponse<T>(
      items: items,
      currentPage: currentPage,
      totalPages: totalPages,
      totalItems: items.length * totalPages,
      hasMore: currentPage < totalPages,
    );
  }

  PaginatedResponse<T> copyWith({
    List<T>? items,
    int? currentPage,
    int? totalPages,
    int? totalItems,
    bool? hasMore,
  }) {
    return PaginatedResponse<T>(
      items: items ?? this.items,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalItems: totalItems ?? this.totalItems,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
