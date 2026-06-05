
class GroupsController < ApplicationController
    def index
        @groups = ["Group 1", "Group 2", "Group 3"]
    end
end