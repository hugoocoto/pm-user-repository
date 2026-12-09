local archive = "hushjack-linux-x86_64"
return {
    url = "https://github.com/hugoc10/blackjack/releases/latest/download/" .. archive .. ".tar.gz",
    name = archive .. ".tar.gz",
    build = "tar xzf " .. archive .. ".tar.gz --strip-components=1 " .. archive .. "/hushjack",
    artifact = "hushjack",
}
