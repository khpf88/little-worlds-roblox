local ProjectProgress = {}
ProjectProgress.MILESTONE_THRESHOLDS = { 4, 10, 15 }

local validCategories = { create = true, discover = true, help = true }

function ProjectProgress.newState()
    return {
        total = 0,
        stage = 0,
        categories = { create = 0, discover = 0, help = 0 },
        consumedActions = {},
        contributors = {},
    }
end

function ProjectProgress.recordContribution(state, userId, actionId, category)
    if type(userId) ~= "number" or userId <= 0 then
        return { accepted = false, reason = "invalid-player" }
    end
    if type(actionId) ~= "string" or #actionId == 0 or #actionId > 80 then
        return { accepted = false, reason = "invalid-action" }
    end
    if not validCategories[category] then
        return { accepted = false, reason = "invalid-category" }
    end
    if state.consumedActions[actionId] then
        return { accepted = false, reason = "already-completed" }
    end

    local previousStage = state.stage
    state.consumedActions[actionId] = true
    state.total += 1
    state.categories[category] += 1
    local contributorKey = tostring(userId)
    state.contributors[contributorKey] = (state.contributors[contributorKey] or 0) + 1

    for stage, threshold in ipairs(ProjectProgress.MILESTONE_THRESHOLDS) do
        if state.total >= threshold then
            state.stage = stage
        end
    end

    return {
        accepted = true,
        total = state.total,
        stage = state.stage,
        milestoneReached = state.stage > previousStage,
        category = category,
    }
end

return ProjectProgress
