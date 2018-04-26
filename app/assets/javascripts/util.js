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
  }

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
