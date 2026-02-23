-- HL1 Graphics Mode - Cliente
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- 🔻 Ajustes de iluminación estilo 1998
Lighting.Technology = Enum.Technology.Compatibility
Lighting.GlobalShadows = false
Lighting.Brightness = 1
Lighting.EnvironmentDiffuseScale = 0
Lighting.EnvironmentSpecularScale = 0
Lighting.FogColor = Color3.fromRGB(120, 120, 120)
Lighting.FogStart = 10
Lighting.FogEnd = 120

-- Eliminar efectos modernos
for _, v in pairs(Lighting:GetChildren()) do
	if v:IsA("BloomEffect") 
	or v:IsA("SunRaysEffect") 
	or v:IsA("ColorCorrectionEffect")
	or v:IsA("DepthOfFieldEffect")
	or v:IsA("Atmosphere") then
		v:Destroy()
	end
end

-- 🔻 Bajar calidad de materiales y texturas
for _, obj in pairs(workspace:GetDescendants()) do
	if obj:IsA("BasePart") then
		obj.Material = Enum.Material.Plastic
		obj.Reflectance = 0
		obj.CastShadow = false
	end
	
	if obj:IsA("Decal") or obj:IsA("Texture") then
		obj.Transparency = 0.2
	end
end

-- 🔻 Forzar gráficos bajos del usuario
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

-- 🔻 Cámara estilo rígida vieja
local camera = workspace.CurrentCamera
camera.FieldOfView = 75

-- Pequeño efecto "temblor leve retro"
game:GetService("RunService").RenderStepped:Connect(function()
	camera.CFrame = camera.CFrame * CFrame.new(0, 0, 0)
end)

print("HL1 MODE ACTIVATED")
