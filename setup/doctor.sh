#!/usr/bin/env bash
# Course health check. Run: bash setup/doctor.sh
ok()   { echo "  [OK]   $1"; }
warn() { echo "  [WARN] $1"; echo "         fix: $2"; }
echo "DevOps for AI-ML Systems · doctor"; echo
if [ "$(uname -s)" = Linux ]; then ok "Linux $(uname -r)"; else warn "this is $(uname -s), not Linux" "use Codespaces, WSL (Windows) or Multipass (Mac). On a Mac: multipass shell ailab"; fi
if command -v git >/dev/null; then ok "$(git --version)"; else warn "git is missing" "sudo apt update && sudo apt install -y git"; fi
if command -v python3 >/dev/null && python3 -c 'import sys; sys.exit(sys.version_info < (3, 9))'; then ok "$(python3 --version)"; else warn "Python 3.9 or newer is missing" "sudo apt update && sudo apt install -y python3"; fi
if git config user.name >/dev/null 2>&1 && git config user.email >/dev/null 2>&1; then ok "git knows you: $(git config user.name)"; else warn "git doesn't know your name yet" "git config --global user.name \"Your Name\" && git config --global user.email you@example.com"; fi
if command -v docker >/dev/null && docker info >/dev/null 2>&1; then ok "Docker is running"
elif command -v docker >/dev/null; then warn "Docker is installed but not usable (needed from Chapter 02)" "sudo service docker start; sudo usermod -aG docker \$USER, then open a new terminal"
else warn "Docker is missing (needed from Chapter 02)" "sudo apt update && sudo apt install -y docker.io"; fi
if command -v gh >/dev/null; then ok "GitHub CLI (gh)"; else warn "gh is missing (needed for the last steps of Chapter 03)" "sudo apt update && sudo apt install -y gh"; fi
echo; echo "Chapter 01 needs git and Python. Chapter 02 adds Docker. Chapter 03 adds gh and a free GitHub account."
