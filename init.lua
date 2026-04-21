if getgenv().VoxelSetting then
    return
end

getgenv().VoxelSetting = true

getgenv().VoxelSAS = {
    execution = "VoxelRemake",
    version = "1.0.0",
    agent = "VoxelRemake-Internal",
    website = "https://raw.githubusercontent.com/NittarPP/VoxelRemake/refs/heads/main/"
}

getgenv().getexecutorname = function()
    return getgenv().VoxelSAS.execution
end

getgenv().identifyexecutor = function()
    return getgenv().VoxelSAS.execution, getgenv().VoxelSAS.version
end

local oldrequest = request

getgenv().request = function(req)
    if type(req) == "table" then
        req.Headers = req.Headers or {}
        req.Headers["User-Agent"] = getgenv().VoxelSAS.agent
    end

    return oldrequest(req)
end

