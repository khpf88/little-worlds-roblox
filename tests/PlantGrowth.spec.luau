local PlantGrowth = require(game.ServerScriptService.Server.PlantGrowth)

return function()
    describe("PlantGrowth", function()
        it("starts as a small seedling", function()
            local state = PlantGrowth.newState()
            local stage = PlantGrowth.getStage(state.stage)
            expect(state.waterings).to.equal(0)
            expect(stage.name).to.equal("Seedling")
            expect(stage.scale).to.equal(0.55)
        end)

        it("advances one visible stage for each accepted watering", function()
            local state = PlantGrowth.newState()
            local first = PlantGrowth.recordWatering(state)
            local second = PlantGrowth.recordWatering(state)
            local third = PlantGrowth.recordWatering(state)

            expect(first.stage).to.equal(2)
            expect(second.stage).to.equal(3)
            expect(third.stage).to.equal(4)
            expect(PlantGrowth.getStage(state.stage).name).to.equal("In Bloom")
        end)

        it("keeps the flower fully grown while allowing later watering", function()
            local state = PlantGrowth.newState()
            for _ = 1, 3 do
                PlantGrowth.recordWatering(state)
            end

            local later = PlantGrowth.recordWatering(state)
            expect(later.stage).to.equal(4)
            expect(later.stageChanged).to.equal(false)
            expect(later.fullyGrown).to.equal(true)
            expect(later.waterings).to.equal(4)
        end)
    end)
end
