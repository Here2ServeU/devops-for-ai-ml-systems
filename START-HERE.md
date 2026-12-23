# Start here

You do this once. It costs nothing. Setup time is not part of the lesson time.
Go in order. After each step, compare your screen with **You should see**.

## 1. Watch one video

It shows how to install Git, Python and VS Code. Did it for the Python course? Skip to step 3.

| Your computer | Video |
|---|---|
| **Mac** | [Install Git, Python and VS Code on a Mac](https://www.youtube.com/watch?v=8ZIiXg4XOY0) |
| **Windows** | [Install Git, Python and VS Code on Windows](https://www.youtube.com/watch?v=f091sbQSv7I) |

## 2. Check it

Open a **new** terminal.

| Mac · Linux | Windows |
|---|---|
| `git version` | `git version` |
| `python3 -V` | `python -V` |

**You should see:** a version number from each one.

## 3. Get a Linux shell with Docker

The labs need Linux, because containers are built for Linux. The setup videos don't cover this part.

Pick one. If you did [Linux for AI/ML](https://github.com/Here2ServeU/linux-for-ai-ml-systems), use the same one.

| Your computer | Do this |
|---|---|
| **Any (browser only)** | This repo → **Code → Codespaces → Create**. Python, Docker and `gh` are already inside. Skip to step 5. |
| **Windows** | PowerShell as administrator: `wsl --install -d Ubuntu-24.04`, restart, open **Ubuntu** |
| **Mac** | `brew install --cask multipass`, then `multipass launch 24.04 --name ailab --disk 15G --memory 2G`, then `multipass shell ailab` |
| **Linux** | Your normal terminal |

> **Mac, already have `ailab` from the Linux course?** Give it more room, once, from the macOS terminal:
> `multipass stop ailab`, then `multipass set local.ailab.disk=15G` and `multipass set local.ailab.memory=2G`.

## 4. Install the tools (inside your Linux shell)

```bash
sudo apt update && sudo apt install -y git curl python3 python3-venv make docker.io docker-compose-v2 gh
sudo usermod -aG docker $USER      # lets you run docker without sudo
```

**Now close the terminal and open a new one.** The docker line only takes effect in a new session.
On a Mac, type `exit`, then `multipass shell ailab` again.

## 5. Tell git who you are

Every change you save will carry this name.

```bash
git config --global user.name "Your Name"
git config --global user.email you@example.com
```

## 6. Get the course and check your machine

In Codespaces the course is already there, so skip the `git clone` part: start with `cd ~/devops-for-ai-ml-systems`.

```bash
cd ~ && git clone https://github.com/Here2ServeU/devops-for-ai-ml-systems
cd devops-for-ai-ml-systems && bash setup/doctor.sh
```

**You should see:** every line says `[OK]`. A `[WARN]` line prints its own fix.
Docker can wait until Lesson 2.1, and `gh` until the last steps of Lesson 3.1.

## 7. Start Lesson 1.1

Open **[Lesson 1.1: Open the Counter](stage-1/lesson-1-1/README.md)**. It starts with the model you built in Python.

## If you get stuck

| You see | Do this |
|---|---|
| `permission denied` from docker | `sudo usermod -aG docker $USER`, then open a **new** terminal |
| `docker: unknown command: docker compose` | `sudo apt install -y docker-compose-v2` |
| `Cannot connect to the Docker daemon` | `sudo service docker start` |
| `Please tell me who you are` | Do step 5 |
| `ensurepip is not available` | `sudo apt install -y python3-venv` |
| `command not found` on a Mac | You're still in macOS. Run `multipass shell ailab` first |
| Stuck for 15 minutes? | Switch to Codespaces. It runs in your browser, and the course works the same there |
