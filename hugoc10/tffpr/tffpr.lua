local package = require('ur').Github { user = "hugoc10", repo = "tffpr" }

-- The GitHub archive records its commit but omits submodule contents.
package.build = [[
set -e
commit=$(gzip -dc tffpr.tar.gz | git get-tar-commit-id)
build_dir=$(mktemp -d)
trap 'rm -rf "$build_dir"' EXIT
destination="$PWD/tffpr"
git -C "$build_dir" init -q
git -C "$build_dir" fetch -q --depth=1 https://github.com/hugoc10/tffpr.git "$commit"
git -C "$build_dir" checkout -q --detach FETCH_HEAD
git -C "$build_dir" submodule update --init --recursive --depth=1 --jobs=4
cd "$build_dir"
make -C mupdf build=release libs
cmake -S minifb -B minifb/build -DMINIFB_USE_OPENGL_API=OFF -DMINIFB_USE_WAYLAND_API=ON
cmake --build minifb/build
make
install -m755 reader "$destination"
]]

return package
