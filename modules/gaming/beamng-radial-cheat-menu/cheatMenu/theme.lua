-- CheatMenu ImGui theme helpers (extracted from cheatMenuu.lua)
local M = {}
local im = ui_imgui
local defaultStyleBackup = nil
local isBackupCreated = false

local pushedColorsCount = 0

-- Таблица кастомных цветовых схем (включая Dark, Light и Classic для изоляции окна)
local themes = {
    [1] = { -- Dark Theme
        {im.Col_Text, 0.90, 0.90, 0.90, 1.00},
        {im.Col_WindowBg, 0.06, 0.06, 0.06, 0.94},
        {im.Col_FrameBg, 0.16, 0.29, 0.48, 0.54},
        {im.Col_FrameBgHovered, 0.26, 0.59, 0.98, 0.40},
        {im.Col_FrameBgActive, 0.26, 0.59, 0.98, 0.67},
        {im.Col_TitleBg, 0.04, 0.04, 0.04, 1.00},
        {im.Col_TitleBgActive, 0.18, 0.35, 0.58, 1.00},
        {im.Col_Button, 0.26, 0.59, 0.98, 0.40},
        {im.Col_ButtonHovered, 0.26, 0.59, 0.98, 1.00},
        {im.Col_ButtonActive, 0.06, 0.53, 0.98, 1.00},
        {im.Col_Header, 0.26, 0.59, 0.98, 0.31},
        {im.Col_HeaderHovered, 0.26, 0.59, 0.98, 0.80},
        {im.Col_HeaderActive, 0.26, 0.59, 0.98, 1.00},
        {im.Col_SliderGrab, 0.24, 0.52, 0.88, 1.00},
        {im.Col_SliderGrabActive, 0.26, 0.59, 0.98, 1.00},
        {im.Col_Tab, 0.18, 0.35, 0.58, 0.86},
        {im.Col_TabHovered, 0.26, 0.59, 0.98, 0.80},
        {im.Col_TabActive, 0.20, 0.41, 0.68, 1.00},
        {im.Col_CheckMark, 0.26, 0.59, 0.98, 1.00}
    },
    [2] = { -- Light Theme
        {im.Col_Text, 0.00, 0.00, 0.00, 1.00},
        {im.Col_WindowBg, 0.94, 0.94, 0.94, 1.00},
        {im.Col_FrameBg, 1.00, 1.00, 1.00, 1.00},
        {im.Col_FrameBgHovered, 0.26, 0.59, 0.98, 0.40},
        {im.Col_FrameBgActive, 0.26, 0.59, 0.98, 0.67},
        {im.Col_TitleBg, 0.96, 0.96, 0.96, 1.00},
        {im.Col_TitleBgActive, 0.82, 0.82, 0.82, 1.00},
        {im.Col_Button, 0.26, 0.59, 0.98, 0.40},
        {im.Col_ButtonHovered, 0.26, 0.59, 0.98, 1.00},
        {im.Col_ButtonActive, 0.06, 0.53, 0.98, 1.00},
        {im.Col_Header, 0.26, 0.59, 0.98, 0.31},
        {im.Col_HeaderHovered, 0.26, 0.59, 0.98, 0.80},
        {im.Col_HeaderActive, 0.26, 0.59, 0.98, 1.00},
        {im.Col_SliderGrab, 0.26, 0.59, 0.98, 0.78},
        {im.Col_SliderGrabActive, 0.26, 0.59, 0.98, 1.00},
        {im.Col_Tab, 0.82, 0.82, 0.82, 0.86},
        {im.Col_TabHovered, 0.26, 0.59, 0.98, 0.80},
        {im.Col_TabActive, 0.70, 0.70, 0.70, 1.00},
        {im.Col_CheckMark, 0.26, 0.59, 0.98, 1.00}
    },
    [3] = { -- Classic Theme
        {im.Col_Text, 0.90, 0.90, 0.90, 1.00},
        {im.Col_WindowBg, 0.00, 0.00, 0.00, 0.85},
        {im.Col_FrameBg, 0.80, 0.80, 0.80, 0.30},
        {im.Col_FrameBgHovered, 0.80, 0.80, 0.80, 0.40},
        {im.Col_FrameBgActive, 0.80, 0.80, 0.80, 0.60},
        {im.Col_TitleBg, 0.50, 0.50, 0.50, 0.45},
        {im.Col_TitleBgActive, 0.50, 0.50, 0.50, 0.80},
        {im.Col_Button, 0.50, 0.50, 0.50, 0.60},
        {im.Col_ButtonHovered, 0.50, 0.50, 0.50, 0.80},
        {im.Col_ButtonActive, 0.50, 0.50, 0.50, 1.00},
        {im.Col_Header, 0.50, 0.50, 0.50, 0.45},
        {im.Col_HeaderHovered, 0.50, 0.50, 0.50, 0.80},
        {im.Col_HeaderActive, 0.50, 0.50, 0.50, 1.00},
        {im.Col_SliderGrab, 0.50, 0.50, 0.50, 0.80},
        {im.Col_SliderGrabActive, 0.50, 0.50, 0.50, 1.00},
        {im.Col_Tab, 0.50, 0.50, 0.50, 0.60},
        {im.Col_TabHovered, 0.50, 0.50, 0.50, 0.80},
        {im.Col_TabActive, 0.50, 0.50, 0.50, 1.00},
        {im.Col_CheckMark, 0.90, 0.90, 0.90, 0.85}
    },
    [4] = { -- BeamNG Orange
        {im.Col_Text, 0.95, 0.95, 0.95, 1.0},
        {im.Col_WindowBg, 0.1, 0.1, 0.12, 0.95},
        {im.Col_Button, 1.0, 0.4, 0.0, 0.6},
        {im.Col_ButtonHovered, 1.0, 0.5, 0.1, 0.8},
        {im.Col_ButtonActive, 0.8, 0.3, 0.0, 1.0},
        {im.Col_Header, 1.0, 0.4, 0.0, 0.4},
        {im.Col_HeaderHovered, 1.0, 0.5, 0.1, 0.6},
        {im.Col_HeaderActive, 0.8, 0.3, 0.0, 0.8},
        {im.Col_CheckMark, 1.0, 0.5, 0.1, 1.0},
        {im.Col_SliderGrab, 1.0, 0.4, 0.0, 0.7},
        {im.Col_SliderGrabActive, 0.8, 0.3, 0.0, 1.0},
        {im.Col_Tab, 1.0, 0.4, 0.0, 0.3},
        {im.Col_TabHovered, 1.0, 0.5, 0.1, 0.6},
        {im.Col_TabActive, 0.8, 0.3, 0.0, 0.8},
        {im.Col_FrameBg, 0.15, 0.15, 0.18, 1.0},
        {im.Col_FrameBgHovered, 0.25, 0.25, 0.3, 1.0},
        {im.Col_FrameBgActive, 0.35, 0.35, 0.4, 1.0},
        {im.Col_TitleBg, 0.15, 0.15, 0.18, 1.0},
        {im.Col_TitleBgActive, 1.0, 0.4, 0.0, 0.8}
    },
    [5] = { -- Hacker Green
        {im.Col_Text, 0.0, 1.0, 0.3, 1.0},
        {im.Col_WindowBg, 0.05, 0.07, 0.05, 0.95},
        {im.Col_Button, 0.0, 0.5, 0.1, 0.6},
        {im.Col_ButtonHovered, 0.0, 0.8, 0.2, 0.8},
        {im.Col_ButtonActive, 0.0, 1.0, 0.3, 1.0},
        {im.Col_Header, 0.0, 0.4, 0.1, 0.4},
        {im.Col_HeaderHovered, 0.0, 0.7, 0.2, 0.6},
        {im.Col_HeaderActive, 0.0, 1.0, 0.3, 0.8},
        {im.Col_CheckMark, 0.0, 1.0, 0.3, 1.0},
        {im.Col_SliderGrab, 0.0, 0.6, 0.2, 0.7},
        {im.Col_SliderGrabActive, 0.0, 1.0, 0.3, 1.0},
        {im.Col_FrameBg, 0.02, 0.04, 0.02, 1.0},
        {im.Col_FrameBgHovered, 0.05, 0.1, 0.05, 1.0},
        {im.Col_FrameBgActive, 0.1, 0.2, 0.1, 1.0},
        {im.Col_TitleBg, 0.02, 0.04, 0.02, 1.0},
        {im.Col_TitleBgActive, 0.0, 0.5, 0.1, 0.8}
    },
    [6] = { -- Cyberpunk Neon
        {im.Col_Text, 0.0, 1.0, 1.0, 1.0},
        {im.Col_WindowBg, 0.05, 0.02, 0.08, 0.95},
        {im.Col_Button, 1.0, 0.0, 0.5, 0.6},
        {im.Col_ButtonHovered, 1.0, 0.2, 0.7, 0.8},
        {im.Col_ButtonActive, 0.0, 1.0, 1.0, 1.0},
        {im.Col_Header, 1.0, 0.0, 0.5, 0.4},
        {im.Col_HeaderHovered, 1.0, 0.2, 0.7, 0.6},
        {im.Col_HeaderActive, 0.0, 1.0, 1.0, 0.8},
        {im.Col_CheckMark, 0.0, 1.0, 1.0, 1.0},
        {im.Col_SliderGrab, 1.0, 0.0, 0.5, 0.7},
        {im.Col_SliderGrabActive, 0.0, 1.0, 1.0, 1.0},
        {im.Col_FrameBg, 0.08, 0.04, 0.12, 1.0},
        {im.Col_FrameBgHovered, 0.12, 0.06, 0.18, 1.0},
        {im.Col_FrameBgActive, 0.18, 0.08, 0.25, 1.0},
        {im.Col_TitleBg, 0.08, 0.04, 0.12, 1.0},
        {im.Col_TitleBgActive, 1.0, 0.0, 0.5, 0.8}
    },
    [7] = { -- Cherry Red
        {im.Col_Text, 0.95, 0.9, 0.9, 1.0},
        {im.Col_WindowBg, 0.12, 0.08, 0.08, 0.95},
        {im.Col_Button, 0.6, 0.1, 0.15, 0.6},
        {im.Col_ButtonHovered, 0.8, 0.15, 0.2, 0.8},
        {im.Col_ButtonActive, 1.0, 0.2, 0.3, 1.0},
        {im.Col_Header, 0.5, 0.1, 0.12, 0.4},
        {im.Col_HeaderHovered, 0.7, 0.15, 0.18, 0.6},
        {im.Col_HeaderActive, 0.9, 0.2, 0.25, 0.8},
        {im.Col_CheckMark, 0.9, 0.2, 0.25, 1.0},
        {im.Col_SliderGrab, 0.6, 0.1, 0.15, 0.7},
        {im.Col_SliderGrabActive, 0.8, 0.15, 0.2, 1.0},
        {im.Col_FrameBg, 0.18, 0.12, 0.12, 1.0},
        {im.Col_FrameBgHovered, 0.24, 0.16, 0.16, 1.0},
        {im.Col_FrameBgActive, 0.32, 0.2, 0.2, 1.0},
        {im.Col_TitleBg, 0.18, 0.12, 0.12, 1.0},
        {im.Col_TitleBgActive, 0.6, 0.1, 0.15, 0.8}
    },
    [8] = { -- Corporate Grey
        {im.Col_Text, 0.9, 0.9, 0.9, 1.0},
        {im.Col_WindowBg, 0.2, 0.2, 0.22, 0.95},
        {im.Col_Button, 0.3, 0.3, 0.32, 0.6},
        {im.Col_ButtonHovered, 0.4, 0.4, 0.42, 0.8},
        {im.Col_ButtonActive, 0.5, 0.5, 0.52, 1.0},
        {im.Col_Header, 0.28, 0.28, 0.3, 0.4},
        {im.Col_HeaderHovered, 0.35, 0.35, 0.38, 0.6},
        {im.Col_HeaderActive, 0.45, 0.45, 0.48, 0.8},
        {im.Col_CheckMark, 0.7, 0.7, 0.72, 1.0},
        {im.Col_SliderGrab, 0.35, 0.35, 0.38, 0.7},
        {im.Col_SliderGrabActive, 0.45, 0.45, 0.48, 1.0},
        {im.Col_FrameBg, 0.25, 0.25, 0.28, 1.0},
        {im.Col_FrameBgHovered, 0.32, 0.32, 0.35, 1.0},
        {im.Col_FrameBgActive, 0.4, 0.4, 0.45, 1.0},
        {im.Col_TitleBg, 0.25, 0.25, 0.28, 1.0},
        {im.Col_TitleBgActive, 0.35, 0.35, 0.38, 0.8}
    },
    [9] = { -- Midnight Blue
        {im.Col_Text, 0.9, 0.95, 1.0, 1.0},
        {im.Col_WindowBg, 0.06, 0.08, 0.15, 0.95},
        {im.Col_Button, 0.12, 0.2, 0.4, 0.6},
        {im.Col_ButtonHovered, 0.18, 0.28, 0.55, 0.8},
        {im.Col_ButtonActive, 0.25, 0.38, 0.75, 1.0},
        {im.Col_Header, 0.1, 0.18, 0.35, 0.4},
        {im.Col_HeaderHovered, 0.15, 0.25, 0.5, 0.6},
        {im.Col_HeaderActive, 0.22, 0.35, 0.7, 0.8},
        {im.Col_CheckMark, 0.25, 0.38, 0.75, 1.0},
        {im.Col_SliderGrab, 0.15, 0.25, 0.5, 0.7},
        {im.Col_SliderGrabActive, 0.22, 0.35, 0.7, 1.0},
        {im.Col_FrameBg, 0.08, 0.12, 0.2, 1.0},
        {im.Col_FrameBgHovered, 0.12, 0.18, 0.28, 1.0},
        {im.Col_FrameBgActive, 0.18, 0.25, 0.38, 1.0},
        {im.Col_TitleBg, 0.08, 0.12, 0.2, 1.0},
        {im.Col_TitleBgActive, 0.15, 0.25, 0.5, 0.8}
    }
}

-- Отправка кастомных цветов темы в стек ImGui
local function pushThemeColors(themeIdx)
    local theme = themes[themeIdx]
    if not theme then return end -- Для индекса 0 ничего не пушим (наследуется заводской стиль игры)
    
    pushedColorsCount = 0
    for _, colorInfo in ipairs(theme) do
        im.PushStyleColor2(colorInfo[1], im.ImVec4(colorInfo[2], colorInfo[3], colorInfo[4], colorInfo[5]))
        pushedColorsCount = pushedColorsCount + 1
    end
end

-- Извлечение цветов из стека (в цикле для безопасности)
local function popThemeColors()
    if pushedColorsCount > 0 then
        for i = 1, pushedColorsCount do
            im.PopStyleColor()
        end
        pushedColorsCount = 0
    end
end





-- Функция применения стилей ImGui
local function applyGuiStyle(idx)
    -- Безопасная инициализация бэкапа оригинальной темы игры при первом вызове в кадре
    if not isBackupCreated then
        local stylePtr = im.GetStyle()
        if stylePtr then
            -- Вычисляем точный размер структуры в памяти и выделяем под нее байтовый буфер
            local size = ffi.sizeof(stylePtr[0])
            defaultStyleBackup = ffi.new("char[?]", size)
            ffi.copy(defaultStyleBackup, stylePtr, size)
            isBackupCreated = true
        end
    end

    if idx == 0 then
        -- Восстановление оригинальной темы из байтового бэкапа
        if isBackupCreated and defaultStyleBackup then
            local stylePtr = im.GetStyle()
            local size = ffi.sizeof(stylePtr[0])
            ffi.copy(stylePtr, defaultStyleBackup, size)
        end
    elseif idx == 1 then
        im.StyleColorsDark()
    elseif idx == 2 then
        im.StyleColorsLight()
    elseif idx == 3 then
        im.StyleColorsClassic()
    end
end

M.pushThemeColors = pushThemeColors

M.popThemeColors = popThemeColors

M.applyGuiStyle = applyGuiStyle

return M
