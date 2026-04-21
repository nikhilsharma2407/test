window.initTopology = function (networkId, data) {
  // REVIEW: Inconsistent use of var/let/const throughout this file. Suggest standardizing on const/let.
  // REVIEW: `networkId` parameter is passed but never actually used.
  // Fix: Remove the unused `networkId` parameter from the function signature, or use it if needed for future functionality
  const devices = {};

  function render(data) {
    // REVIEW: Remove commented-out debugger statement - debugging artifacts should be cleaned up before committing code.
    // debugger
    
    // REVIEW: `graph` lacks a variable declaration (var/let/const), so it accidentally leaks into the global window scope.
    // FIX 1: Build a Set of all edge target IDs upfront for O(1) membership
    // checks. The original code used a nested loop (O(N * E)) — for every node
    // it scanned every edge to see if that node was a target. A Set reduces
    // this phase to O(E) to build + O(N) to query = O(N + E) overall.
    const targetIds = new Set(data.edges.map(e => e.target));
    
    // FIX 2: Use 'let' to keep 'graph' scoped to this function.
    // The original 'graph = []' (no var/let/const) creates an implicit global
    // variable. On repeated render() calls this stale global could accumulate
    // or corrupt state in unexpected ways.
    
    // ORIGINAL ISSUE: The code used a nested loop with a 'sentinel' flag:
    //   for each node, loop through ALL edges to check if node.id == edge.target
    //   This was O(N * E) complexity - very slow for large networks.
    // FIX: Pre-build a Set of target IDs (done above), then use O(1) Set.has()
    //   to check if each node is a root. Total complexity: O(N + E) instead of O(N * E).
    let graph = [];
    
    // FIX 5: Build an adjacency list for O(1) child lookups during traversal.
    // The previous code looped over all edges (O(E)) for every node (O(N)),
    // making traversal O(N * E). An adjacency list makes finding children O(N + E).
    const childrenBySource = {};
    for (let i = 0; i < data.edges.length; i++) {
      const edge = data.edges[i];
      if (!childrenBySource[edge.source]) {
        childrenBySource[edge.source] = [];
      }
      childrenBySource[edge.source].push(devices[edge.target]);
    }
    
    // FIX 3: Identify root nodes (nodes not targeted by any edge) efficiently.
    // ORIGINAL ISSUE: The code used a nested loop with a 'sentinel' flag:
    //   for each node, loop through ALL edges to check if node.id == edge.target
    //   This was O(N * E) complexity - very slow for large networks.
    // FIX: Pre-build a Set of target IDs (done above), then use O(1) Set.has()
    //   to check if each node is a root. Total complexity: O(N + E) instead of O(N * E).
    // REVIEW: Prefer strict equality (===) over loose equality (==) to avoid unexpected type coercion.
    for (let i = 0; i < data.nodes.length; i++) {
      // O(1) Set lookup replaces the O(E) inner sentinel loop.
      if (!targetIds.has(data.nodes[i].id)) {
        graph.push(data.nodes[i]);
      }
    }
    
    // REVIEW: If a node has an unrecognized status, getCssForNode returns `undefined`.
    // Passing undefined to `.css(undefined)` silently does nothing, but you should return a safe fallback like {}.
    // FIX 6: Render performance: utilize native DOM element creation instead of
    // jQuery wrapper objects ($("<tr>"), $("<td>")). creating thousands of jQuery 
    // objects in a loop introduces massive memory overhead and slows down rendering.
    // Native DOM API is much faster and avoids string injection vulnerabilities.
    // Using DocumentFragment to batch DOM insertions - single reflow instead of N reflows.
    const table = document.createElement("table");
    const tbody = document.createElement("tbody");
    const fragment = document.createDocumentFragment();
    
    for (let i = 0; i < graph.length; i++) {
      // REVIEW: PERFORMANCE - getDistanceFromRoot traverses the edges list (O(n)). Calling it for 
      // every node makes this render loop O(n^2). You can avoid this by tracking the depth 
      // explicitly during your stack traversal (e.g. pushing/popping arrays like `[node, depth]`).
      // FIX 3: Track depth inline on the DFS stack instead of calling
      // util.getDistanceFromRoot() for every node. That function re-walks all
      // edges from scratch each call (O(E)), making the original while-loop
      // O(N * E) in total. By carrying depth as part of the stack entry we get
      // depth for free as a side-effect of the traversal — O(1) per node.
      // DFS Implementation (current):
      // Uses .pop() to get last element - processes depth-first (complete branches)
      // Simpler but may scatter nodes at same depth throughout output
      let connections = [{ node: graph[i], depth: 0 }];
      while (connections.length > 0) {
        let { node: currentNode, depth: hops } = connections.pop();
        
        // REVIEW: Use === here instead of ==.
        // REVIEW: BUG - DFS Ordering. You are pushing children onto the stack in forward order,
        // which means the last child ends up on top of the stack and gets popped/processed first.
        // This reverses the expected sibling output. Push children in reverse order to fix this.
        // O(1) adjacency lookup replaces the deep O(E) edge matching loop
        const children = childrenBySource[currentNode.id] || [];
        for (let j = 0; j < children.length; j++) {
          connections.push({ node: children[j], depth: hops + 1 });
        }
        
        const row = document.createElement("tr");
        const col1 = document.createElement("td");
        // FIX 4: Use String.repeat() instead of a loop that appends one "-"
        // at a time. Each '+' on an immutable string allocates a brand-new
        // string. repeat() produces the same result in a single efficient operation.
        col1.textContent = "-".repeat(hops);
        
        const col2 = document.createElement("td");
        col2.textContent = currentNode.type;
        
        const col3 = document.createElement("td");
        col3.textContent = currentNode.label;
        
        const col4 = document.createElement("td");
        col4.textContent = currentNode.status;
        const css = util.getCssForNode(currentNode.status);
        if (css && css.color) {
          col4.style.color = css.color;
        }
        
        row.appendChild(col1);
        row.appendChild(col2);
        row.appendChild(col3);
        row.appendChild(col4);
        fragment.appendChild(row);
      }
    }
    
    tbody.appendChild(fragment);
    table.appendChild(tbody);
    document.getElementById("App").innerHTML = "";
    document.getElementById("App").appendChild(table);
  }

  data.nodes.forEach((node) => {
    devices[node.id] = node;
  });

  render(data);
}
