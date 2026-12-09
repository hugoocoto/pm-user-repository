return require('ur').Github {
    user = "hugoc10",
    repo = "pdf-ai-detect",
    artifact = "ai-detect",
    cmd = [[
set -e
opt="$HOME/.local/share/pm/opt/pdf-ai-detect"
mkdir -p "$opt"
venv=$(mktemp -d "$opt/venv.XXXXXXXX")
trap 'rm -rf "$venv"' EXIT
python3 -m venv "$venv"
"$venv/bin/python" -m pip install torch --index-url https://download.pytorch.org/whl/cpu
"$venv/bin/python" -m pip install .
install -m755 "$venv/bin/ai-detect" ai-detect
trap - EXIT
]],
}
