#!/usr/bin/env bash
# Course health check. Run: bash setup/doctor.sh
ok()   { echo "  [OK]   $1"; }
warn() { echo "  [WARN] $1"; echo "         fix: $2"; }
MAC=0; [ "$(uname -s)" = Darwin ] && MAC=1
fix() { if [ "$MAC" = 1 ]; then echo "$1"; else echo "$2"; fi; }   # the Mac fix, then the Linux fix
echo "DevOps for AI/ML Systems · doctor"; echo
case "$(uname -s)" in
  Linux)  ok "Linux $(uname -r)" ;;
  Darwin) ok "macOS $(sw_vers -productVersion 2>/dev/null)" ;;
  *)      warn "this is $(uname -s). The labs need a Mac or Linux terminal" "on Windows, open Ubuntu (see START-HERE.md), or use Codespaces" ;;
esac
if command -v git >/dev/null; then ok "$(git --version)"; else warn "git is missing" "$(fix 'watch the Mac setup video in START-HERE.md' 'sudo apt update && sudo apt install -y git')"; fi
if command -v python3 >/dev/null && python3 -c 'import sys; sys.exit(sys.version_info < (3, 11))'; then ok "$(python3 --version)"; else warn "Python 3.11 or newer is missing" "$(fix 'watch the Mac setup video in START-HERE.md' 'use Ubuntu 24.04 or Codespaces (see START-HERE.md)')"; fi
if python3 -c 'import ensurepip' 2>/dev/null; then ok "Python can build a box (venv)"; else warn "Python can't build a box (needed for ~/pet-service)" "sudo apt update && sudo apt install -y python3-venv"; fi
if git config user.name >/dev/null 2>&1 && git config user.email >/dev/null 2>&1; then ok "git knows you: $(git config user.name)"; else warn "git doesn't know your name yet" "git config --global user.name \"Your Name\" && git config --global user.email you@example.com"; fi
if command -v docker >/dev/null && docker info >/dev/null 2>&1; then ok "Docker is running"
elif command -v docker >/dev/null; then warn "Docker is installed but not usable (needed from Lesson 3)" "$(fix 'open Docker Desktop, and wait until it says it is running' "sudo service docker start; sudo usermod -aG docker \$USER, then open a new terminal")"
else warn "Docker is missing (needed from Lesson 3)" "$(fix 'install Docker Desktop (see START-HERE.md)' 'sudo apt update && sudo apt install -y docker.io docker-compose-v2')"; fi
if docker compose version >/dev/null 2>&1; then ok "Docker Compose"; else warn "Docker Compose is missing (needed for Lesson 4)" "$(fix 'it comes with Docker Desktop (see START-HERE.md)' 'sudo apt update && sudo apt install -y docker-compose-v2')"; fi
if command -v gh >/dev/null; then ok "GitHub CLI (gh)"; else warn "gh is missing (needed for the GitHub steps in Lesson 5)" "$(fix 'get it at https://cli.github.com' 'sudo apt update && sudo apt install -y gh')"; fi
echo; echo "Lessons 1 and 2 need git and Python. Lessons 3 and 4 add Docker. Lesson 5 adds gh and a free GitHub account."
