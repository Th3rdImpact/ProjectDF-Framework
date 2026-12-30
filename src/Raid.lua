-- One instance per encounter. Call only from trusted server code.
local Raid = {}
Raid.__index = Raid

function Raid.new(hp, duration, now)
    assert(hp > 0 and duration > 0, "Expected positive HP and duration")
    return setmetatable({
        hp = hp, maxHP = hp, deadline = now + duration,
        state = "active", lastTime = now, damage = {}, ready = {}
    }, Raid)
end

function Raid:tick(now)
    assert(now >= self.lastTime, "Clock moved backwards")
    self.lastTime = now
    if self.state == "active" and now >= self.deadline then
        self.state = "expired"
    end
    return self.state
end

function Raid:hit(id, now)
    if self:tick(now) ~= "active" then return nil, self.state end
    if self.ready[id] and now < self.ready[id] then return nil, "cooldown" end
    self.ready[id] = now + 1
    local combo = self.previous ~= nil and self.previous ~= id and now - self.at <= 2
    local amount = math.min(self.hp, combo and 30 or 15)
    self.previous, self.at = id, now
    self.damage[id] = (self.damage[id] or 0) + amount
    self.hp = self.hp - amount
    if self.hp == 0 then self.state = "won" end
    return amount, combo
end

-- Pass the same profile table throughout the round.
function Raid:claim(id, profile)
    if self.state ~= "won" or not self.damage[id] then return false end
    self.claimed = self.claimed or {}
    if self.claimed[id] then return false end
    self.claimed[id] = true
    profile.xp = (profile.xp or 0) + 50
    profile.level = 1 + math.floor(profile.xp / 100)
    profile.shards = (profile.shards or 0) + 1
    return true
end

return Raid
