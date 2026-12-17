# Start here: set up your computer

You do this once. **Time:** about 10 minutes. **Cost:** nothing.
Go in order. After each step, compare your screen with **You should see**.

## 1. Get a Linux shell with Docker

Pick one. If you did *Linux for AI/ML*, use the same one.

| Your computer | Do this |
|---|---|
| **Any (browser only)** | This repo → **Code → Codespaces → Create**. Python, Docker and `gh` are already inside. Skip to step 3. |
| **Windows** | PowerShell as administrator: `wsl --install -d Ubuntu-24.04`, restart, open **Ubuntu** |
| **Mac** | `brew install --cask multipass`, then `multipass launch 24.04 --name ailab`, then `multipass shell ailab` |
| **Linux** | Your normal terminal |

## 2. Install the tools (inside your Linux shell)

```bash
sudo apt update && sudo apt install -y git python3 make docker.io gh
sudo usermod -aG docker $USER      # lets you run docker without sudo
```

**Now close the terminal and open a new one.** The docker line only takes effect in a new session.
On a Mac, type `exit`, then `multipass shell ailab` again.

## 3. Tell git who you are

Every change you save will carry this name.

```bash
git config --global user.name "Your Name"
git config --global user.email you@example.com
```

## 4. Get the course and check your machine

```bash
git clone https://github.com/Here2ServeU/devops-for-ai-ml
cd devops-for-ai-ml && bash setup/doctor.sh
```

**You should see:** every line says `[OK]`. A `[WARN]` line prints its own fix.
Docker can wait until Chapter 02, and `gh` until the last steps of Chapter 03.

## 5. Start Chapter 01

Open the [Chapter 01 lab guide](chapter-01-ship-the-model-like-code/README.md).

## If you get stuck

| You see | Do this |
|---|---|
| `permission denied` from docker | `sudo usermod -aG docker $USER`, then open a **new** terminal |
| `Cannot connect to the Docker daemon` | `sudo service docker start` |
| `Please tell me who you are` | Do step 3 |
| `command not found` on a Mac | You're still in macOS. Run `multipass shell ailab` first |
| Stuck for 15 minutes? | Switch to Codespaces. It runs in your browser, and the course works the same there |
