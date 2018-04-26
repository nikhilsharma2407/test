window.initTopology = function (networkId, data) {
  const devices = {};

  function render(data) {
    var table = $("<table>");
    // debugger
    graph = [];
    for (var i = 0; i < data.nodes.length; i++) {
      var sentinel = true;
      for (var j = 0; j < data.edges.length; j++) {
        if (data.edges[j].target == data.nodes[i].id) {
          sentinel = false;
        }
      }
      if (sentinel) {
        graph.push(data.nodes[i]);
      }
    }
    for (var i = 0; i < graph.length; i++) {
      let connections = [graph[i]];
      while (connections.length > 0) {
        let currentNode = connections.pop();
        for (var j = 0; j < data.edges.length; j++) {
          if (data.edges[j].source == currentNode.id) {
            connections.push(devices[data.edges[j].target]);
          }
        }
        var row = $("<tr>");
        var col1 = $("<td>");
        var str = "";
        const hops = util.getDistanceFromRoot(data.edges, devices, currentNode);
        for (var j = 0; j < hops; j++) {
          str = str + ("-");
        }
        col1.text(str);
        var col2 = $("<td>").text(currentNode.type);
        var col3 = $("<td>").text(currentNode.label);
        var col4 = $("<td>").text(currentNode.status);
        col4.css(util.getCssForNode(currentNode.status));
        row.append(col1);
        row.append(col2);
        row.append(col3);
        row.append(col4);
        table.append(row);
      }
    }
    $("#App").html(table);
  }

  data.nodes.forEach((node) => {
    devices[node.id] = node;
  });

  render(data);
}
