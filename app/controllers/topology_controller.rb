class TopologyController < ApplicationController
  def index
  respond_to do |format|
    format.html {
      render
    }
    format.json {
      render json: {
          nodes: [
            {id: 1, label: "A"},
            {id: 2, label: "B"},
            {id: 3, label: "C"},
            {id: 4, label: "D"},
            {id: 5, label: "E"},
            {id: 6, label: "F"},
            {id: 7, label: "G"},
            {id: 8, label: "H"},
          ],
          edges: [
            {nodes: [1, 2], label: "one"},
            {nodes: [1, 5], label: "two"},
            {nodes: [2, 3], label: "three"},
            {nodes: [2, 4], label: "four"},
            {nodes: [2, 6], label: "five"},
            {nodes: [3, 7], label: "six"},
            {nodes: [3, 8], label: "seven"},
          ],
        }
      }
    end
  end
end
