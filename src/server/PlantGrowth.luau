local PlantGrowth = {}

local stages = {
    { name = "Seedling", scale = 0.55 },
    { name = "Young Plant", scale = 0.8 },
    { name = "Growing", scale = 1.05 },
    { name = "In Bloom", scale = 1.3 },
}

function PlantGrowth.newState()
    return {
        waterings = 0,
        stage = 1,
    }
end

function PlantGrowth.getStage(stage)
    return stages[math.clamp(math.floor(stage), 1, #stages)]
end

function PlantGrowth.recordWatering(state)
    state.waterings += 1
    local previousStage = state.stage
    state.stage = math.min(#stages, state.waterings + 1)

    return {
        accepted = true,
        waterings = state.waterings,
        stage = state.stage,
        stageChanged = state.stage > previousStage,
        fullyGrown = state.stage == #stages,
    }
end

return PlantGrowth
