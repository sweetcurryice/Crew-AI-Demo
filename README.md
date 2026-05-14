# Demo Crew — Minimal CrewAI Example

A tiny 2-agent crew that writes a haiku from a single word. Built to demonstrate
every core CrewAI concept with the smallest possible token footprint.

---

## What It Does

You type a word (e.g. "ocean"). Two AI agents collaborate:

1. **Theme Analyst** — picks one vivid poetic angle from your word
2. **Haiku Poet** — writes a 5-7-5 haiku using that angle

Output example:
```
Enter a word or topic: ocean
========================================
HAIKU:
========================================
Salt-kissed morning tide
Waves carry forgotten dreams
Shells hold ancient songs
```

---

## Project Structure

```
demo_crew/
├── pyproject.toml          # Package config + dependencies
├── .env.example            # API key template
└── src/demo_crew/
    ├── __init__.py
    ├── main.py             # Entry point — collects input, runs crew
    ├── crew.py             # Defines agents, tasks, and crew orchestration
    └── config/
        ├── agents.yaml     # Agent definitions (role, goal, backstory)
        └── tasks.yaml      # Task definitions (description, expected output)
```

---

## How CrewAI Works (Explained With This Demo)

### 1. Agents (`config/agents.yaml`)

An **agent** is an AI worker with a specific role. Each agent has:

| Field       | Purpose                                    |
|-------------|--------------------------------------------|
| `role`      | Job title — tells the LLM "who" it is      |
| `goal`      | What this agent is trying to achieve        |
| `backstory` | Extra context shaping the agent's behavior  |

```yaml
theme_analyst:
  role: "Theme Analyst"
  goal: "Pick one vivid poetic angle for the word '{topic}'."
  backstory: "You are a literary analyst..."
```

Variables like `{topic}` are filled at runtime from the `inputs` dict.

### 2. Tasks (`config/tasks.yaml`)

A **task** is a unit of work assigned to one agent. Each task has:

| Field             | Purpose                                         |
|-------------------|-------------------------------------------------|
| `description`     | The prompt — what the agent should do            |
| `expected_output` | Tells the LLM the format/shape of the answer     |
| `agent`           | Which agent handles this task                    |
| `context`         | (Optional) List of prior tasks whose output feeds in |

```yaml
write_haiku:
  description: "Using the theme from the previous analysis, write a haiku."
  expected_output: "A three-line haiku (5-7-5 syllable pattern)."
  agent: haiku_poet
  context:
    - analyze_theme    # ← output of analyze_theme is injected automatically
```

### 3. Crew (`crew.py`)

The **crew** ties agents and tasks together and defines how they execute:

```python
@CrewBase
class DemoCrew:
    agents_config = "config/agents.yaml"   # auto-loads YAML
    tasks_config  = "config/tasks.yaml"

    @agent
    def theme_analyst(self) -> Agent:
        return Agent(config=self.agents_config["theme_analyst"])

    @task
    def analyze_theme(self) -> Task:
        return Task(config=self.tasks_config["analyze_theme"])

    @crew
    def crew(self) -> Crew:
        return Crew(
            agents=self.agents,     # all @agent methods collected
            tasks=self.tasks,       # all @task methods collected
            process=Process.sequential,
        )
```

Key concepts:
- **`@CrewBase`** — class decorator that enables auto-discovery of agents/tasks
- **`@agent`** / **`@task`** / **`@crew`** — register methods so CrewAI can collect them
- **`self.agents`** / **`self.tasks`** — auto-populated lists from decorated methods
- **`Process.sequential`** — tasks run in order (task 1 → task 2)

### 4. Orchestration Flow

```
User input ("ocean")
       │
       ▼
┌─────────────────┐    output     ┌─────────────────┐
│  Theme Analyst   │ ──────────► │   Haiku Poet      │
│  analyze_theme   │   (context)  │   write_haiku     │
└─────────────────┘              └─────────────────┘
                                         │
                                         ▼
                                   Final haiku
```

1. `main.py` calls `crew.kickoff(inputs={"topic": "ocean"})`
2. CrewAI sends `analyze_theme` to the Theme Analyst agent
3. The LLM responds with a one-sentence theme
4. CrewAI automatically passes that output as context to `write_haiku`
5. The Haiku Poet agent writes a haiku based on the theme
6. `result.raw` contains the final output

### 5. How Variables Flow

```
inputs = {"topic": "ocean"}
            │
            ├──► agents.yaml:  goal: "...the word '{topic}'"  → "...the word 'ocean'"
            └──► tasks.yaml:   description: "...word '{topic}'" → "...word 'ocean'"
```

CrewAI does string interpolation — any `{key}` in YAML is replaced with
the matching value from the `inputs` dict passed to `kickoff()`.

---

## Setup & Run

```bash
# 1. Create virtual environment
python -m venv .venv
.venv\Scripts\Activate.ps1     # Windows PowerShell
# source .venv/bin/activate    # macOS/Linux

# 2. Install
pip install -e .

# 3. Configure API key
copy .env.example .env
# Edit .env and paste your Gemini (or OpenAI) API key

# 4. Run
demo_crew
```

---

## Process Types (for reference)

This demo uses `Process.sequential`. CrewAI also supports:

| Process        | How it works                                      |
|----------------|---------------------------------------------------|
| `sequential`   | Tasks run one after another in defined order       |
| `hierarchical` | A manager agent delegates tasks to worker agents   |

Sequential is the simplest and what most projects start with.

---

## Token Usage

This demo is designed to be extremely light:
- Agent prompts: ~30 words each
- Task prompts: ~20 words each
- Expected LLM output: 1 sentence + 3-line haiku
- Total per run: **~300-500 tokens** (well within any free tier)
