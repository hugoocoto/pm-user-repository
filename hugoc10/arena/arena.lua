local machine = assert(io.popen("uname -m"))
local arch = machine:read("*l")
machine:close()
assert(arch == "x86_64" or arch == "aarch64", "arena: unsupported architecture")

local request = assert(io.popen("curl -fsSI --max-time 10 https://github.com/hugoc10/runtime-arena/releases/latest"))
local headers = request:read("*a")
request:close()
local tag = assert(headers:lower():match("\nlocation:%s+%S+/releases/tag/(v[%d.]+)[\r\n]"),
    "arena: can't resolve the latest stable release")
local archive = "arena-" .. tag .. "-" .. arch .. "-unknown-linux-musl"

return {
    url = "https://github.com/hugoc10/runtime-arena/releases/download/" .. tag .. "/" .. archive .. ".tar.gz",
    name = archive .. ".tar.gz",
    build = "tar xzf " .. archive .. ".tar.gz --strip-components=1 " .. archive .. "/arena",
    artifact = "arena",
}
