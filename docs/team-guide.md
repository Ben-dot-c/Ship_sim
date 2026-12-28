# How the agent team works

## The idea in one minute

An **agent** is Claude running in a loop: it reads something, decides on a step, uses a tool (edit a file, run a command), looks at the result and decides again, until the job is done.

Every agent here is the same program, Claude Code, started with a different **role file** from `.claude/agents/`. The role file sets three things:

- **Instructions:** what the job is and where it stops.
- **Model:** which Claude does the thinking.
- **Tools:** what it can touch. For example, `qa` has no file-editing tools.

Each agent has its own memory of its own conversation. It can't see the other windows. They share information in two ways: short messages to each other, and files in the repository.

## Who is who

| Window | Job | Model |
| --- | --- | --- |
| `lead` | Second in command: plans, hands out work, reports to you | Opus |
| `engineer` | Code and tests | Opus, high effort |
| `artist` | Art and screen layouts | Sonnet |
| `qa` | Tries to break things | Sonnet, high effort |

You are the project lead, so the team is five with you and four agents.

## Set up once

You need Windows Terminal, Git, the GitHub command-line tool and Claude Code. Open PowerShell and run these one at a time. Skip any you already have.

```powershell
winget install --id Microsoft.WindowsTerminal -e
winget install --id Git.Git -e
winget install --id GitHub.cli -e
irm https://claude.ai/install.ps1 | iex
```

Close PowerShell and open it again, then:

```powershell
gh auth login
cd $HOME\Documents
git clone https://github.com/Ben-dot-c/Ship_sim.git
cd Ship_sim
claude
```

Sign in if Claude asks, and accept the question about trusting the folder. Then type `/exit`. The engineer, artist and QA windows won't start until the folder is trusted.

If you already have a copy of the repository, run `git pull` in it instead of cloning.

## Start the team

Double-click `start-team.cmd`. One window opens with four panes:

```text
+--------+----------+
|  lead  | engineer |
+--------+----------+
| artist |    qa    |
+--------+----------+
```

Waiting panes use nothing. They only start working when you or another agent sends them something.

To run one agent in a window of its own, open a terminal in this folder and use:

```powershell
claude --agent engineer --name engineer --worktree engineer
```

## The opening meeting

The first thing to do with the team is the all-hands kickoff. Read `docs/kickoff.md` beforehand and change the opening words to suit you. When you're ready, type this in the `lead` pane:

```text
/kickoff
```

`lead` gives everyone the brief, collects their first thoughts, takes you through the big decisions one at a time, and ends with a short plan for you to approve. Nobody builds anything until you say yes.

You'll see the messages arrive in the other panes and the answers come back to `lead`. You can type in any pane during the meeting if you want to ask someone something directly.

## What happens to a task

1. You tell `lead` what you want.
2. `lead` splits it into tasks and messages the right agent.
3. That agent works on its own **branch**, in its own copy of the files (a **worktree**, kept in `.claude/worktrees/`), so two agents can't overwrite each other.
4. `qa` tests the branch, and problems go back to whoever made it.
5. The agent opens a **pull request**: a proposed change you can look at.
6. You try it and merge it, or say what to change.

You can type in any pane at any time to ask what an agent is doing or to redirect it. Press `Esc` to interrupt one.

## Good to know

- **Usage:** each working agent uses your Claude plan separately, so four busy agents use it much faster than one. Start with one or two busy at a time.
- **Permission:** depending on its mode, an agent may stop and ask before a step. Press `Shift+Tab` to change the mode. Another agent can't answer that question for you.
- **While you're away:** these windows only work while the computer is on and awake. For work that carries on with it off, use the project chat on claude.ai.
- **Merging:** the role files and `.claude/settings.json` tell agents not to merge. That catches the usual commands but isn't a lock. A branch protection rule on GitHub is stronger.
- **Closing down:** type `/exit` in each pane. If it asks about the worktree, choose **keep** unless the work is already merged.
- **Changing a role:** edit its file in `.claude/agents/`, get the change merged, then restart that pane. For the engineer, artist and QA, also ask the agent to update its copy from `origin/master` first.

## If something doesn't work

- **`claude` or `wt` isn't recognised:** close the terminal and open a new one. If it still fails, run `claude doctor`, or reinstall the missing program.
- **A pane says the folder isn't trusted:** run `claude` once in this folder and accept, then start the team again.
- **`lead` can't find a teammate:** type `/list-agents` in the lead pane to see who is reachable. Agent messaging on Windows needs Claude Code 2.1.234 or later, so run `claude update` if yours is older.
