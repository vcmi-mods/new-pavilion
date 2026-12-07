local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:onAfterAttack(server, battle, unit, other, payload)
    if not unit:isAlive() or payload.ranged then return end
    for _, target in ipairs(payload.targets or {}) do
        if target.damage > 0 then
            local spell = LIBRARY:getSpellByName("new-pavilion:lifeEater")
            server:castSpell(battle, unit, spell, {unit}, 0)
            return
        end
    end
end

return Script
