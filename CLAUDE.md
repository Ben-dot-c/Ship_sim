# Spaceship game

A single-player spaceship simulator, reminiscent of Project Zomboid. Read `docs/game-brief.md` for the game and `docs/team-guide.md` for how the team works.

Ben is the project lead. The project has two goals: make the game with no hand-written code, and help Ben learn how AI agents work. Explain things in plain language.

## Current state

- No language or engine has been chosen for the new game. The engineer recommends one, and Ben decides.
- The C++ code in `src/`, `include/` and `CMakeLists.txt` is an old prototype. Don't build on it, fix it or copy from it. Don't delete it unless Ben asks.
- There are no build or test commands yet. Add them here as soon as they exist.

## The team

| Window | Role | Changes files? |
| --- | --- | --- |
| `lead` | Second in command: plans, hands out tasks, reports to Ben | No |
| `engineer` | Code and tests | Yes |
| `artist` | Art in `assets/`, style notes in `docs/art-style.md` | Yes |
| `qa` | Tests other people's work | No |

Teammates talk with SendMessage, using the window names above. A message carries only its own text, so include the branch, the files and the "done when".

## Rules for everyone

- Work on a branch and open a pull request. Only Ben merges into `master`.
- One task, one branch, one owner.
- Say what you tested and what you didn't. Never report a guess as a result.
- Keep passwords, keys and personal details out of the repository.
