const assert = require("assert");
const util = require("../app/assets/javascripts/util.js");

// REVIEW: Testing is currently very sparse. To ensure robustness, please add tests for:
// 1. getCssForNode covering "alerting", "bad", and unknown statuses.
// 2. getDistanceFromRoot covering a root node, child node, grandchild node, and a disconnected node.
// 3. Smoke tests for the core `window.initTopology` logic in topology.js to catch bugs like the BFS/DFS rendering order issue.
// Fix: Add comprehensive test coverage:
// describe("getCssForNode", function() {
//   it("returns green for good status", function() {
//     assert.deepEqual(util.getCssForNode("good"), { color: "green" });
//   });
//   it("returns yellow for alerting status", function() {
//     assert.deepEqual(util.getCssForNode("alerting"), { color: "yellow" });
//   });
//   it("returns red for bad status", function() {
//     assert.deepEqual(util.getCssForNode("bad"), { color: "red" });
//   });
//   it("returns empty object for unknown status", function() {
//     assert.deepEqual(util.getCssForNode("unknown"), {});
//   });
// });
describe("getCssForNode", function() {
  it("returns the css for the node", function() {
    const css = util.getCssForNode("good");
    assert.equal(css.color, "green")
  });
});
