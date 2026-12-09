local package = require('ur').Github { user = "hugoocoto", repo = "wii-slide-controller" }

-- The GitHub archive records its commit but omits submodule contents.
package.build = [[
set -e
commit=$(gzip -dc wii-slide-controller.tar.gz | git get-tar-commit-id)
build_dir=$(mktemp -d)
trap 'rm -rf "$build_dir"' EXIT
destination="$PWD/wii-slide-controller"
git -C "$build_dir" init -q
git -C "$build_dir" fetch -q --depth=1 https://github.com/hugoocoto/wii-slide-controller.git "$commit"
git -C "$build_dir" checkout -q --detach FETCH_HEAD
git -C "$build_dir" submodule update --init --recursive --depth=1
cd "$build_dir"
make
install -m755 wii-slide-controller "$destination"
]]

return package
