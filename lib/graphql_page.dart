import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLPage extends StatelessWidget {
  const GraphQLPage({super.key});

  @override
  Widget build(BuildContext context) {

    final HttpLink link = HttpLink(
      'https://countries.trevorblades.com/',
    );

    final ValueNotifier<GraphQLClient> client = ValueNotifier(
      GraphQLClient(
        link: link,
        cache: GraphQLCache(),
      ),
    );

    return GraphQLProvider(
      client: client,
      child: Scaffold(
        appBar: AppBar(title: const Text("Football Teams by Country")),
        body: Query(
          options: QueryOptions(
            document: gql(
              """
              query {
                countries {
                  name
                }
              }
              """
            ),
          ),
          builder: (result, {fetchMore, refetch}) {

            if (result.isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (result.hasException) {
              return Center(
                child: Text(result.exception.toString()),
              );
            }

            final countries = result.data?['countries'] ?? [];

            // Map with major teams
            Map<String, List<String>> teamsByCountry = {
              "England": [
                "Liverpool",
                "Manchester United",
                "Chelsea",
                "Arsenal"
              ],
              "Spain": [
                "Real Madrid",
                "Barcelona",
                "Atletico Madrid"
              ],
              "Germany": [
                "Bayern Munich",
                "Borussia Dortmund"
              ],
              "Italy": [
                "Juventus",
                "AC Milan",
                "Inter Milan"
              ],
              "France": [
                "PSG",
                "Marseille"
              ]
            };

            return ListView(
              children: teamsByCountry.entries.map((entry) {

                return ExpansionTile(
                  title: Text(entry.key),
                  children: entry.value.map((team) {

                    return ListTile(
                      title: Text(team),
                      leading: const Icon(Icons.sports_soccer),
                    );

                  }).toList(),
                );

              }).toList(),
            );
          },
        ),
      ),
    );
  }
}