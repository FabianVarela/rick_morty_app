import 'package:flutter_test/flutter_test.dart';
import 'package:graphql/client.dart';
import 'package:rick_morty_app/core/graph_ql/graph_ql_provider.dart';
import 'package:rick_morty_app/core/graph_ql/logs/logger_link.dart';

import '../../factory/helpers.dart';

void main() {
  test('Check if graphQl injected is correct', () {
    // arrange
    final container = setProviderContainer();
    final client = container.read(graphQlClientProvider);
    final links = (client.link as dynamic).links as List<Link>;

    // assert
    expect(links, hasLength(2));
    expect(links.first, isA<LoggerLink>());
    expect(links.last, isA<HttpLink>());
    expect(
      (links.last as HttpLink).uri,
      Uri.parse('https://rickandmortyapi.com/graphql'),
    );
  });
}
