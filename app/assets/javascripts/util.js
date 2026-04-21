(function() {
  let util = {};

  util.getCssForNode = function(nodeStatus) {
    if (nodeStatus === "good") {
      return { color: "green" };
    }

    if (nodeStatus === "alerting") {
      return { color: "yellow" };
    }

    if (nodeStatus === "bad") {
      return { color: "red" };
    }
    
    // REVIEW: BUG - If an unknown status is passed, this function implicitly returns `undefined`.
    // It should return a safe fallback (e.g., an empty object `{}`) so callers can safely pass the result to jQuery.
    // Fix: Add a return statement at the end: return {};
    return {};
  }

  // REVIEW: Note that if we optimize the DFS traversal in topology.js to track depth on the stack 
  // to avoid O(n^2) performance, this function will no longer be needed and can be safely removed.
  util.getDistanceFromRoot = function(edges, devices, node) {
    let hops = 0;
    let currentHop = node;
    let stillHopping = true;
    while (stillHopping) {
      stillHopping = false;
      for (var i = 0; i < edges.length && !stillHopping; i++) {
        if (edges[i].target === currentHop.id) {
          hops += 1;
          currentHop = devices[edges[i].source];
          stillHopping = true;
        }
      }
    }

    return hops
  }

  if (typeof module !== 'undefined' && typeof module.exports !== 'undefined') {
    module.exports = util;
  } else {
    window.util = util;
  }
})();
