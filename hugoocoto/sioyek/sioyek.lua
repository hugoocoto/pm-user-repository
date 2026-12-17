return {
    url      = "https://github.com/ahrm/sioyek/releases/latest/download/sioyek-release-linux.zip",
    name     = "sioyek-release-linux.zip",
    build    = "unzip -o sioyek-release-linux.zip && mv Sioyek-x86_64.AppImage sioyek && chmod +x sioyek",
    artifact = "sioyek",
}
