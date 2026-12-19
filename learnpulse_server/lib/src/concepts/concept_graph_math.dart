/// Pure Dart directed acyclic graph (DAG) validation helpers for concept
/// prerequisite relationships.
abstract final class ConceptGraphMath {
  /// Returns true if adding the directed edge `prerequisiteConceptId -> conceptId`
  /// (meaning `conceptId` depends on `prerequisiteConceptId`) would create a
  /// self-loop or directed cycle.
  static bool wouldCreateCycle({
    required Map<String, Set<String>> prerequisitesByConcept,
    required String conceptId,
    required String prerequisiteConceptId,
  }) {
    if (conceptId == prerequisiteConceptId) return true;

    // A cycle is introduced iff `conceptId` is already reachable by walking
    // upstream prerequisites starting from `prerequisiteConceptId`.
    final visited = <String>{};
    final stack = <String>[prerequisiteConceptId];

    while (stack.isNotEmpty) {
      final current = stack.removeLast();
      if (current == conceptId) return true;
      if (!visited.add(current)) continue;
      final upstream = prerequisitesByConcept[current];
      if (upstream != null) {
        stack.addAll(upstream);
      }
    }
    return false;
  }

  /// Returns true if the entire prerequisite map contains any directed cycle.
  static bool hasCycle(Map<String, Set<String>> prerequisitesByConcept) {
    const unvisited = 0;
    const visiting = 1;
    const visited = 2;
    final state = <String, int>{};

    bool dfs(String node) {
      state[node] = visiting;
      for (final prereq in prerequisitesByConcept[node] ?? const <String>{}) {
        final nextState = state[prereq] ?? unvisited;
        if (nextState == visiting) return true;
        if (nextState == unvisited && dfs(prereq)) return true;
      }
      state[node] = visited;
      return false;
    }

    for (final node in prerequisitesByConcept.keys) {
      if ((state[node] ?? unvisited) == unvisited && dfs(node)) {
        return true;
      }
    }
    return false;
  }
}
