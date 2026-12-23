#!/usr/bin/env bash
# Course health check. Run: bash setup/doctor.sh
ok()   { echo "  [OK]   $1"; }
warn() { echo "  [WARN] $1"; echo "         fix: $2"; }
echo "DevOps for AI/ML Systems · doctor"; echo
if [ "$(uname -s)" = Linux ]; then ok "Linux $(uname -r)"; else warn "this is $(uname -s), not Linux" "use Codespaces, WSL (Windows) or Multipass (Mac). On a Mac: multipass shell ailab"; fi
if command -v git >/dev/null; then ok "$(git --version)"; else warn "git is missing" "sudo apt update && sudo apt install -y git"; fi
if command -v python3 >/dev/null && python3 -c 'import sys; sys.exit(sys.version_info < (3, 11))'; then ok "$(python3 --version)"; else warn "Python 3.11 or newer is missing" "use Ubuntu 24.04 or Codespaces (see START-HERE.md)"; fi
if python3 -c 'import ensurepip' 2>/dev/null; then ok "Python can build a box (venv)"; else warn "Python can't build a box (needed for ~/pet-service)" "sudo apt update && sudo apt install -y python3-venv"; fi
if git config user.name >/dev/null 2>&1 && git config user.email >/dev/null 2>&1; then ok "git knows you: $(git config user.name)"; else warn "git doesn't know your name yet" "git config --global user.name \"Your Name\" && git config --global user.email you@example.com"; fi
if command -v docker >/dev/null && docker info >/dev/null 2>&1; then ok "Docker is running"
elif command -v docker >/dev/null; then warn "Docker is installed but not usable (needed from Lesson 2.1)" "sudo service docker start; sudo usermod -aG docker \$USER, then open a new terminal"
else warn "Docker is missing (needed from Lesson 2.1)" "sudo apt update && sudo apt install -y docker.io docker-compose-v2"; fi
if docker compose version >/dev/null 2>&1; then ok "Docker Compose"; else warn "Docker Compose is missing (needed for Lesson 2.2)" "sudo apt update && sudo apt install -y docker-compose-v2"; fi
if command -v gh >/dev/null; then ok "GitHub CLI (gh)"; else warn "gh is missing (needed for the last steps of Lesson 3.1)" "sudo apt update && sudo apt install -y gh"; fi
echo; echo "Stage 1 needs git and Python. Stage 2 adds Docker. Stage 3 adds gh and a free GitHub account."
