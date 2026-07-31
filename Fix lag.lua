-- =====================================================
-- NVB HUP X KHANG : MAX INVISIBLE FIX LAG (100% TRONG SUỐT)
-- =====================================================
local success, Rayfield = pcall(function()
    return loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
end)

if not success or not Rayfield then
    Rayfield = loadstring(game:HttpGet('https://raw.githubusercontent.com/SiriusMenu/Rayfield/main/source.lua'))()
end

local Window = Rayfield:CreateWindow({
   Name = "NVB HUP Max Invisible",
   LoadingTitle = "Dang bat che do vo hinh...",
   LoadingSubtitle = "by NVB Team",
   ConfigurationSaving = { Enabled = false }
})

local Tab = Window:CreateTab("Fix Lag Max", 4483345998)
local Lighting = game:GetService("Lighting")
local Terrain = workspace:FindFirstChildOfClass("Terrain")

local function maxInvisibleFix()
    task.spawn(function()
        -- 1. Tắt toàn bộ ánh sáng và hiệu ứng nặng
        pcall(function()
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 9e9
            Lighting.Brightness = 1
            for _, v in pairs(Lighting:GetChildren()) do
                if v:IsA("PostEffect") or v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("SunRaysEffect") then
                    v.Enabled = false
                end
            end
            settings():GetService("RenderSettings").QualityLevel = Enum.QualityLevel.Level01
        end)
        
        task.wait(0.5)

        -- 2. Biến nước thành vô hình
        pcall(function()
            if Terrain then
                Terrain.WaterWaveSize = 0
                Terrain.WaterWaveSpeed = 0
                Terrain.WaterReflectance = 0
                Terrain.WaterTransparency = 1
            end
        end)

        -- 3. Làm trong suốt hoàn toàn (1) nhưng GIỮ NGUYÊN va chạm để đứng lên được
        local descendants = workspace:GetDescendants()
        local batchSize = 100
        
        for i = 1, #descendants, batchSize do
            pcall(function()
                for j = i, math.min(i + batchSize - 1, #descendants) do
                    local v = descendants[j]
                    if v:IsA("BasePart") or v:IsA("UnionOperation") or v:IsA("MeshPart") then
                        v.Material = Enum.Material.SmoothPlastic
                        v.Reflectance = 0
                        -- Đặt Transparency = 1 để mất hút hoàn toàn không thấy gì
                        v.Transparency = 1 
                        -- Vẫn giữ nguyên CanCollide để bạn không bị rơi xuống hư vô!
                    elseif v:IsA("ParticleEmitter") or v:IsA("Fire") or v:IsA("Smoke") or v:IsA("Sparkles") or v:IsA("Decal") or v:IsA("Texture") then
                        v.Enabled = false
                    end
                end
            end)
            task.wait(0.1) -- Xử lý chậm rãi, mượt mà không giật máy
        end
    end)
end

Tab:CreateButton({
   Name = "Kich Hoat Vo Hinh 100% (Cham & Muot)",
   Callback = function()
       maxInvisibleFix()
       Rayfield:Notify({
          Title = "Da bat Vo Hinh!",
          Content = "Dang lam bien mat moi thu tu tu...",
          Duration = 4,
       })
   end,
})

-- Tự động chạy khi bật script
maxInvisibleFix()

Rayfield:Notify({
   Title = "NVB Max Invisible Active!",
   Content = "Da khoi dong che do trong suot tuyet doi!",
   Duration = 5,
})
