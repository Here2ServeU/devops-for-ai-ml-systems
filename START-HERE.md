# Start here

You do this once. It costs nothing. Setup time is not part of the lesson time.

## 1. Watch one video

It shows how to install Git, Python and VS Code. Pause when you need to, and type along.

| Your computer | Video |
|---|---|
| **Mac** | [Install Git, Python and VS Code on a Mac](https://www.youtube.com/watch?v=8ZIiXg4XOY0) |
| **Windows** | [Install Git, Python and VS Code on Windows](https://www.youtube.com/watch?v=f091sbQSv7I) |

**Can't install anything?** Use your browser instead. On this repo's GitHub page, choose **Code → Codespaces → Create**.
Python, Docker and `gh` are already inside. You need a GitHub account, and the free plan has a monthly limit. Skip to step 4.

## 2. Check it

Open a **new** terminal.

| Mac · Linux | Windows |
|---|---|
| `git version` | `git version` |
| `python3 -V` | `python -V` |

**You should see:** a version number from each one. Python should be 3.11 or newer.

## 3. Get ready for this course

**On Windows, there's one more step.** Containers are built for Linux, so these labs run in a Linux terminal.
Open PowerShell as administrator, and type:

```powershell
wsl --install -d Ubuntu-24.04
```

Restart, and open **Ubuntu** from the Start menu. From here on, type every command there, and follow the **Linux** steps.

**Tools for later lessons.** You can start Lessons 1 and 2 without them.

| You need | From | Mac | Linux, and Ubuntu on Windows |
|---|:-:|---|---|
| **Docker** | Lesson 3 | Install [Docker Desktop](https://docs.docker.com/desktop/setup/install/mac-install/), and open it | The commands below |
| **A GitHub account** | Lesson 5 | Free, at [github.com](https://github.com/signup) | The same |
| **`gh`** | Lesson 5 | Get it at [cli.github.com](https://cli.github.com) | The commands below |

On Linux, these lines install everything:

```bash
sudo apt update && sudo apt install -y git curl python3 python3-venv make docker.io docker-compose-v2 gh
sudo usermod -aG docker $USER
```

**Now close the terminal, and open a new one.** The second line only works after that.

> **Did *Linux for AI/ML Systems* on a Mac?** Your `ailab` Linux works here too. Follow the Linux steps inside it.
> Give it more room first, from the Mac terminal: `multipass stop ailab`, then
> `multipass set local.ailab.disk=15G` and `multipass set local.ailab.memory=2G`.

## 4. Tell Git who you are

Every change you save will carry this name.

```bash
git config --global user.name "Your Name"
git config --global user.email you@example.com
```

## 5. Get the course

In Codespaces, the course is already there. Skip the first line.

```bash
cd ~ && git clone https://github.com/Here2ServeU/devops-for-ai-ml-systems
cd ~/devops-for-ai-ml-systems && bash setup/doctor.sh
```

**You should see:** `[OK]` lines. A `[WARN]` line prints its own fix. Docker can wait until Lesson 3, and `gh` until Lesson 5.

## 6. Start

Open **[Lesson 1: Open the Counter](lesson-01-open-the-counter/README.md)**.

## Stuck?

| You see | Do this |
|---|---|
| `permission denied` from docker | `sudo usermod -aG docker $USER`, then open a **new** terminal |
| `Cannot connect to the Docker daemon` | Mac: open Docker Desktop. Linux: `sudo service docker start` |
| `Please tell me who you are` | Do step 4 |
| `ensurepip is not available` | `sudo apt install -y python3-venv` |
| Stuck for 15 minutes? | Switch to Codespaces. It runs in your browser, and the course works the same there |
