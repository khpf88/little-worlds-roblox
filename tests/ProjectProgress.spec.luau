local ProjectProgress = require(game.ServerScriptService.Server.ProjectProgress)

return function()
    describe("ProjectProgress", function()
        it("records a contribution against the server-owned player id", function()
            local state = ProjectProgress.newState()
            local result = ProjectProgress.recordContribution(state, 101, "plant-plot-1", "create")
            expect(result.accepted).to.equal(true)
            expect(state.total).to.equal(1)
            expect(state.categories.create).to.equal(1)
            expect(state.contributors["101"]).to.equal(1)
        end)

        it("rejects replay of the same world action", function()
            local state = ProjectProgress.newState()
            ProjectProgress.recordContribution(state, 101, "plant-plot-1", "create")
            local duplicate = ProjectProgress.recordContribution(state, 202, "plant-plot-1", "create")
            expect(duplicate.accepted).to.equal(false)
            expect(duplicate.reason).to.equal("already-completed")
            expect(state.total).to.equal(1)
        end)

        it("rejects invalid categories and malformed action identifiers", function()
            local state = ProjectProgress.newState()
            local badCategory = ProjectProgress.recordContribution(state, 101, "seed-1", "reward")
            local badAction = ProjectProgress.recordContribution(state, 101, "", "discover")
            expect(badCategory.reason).to.equal("invalid-category")
            expect(badAction.reason).to.equal("invalid-action")
            expect(state.total).to.equal(0)
        end)

        it("advances a milestone at its configured threshold", function()
            local state = ProjectProgress.newState()
            local result
            for index = 1, 4 do
                result = ProjectProgress.recordContribution(state, 100 + index, "action-" .. index, "create")
            end
            expect(result.milestoneReached).to.equal(true)
            expect(state.stage).to.equal(1)
            local nextResult = ProjectProgress.recordContribution(state, 200, "action-5", "help")
            expect(nextResult.milestoneReached).to.equal(false)
            expect(state.stage).to.equal(1)
        end)

        it("can advance to a later stage when several actions have been accepted", function()
            local state = ProjectProgress.newState()
            for index = 1, 10 do
                ProjectProgress.recordContribution(state, 300, "batch-" .. index, "discover")
            end
            expect(state.total).to.equal(10)
            expect(state.stage).to.equal(2)
        end)

        it("accepts distinct repeatable watering cycles for the same garden plot", function()
            local state = ProjectProgress.newState()
            for cycle = 1, 3 do
                local result = ProjectProgress.recordContribution(state, 101, "water-plot-1-cycle-" .. cycle, "help")
                expect(result.accepted).to.equal(true)
            end
            local replay = ProjectProgress.recordContribution(state, 101, "water-plot-1-cycle-3", "help")
            expect(replay.accepted).to.equal(false)
            expect(replay.reason).to.equal("already-completed")
            expect(state.total).to.equal(3)
            expect(state.categories.help).to.equal(3)
            expect(state.contributors["101"]).to.equal(3)
        end)

        it("continues accepting contributions after the final visual milestone", function()
            local state = ProjectProgress.newState()
            for index = 1, 20 do
                ProjectProgress.recordContribution(state, 400, "ongoing-" .. index, "help")
            end
            expect(state.total).to.equal(20)
            expect(state.stage).to.equal(3)
            expect(state.contributors["400"]).to.equal(20)
        end)
    end)
end
