const assert = require("assert");
const util = require("../app/assets/javascripts/util.js");

describe("getCssForNode", function() {
  it("returns the css for the node", function() {
    const css = util.getCssForNode("good");
    assert.equal(css.color, "green")
  });
});
