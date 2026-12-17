-- Ladybird has no stable "latest" AppImage URL, so resolve it from the
-- official releases.json manifest (listed newest-first).
local function latest_url()
    local f = assert(io.popen("curl -sfL https://download.ladybird.org/releases.json"))
    local body = f:read("*a")
    f:close()
    return assert(
        body:match('"url":%s*"(https://download%.ladybird%.org/linux/[^"]-Linux%-x86_64%.AppImage)"'),
        "ladybird: can't resolve the latest x86_64 AppImage"
    )
end

return {
    url   = latest_url(),
    name  = "ladybird",
    build = "chmod +x ladybird",
}
