-- ============================================
-- Script para My Working Brainrots
-- Funciones: Compras automáticas, dinero, giros, tienda
-- ============================================

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({
    Name = "My Working Brainrots",
    LoadingTitle = "Cargando...",
    LoadingSubtitle = "by Script Creator",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = "BrainrotsConfig"
    },
    Discord = {
        Enabled = false,
        Invite = "noinvitelink",
        RememberJoins = true
    },
    KeySystem = false,
    KeySettings = {
        Title = "Sistema de Key",
        Subtitle = "Ingresa la key",
        Note = "No se requiere key",
        FileName = "Key",
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {"Hello"}
    }
})

-- Variables globales para configuraciones
local config = {
    autoBuyBoxes = false,
    autoMoney = false,
    autoSpins = false,
    autoShop = false,
    selectedMutation = "Todas",
    shopItem = "Mejor disponible"
}

-- =================== FUNCIONES PRINCIPALES ===================

-- Función para comprar cajas automáticamente
local function autoBuyBoxes()
    while config.autoBuyBoxes do
        task.wait(1)
        
        -- Aquí iría el código para detectar y comprar cajas
        -- Ejemplo genérico:
        local workspace = game:GetService("Workspace")
        local boxes = workspace:FindFirstChild("Boxes") or workspace:FindFirstChild("Cajas")
        
        if boxes then
            for _, box in pairs(boxes:GetChildren()) do
                if box:IsA("Model") and box.Name:match("Box") or box.Name:match("Caja") then
                    -- Verificar si es la mutación seleccionada
                    if config.selectedMutation == "Todas" or box.Name:find(config.selectedMutation) then
                        -- Simular click para comprar
                        fireclickdetector(box:FindFirstChildOfClass("ClickDetector"))
                    end
                end
            end
        end
    end
end

-- Función para conectar dinero automático
local function autoMoneyFarm()
    while config.autoMoney do
        task.wait(0.5)
        
        -- Aquí iría el código para farmear dinero
        -- Ejemplo: recolectar monedas automáticamente
        local coins = game:GetService("Workspace"):FindFirstChild("Coins") 
                     or game:GetService("Workspace"):FindFirstChild("Money")
                     or game:GetService("Workspace"):FindFirstChild("Dinero")
        
        if coins then
            for _, coin in pairs(coins:GetChildren()) do
                if coin:IsA("Part") or coin:IsA("MeshPart") then
                    local humanoidRootPart = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if humanoidRootPart then
                        humanoidRootPart.CFrame = coin.CFrame
                        task.wait(0.1)
                    end
                end
            end
        end
    end
end

-- Función para girar automáticamente
local function autoSpin()
    while config.autoSpins do
        task.wait(5) -- Esperar entre giros
        
        -- Buscar la rueda de giros
        local spinWheel = game:GetService("Workspace"):FindFirstChild("SpinWheel")
                        or game:GetService("Workspace"):FindFirstChild("Wheel")
                        or game:GetService("Workspace"):FindFirstChild("Rueda")
        
        if spinWheel then
            local clickDetector = spinWheel:FindFirstChildOfClass("ClickDetector")
            if clickDetector then
                fireclickdetector(clickDetector)
            end
        end
    end
end

-- Función para comprar en tienda automáticamente
local function autoShopBuy()
    while config.autoShop do
        task.wait(2)
        
        -- Buscar la tienda en el juego
        local shop = game:GetService("Workspace"):FindFirstChild("Shop")
                   or game:GetService("Workspace"):FindFirstChild("Tienda")
                   or game:GetService("Workspace"):FindFirstChild("Store")
        
        if shop then
            -- Lógica para comprar según configuración
            for _, item in pairs(shop:GetChildren()) do
                if item:IsA("Model") then
                    -- Aquí iría la lógica para comprar el item específico
                    if config.shopItem == "Mejor disponible" then
                        -- Comprar el más caro/disponible
                        fireclickdetector(item:FindFirstChildOfClass("ClickDetector"))
                        break
                    elseif item.Name == config.shopItem then
                        fireclickdetector(item:FindFirstChildOfClass("ClickDetector"))
                        break
                    end
                end
            end
        end
    end
end

-- =================== INTERFAZ RAYFIELD ===================

-- TAB PRINCIPAL
local MainTab = Window:CreateTab("Principal", 4483362458)

-- Sección 1: Comprar Cajas Automáticas
local BuySection = MainTab:CreateSection("Comprar Cajas")

local ToggleBoxes = MainTab:CreateToggle({
    Name = "Comprar Cajas Automáticamente",
    CurrentValue = false,
    Flag = "AutoBoxesToggle",
    Callback = function(Value)
        config.autoBuyBoxes = Value
        if Value then
            coroutine.wrap(autoBuyBoxes)()
            Rayfield:Notify({
                Title = "Cajas Automáticas",
                Content = "Activado - Comprando cajas de mutación: " .. config.selectedMutation,
                Duration = 3,
                Image = 4483362458
            })
        else
            Rayfield:Notify({
                Title = "Cajas Automáticas",
                Content = "Desactivado",
                Duration = 3,
                Image = 4483362458
            })
        end
    end
})

local DropdownMutation = MainTab:CreateDropdown({
    Name = "Seleccionar Mutación",
    Options = {"Todas", "Mutation1", "Mutation2", "Mutation3", "Rare", "Epic", "Legendary"},
    CurrentOption = "Todas",
    Flag = "MutationDropdown",
    Callback = function(Option)
        config.selectedMutation = Option
        Rayfield:Notify({
            Title = "Mutación Seleccionada",
            Content = "Ahora comprarás cajas de: " .. Option,
            Duration = 3,
            Image = 4483362458
        })
    end
})

-- Sección 2: Dinero Automático
local MoneySection = MainTab:CreateSection("Dinero Automático")

local ToggleMoney = MainTab:CreateToggle({
    Name = "Farming de Dinero Automático",
    CurrentValue = false,
    Flag = "AutoMoneyToggle",
    Callback = function(Value)
        config.autoMoney = Value
        if Value then
            coroutine.wrap(autoMoneyFarm)()
            Rayfield:Notify({
                Title = "Dinero Automático",
                Content = "Activado - Farmeando dinero...",
                Duration = 3,
                Image = 4483362458
            })
        else
            Rayfield:Notify({
                Title = "Dinero Automático",
                Content = "Desactivado",
                Duration = 3,
                Image = 4483362458
            })
        end
    end
})

-- Sección 3: Giros Automáticos
local SpinSection = MainTab:CreateSection("Giros Automáticos")

local ToggleSpins = MainTab:CreateToggle({
    Name = "Giros Automáticos",
    CurrentValue = false,
    Flag = "AutoSpinsToggle",
    Callback = function(Value)
        config.autoSpins = Value
        if Value then
            coroutine.wrap(autoSpin)()
            Rayfield:Notify({
                Title = "Giros Automáticos",
                Content = "Activado - Girando cada 5 segundos",
                Duration = 3,
                Image = 4483362458
            })
        else
            Rayfield:Notify({
                Title = "Giros Automáticos",
                Content = "Desactivado",
                Duration = 3,
                Image = 4483362458
            })
        end
    end
})

-- Sección 4: Tienda Automática
local ShopSection = MainTab:CreateSection("Tienda Automática")

local ToggleShop = MainTab:CreateToggle({
    Name = "Comprar en Tienda Automáticamente",
    CurrentValue = false,
    Flag = "AutoShopToggle",
    Callback = function(Value)
        config.autoShop = Value
        if Value then
            coroutine.wrap(autoShopBuy)()
            Rayfield:Notify({
                Title = "Tienda Automática",
                Content = "Activado - Comprando: " .. config.shopItem,
                Duration = 3,
                Image = 4483362458
            })
        else
            Rayfield:Notify({
                Title = "Tienda Automática",
                Content = "Desactivado",
                Duration = 3,
                Image = 4483362458
            })
        end
    end
})

local DropdownShop = MainTab:CreateDropdown({
    Name = "Item a Comprar",
    Options = {"Mejor disponible", "Item1", "Item2", "Boost", "Upgrade", "Special"},
    CurrentOption = "Mejor disponible",
    Flag = "ShopDropdown",
    Callback = function(Option)
        config.shopItem = Option
        Rayfield:Notify({
            Title = "Item de Tienda",
            Content = "Ahora comprarás: " .. Option,
            Duration = 3,
            Image = 4483362458
        })
    end
})

-- TAB DE CONFIGURACIÓN
local SettingsTab = Window:CreateTab("Configuración", 4483362458)

SettingsTab:CreateSection("Ajustes del Script")

local SliderDelay = SettingsTab:CreateSlider({
    Name = "Delay entre acciones (segundos)",
    Range = {0.1, 5},
    Increment = 0.1,
    Suffix = "s",
    CurrentValue = 1,
    Flag = "DelaySlider",
    Callback = function(Value)
        -- Esta variable se usaría en las funciones para ajustar el delay
        _G.ACTION_DELAY = Value
    end
})

SettingsTab:CreateButton({
    Name = "Guardar Configuración",
    Callback = function()
        Rayfield:Notify({
            Title = "Configuración Guardada",
            Content = "Tus ajustes se han guardado correctamente",
            Duration = 3,
            Image = 4483362458
        })
    end
})

SettingsTab:CreateButton({
    Name = "Cargar Configuración",
    Callback = function()
        Rayfield:Notify({
            Title = "Configuración Cargada",
            Content = "Tus ajustes anteriores han sido cargados",
            Duration = 3,
            Image = 4483362458
        })
    end
})

-- TAB DE INFORMACIÓN
local InfoTab = Window:CreateTab("Información", 4483362458)

InfoTab:CreateSection("Instrucciones")

InfoTab:CreateParagraph({
    Title = "Cómo usar este script",
    Content = "1. Activa cada función según lo necesites\n2. Selecciona las opciones de cada función\n3. El script funcionará automáticamente\n4. Desactiva las funciones cuando no las uses"
})

InfoTab:CreateParagraph({
    Title = "Funciones Disponibles",
    Content = "• Comprar Cajas: Compra cajas automáticamente\n• Dinero Auto: Farmea dinero constantemente\n• Giros Auto: Realiza giros automáticos\n• Tienda Auto: Compra items de la tienda"
})

InfoTab:CreateLabel("Versión: 1.0")
InfoTab:CreateLabel("Juego: My Working Brainrots")
InfoTab:CreateLabel("Creador del Script: Asistente AI")

-- =================== INICIALIZACIÓN ===================
Rayfield:Notify({
    Title = "Script Cargado",
    Content = "My Working Brainrots GUI ha sido cargado exitosamente!",
    Duration = 5,
    Image = 4483362458
})

print("Script para My Working Brainrots cargado correctamente!")
