// =========================================================================
// ==   TITAN LEARNING: CREW AI                                           ==
// ==   15-Slide, 30-Minute Presentation for Software Development Team    ==
// ==   Design: EMPRI-Inspired Template (Sidebar Gradient, Modern Sleek)  ==
// =========================================================================

#import "@preview/cetz:0.3.4": canvas, draw

// --- 1. GLOBAL THEME & COLOR PALETTE ---

#let primary-color = rgb("#071a30")
#let accent-color = rgb("#799db5")
#let secondary-accent = rgb("#658cba")
#let formula-bg = rgb("#EBF5FB")
#let code-bg = rgb("#F8F9FA")
#let code-border = rgb("#E9ECEF")
#let glass-fill = rgb(255, 255, 255, 230)

// Sidebar Gradient
#let sidebar-gradient = gradient.linear(
  rgb("#071a30"),
  rgb("#2b5170"),
  angle: 40deg
)

// --- 2. FONT SETTINGS ---

#set text(
  font: "Calibri",
  size: 20pt,
  fill: rgb("#2c3e50")
)

// Code block styling
#show raw.where(block: true): block.with(
  fill: code-bg,
  stroke: 1pt + code-border,
  inset: 12pt,
  radius: 4pt,
  width: 100%,
)
#show raw.where(block: true): set text(
  font: "Consolas",
  size: 10pt,
  fill: rgb("#1a202c")
)
#show raw.where(block: false): box.with(
  fill: rgb("#f0f0f0"),
  inset: (x: 4pt, y: 2pt),
  outset: (y: 2pt),
  radius: 3pt,
)
#show raw.where(block: false): set text(
  font: "Consolas",
  size: 12pt,
  fill: rgb("#c7254e")
)

// --- 3. PAGE LAYOUT ---

#set page(
  paper: "presentation-16-9",
  fill: rgb("#f4f4f8"),
  margin: (left: 3cm, right: 1cm, top: 3.5cm, bottom: 2cm),
)

// --- 4. HELPER COMPONENTS ---

#let slide(title: none, reference: none, body) = {
  pagebreak(weak: true)
  set page(
    background: {
      place(left, rect(width: 2cm, height: 100%, fill: sidebar-gradient))
      place(top + right, rect(width: 80%, height: 100%, fill: gradient.linear(rgb("#ffffff00"), rgb("#d8d8f2"), angle: 15deg)))
    },
    header: if title != none {
      place(top + left, dx: 0cm, dy: 1cm,
        block(width: 90%)[
          #text(weight: "bold", size: 26pt, fill: primary-color, title)
          #v(0.2em)
          #line(length: 100%, stroke: 2pt + accent-color)
        ]
      )
    } else { none },
    footer: {
      if reference != none {
        place(bottom + right, dx: -1cm, dy: -0.5cm,
          block(
            fill: glass-fill, inset: 8pt, radius: 4pt,
            text(size: 9pt, style: "italic", fill: rgb("#555555"), reference)
          )
        )
      }
      context {
        let page_num = counter(page).get().first()
        let total_pages = counter(page).final().last()
        let dots = range(1, total_pages + 1).map(i => circle(
          radius: if i == page_num { 4pt } else { 3pt },
          fill: if i == page_num { secondary-accent } else { rgb("#cccccc") }
        ))
        place(bottom + left, dx: 0cm, dy: -1cm, stack(dir: ltr, spacing: 4pt, ..dots))
      }
    }
  )
  if title != none { place(hide(heading(level: 1, title))) }
  body
}

#let title-slide(title, subtitle, author, date) = {
  pagebreak(weak: true)
  set page(header: none, footer: none)
  place(top + left, dx: -3cm, dy: -3.5cm,
    rect(width: 100% + 4cm, height: 100% + 6cm, fill: sidebar-gradient)[
      #place(center + horizon)[
        #block(stroke: none, inset: 2em)[
          #text(size: 36pt, weight: "bold", fill: white, title)
          #v(1em)
          #text(size: 22pt, weight: "light", fill: rgb("#b5cde8"), subtitle)
          #v(1em)
          #line(length: 50%, stroke: 2pt + white)
          #v(1em)
          #text(size: 18pt, fill: white, author)
          #v(0.5em)
          #text(size: 16pt, fill: rgb("#b5cde8"), style: "italic", date)
        ]
      ]
    ]
  )
}

#let section-slide(section-name) = {
  pagebreak(weak: true)
  set page(header: none, footer: none)
  place(top + left, dx: -3cm, dy: -3.5cm,
    rect(width: 100% + 4cm, height: 100% + 6cm, fill: primary-color)[
      #place(center + horizon)[
        #block(stroke: none, inset: 2em)[
          #line(length: 30%, stroke: 2pt + accent-color)
          #v(0.8em)
          #text(size: 32pt, weight: "bold", fill: accent-color, section-name)
          #v(0.8em)
          #line(length: 30%, stroke: 2pt + accent-color)
        ]
      ]
    ]
  )
}

#let end-slide() = {
  pagebreak(weak: true)
  set page(header: none, footer: none)
  place(top + left, dx: -3cm, dy: -3.5cm,
    rect(width: 100% + 4cm, height: 100% + 6cm, fill: sidebar-gradient)[
      #place(center + horizon)[
        #block(stroke: none, inset: 2em)[
          #text(size: 48pt, weight: "bold", fill: white, "Thank You!")
          #v(1em)
          #line(length: 40%, stroke: 2pt + accent-color)
          #v(1em)
          #text(size: 20pt, fill: rgb("#b5cde8"), "Questions & Discussion")
          #v(0.5em)
          #text(size: 16pt, fill: accent-color, style: "italic", "Let's Build Some Crews!")
        ]
      ]
    ]
  )
}

#let formula-box(content) = {
  v(0.3em)
  align(center)[
    #block(
      fill: formula-bg,
      stroke: (left: 3pt + secondary-accent, rest: 0.5pt + accent-color.lighten(40%)),
      radius: 6pt,
      inset: 1em,
      width: 100%,
      text(size: 20pt, fill: primary-color, content)
    )
  ]
  v(0.3em)
}

#let styled-table(headers, data, title: "") = {
  if title != "" { text(weight: "bold", size: 15pt, fill: primary-color, title); v(0.3em) }
  let header-content = headers.map(h => text(weight: "bold", size: 13pt, fill: white, h))
  let cell-content = ()
  for row in data {
    for item in row {
      cell-content.push(text(size: 12pt, item))
    }
  }
  table(
    columns: (1fr,) * headers.len(),
    inset: 10pt,
    align: left,
    stroke: 0.5pt + accent-color.lighten(60%),
    fill: (x, y) => if y == 0 { primary-color } else if calc.even(y) { formula-bg.lighten(20%) } else { white },
    table.header(..header-content),
    ..cell-content
  )
}

#let concept-box(title: "", content, color: secondary-accent) = {
  block(
    fill: formula-bg.lighten(40%),
    stroke: (left: 4pt + color, rest: 0.5pt + accent-color.lighten(60%)),
    radius: (right: 6pt, left: 0pt),
    inset: 12pt,
    width: 100%,
    [
      #if title != "" [*#text(size: 15pt, fill: primary-color, title)* \ ]
      #text(size: 13pt, content)
    ]
  )
}

#let info-card(title: "", content, icon: "") = {
  block(
    fill: formula-bg,
    stroke: (left: 3pt + accent-color, rest: 0.5pt + accent-color.lighten(40%)),
    radius: 6pt,
    inset: 12pt,
    width: 100%,
    [
      #if title != "" [
        #text(size: 14pt, weight: "bold", fill: primary-color, [#icon #title])
        #v(0.2em)
      ]
      #text(size: 13pt, content)
    ]
  )
}

#let code-box(title: "", content) = {
  block(
    fill: code-bg,
    stroke: (left: 3pt + secondary-accent, rest: 0.5pt + code-border),
    radius: 6pt,
    inset: 0pt,
    width: 100%,
    [
      #if title != "" [
        #block(fill: formula-bg, width: 100%, inset: 8pt, radius: (top: 6pt))[
          #text(size: 12pt, weight: "bold", fill: primary-color, title)
        ]
      ]
      #block(inset: 12pt)[
        #set text(font: "Consolas", size: 10pt, fill: rgb("#1a202c"))
        #content
      ]
    ]
  )
}

// =========================================================================
// PRESENTATION CONTENT — 15 SLIDES (~30 MINUTES)
// =========================================================================

// =======================================================
// SLIDE 1: Title Slide
// 0:00 – Title
// =======================================================
#title-slide(
  "Titan Learning — Crew AI",
  "Orchestrating AI Agents That Work as a Team",
  "[Your Name]",
  "[Session Date]",
)

// =======================================================
// SLIDE 2: Agenda
// 0:01 – Agenda
// =======================================================
#slide(
  title: "Agenda"
)[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    concept-box(title: "Concepts", [
      - What is CrewAI? \
      - Core Building Blocks (Agents, Tasks, Crews) \
      - CrewAI vs. LangGraph vs. DSPy \
      - When to Use Each Framework \
      - Real-World Use Cases
    ]),
    concept-box(title: "Hands-On", [
      - Architecture & Agent Flow \
      - Project Structure & Setup \
      - YAML Configuration Deep Dive \
      - Code Walkthrough \
      - Live Demo
    ], color: accent-color),
  )
  #v(0.5em)
  #info-card(title: "Session Format", [
    30 minutes · 15 slides · Concept overview → Architecture → Live demo
  ])
]

// =======================================================
// SLIDE 3: What is CrewAI?
// 0:02 – High-level overview
// =======================================================
#slide(
  title: "What is CrewAI?",
  reference: "docs.crewai.com"
)[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.2em,
    concept-box(title: "The Core Idea", [
      CrewAI is a Python framework for orchestrating *role-playing AI agents* that collaborate to complete complex tasks. \
      \
      Think of it as *assembling a team of specialists* — each agent has a *role*, a *goal*, and a *backstory* — and letting them work together autonomously.
    ]),
    concept-box(title: "Why It Matters", [
      - *Multi-agent collaboration:* Agents delegate and share context \
      - *Role-based design:* Each agent is a domain expert \
      - *Process control:* Sequential or hierarchical execution \
      - *Tool integration:* Agents can use APIs, search, file I/O \
      - *Production-ready:* Built-in memory, caching, guardrails
    ], color: accent-color),
  )
  #v(0.5em)
  #info-card(title: "One-Liner", [
    CrewAI lets you define a *team of AI agents* in YAML, wire them together in Python, and *kick off* autonomous workflows — like running a virtual software team.
  ])
]

// =======================================================
// SLIDE 4: Core Building Blocks
// 0:04 – Agents, Tasks, Crews
// =======================================================
#slide(
  title: "Core Building Blocks"
)[
  #v(0.3em)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 1em,
    concept-box(title: "Agent", [
      An autonomous unit with: \
      \
      - *Role:* Job title (e.g. "Researcher") \
      - *Goal:* What it aims to achieve \
      - *Backstory:* Persona & domain context \
      - *Tools:* External capabilities \
      \
      _The worker._
    ], color: rgb("#3498db")),
    concept-box(title: "Task", [
      A unit of work assigned to an agent: \
      \
      - *Description:* What to do \
      - *Expected output:* Success criteria \
      - *Agent:* Who does it \
      - *Context:* Dependencies on other tasks \
      \
      _The assignment._
    ], color: rgb("#27ae60")),
    concept-box(title: "Crew", [
      The orchestrator that ties it all together: \
      \
      - *Agents:* Team members \
      - *Tasks:* Work to be done \
      - *Process:* Sequential or Hierarchical \
      - *Kickoff:* Starts execution \
      \
      _The team manager._
    ], color: rgb("#9b59b6")),
  )
  #v(0.5em)
  #info-card(title: "Mental Model", [
    *Agent* = Employee with a job description · *Task* = Work ticket with acceptance criteria · *Crew* = The project team with a workflow
  ])
]

// =======================================================
// SLIDE 5: CrewAI vs. LangGraph vs. DSPy
// 0:07 – Framework comparison
// =======================================================
#slide(
  title: "CrewAI vs. LangGraph vs. DSPy"
)[
  #v(0.2em)
  #styled-table(
    ("", "CrewAI", "LangGraph", "DSPy"),
    (
      ("Paradigm", "Role-based multi-agent crews", "Stateful graph of LLM nodes", "Programmatic prompt optimization"),
      ("Abstraction", "High — YAML + decorators", "Medium — nodes, edges, state", "Low — signatures, modules, optimizers"),
      ("Orchestration", "Sequential / Hierarchical", "Arbitrary DAGs & cycles", "Compiler-driven pipelines"),
      ("Strengths", "Rapid prototyping, role design", "Complex branching, human-in-loop", "Prompt tuning, few-shot learning"),
      ("Config style", "YAML agents & tasks", "Python graph builder", "Pure Python declarations"),
      ("Best for", "Team-like workflows", "Stateful, conditional pipelines", "Optimizing LLM accuracy"),
    ),
  )
  #v(0.3em)
  #info-card(title: "Key Takeaway", [
    *CrewAI* = easiest to start, role-centric. *LangGraph* = most flexible, graph-based. *DSPy* = prompt engineering at scale. They solve *different problems*.
  ])
]

// =======================================================
// SLIDE 6: When to Use Each
// 0:10 – Decision guide
// =======================================================
#slide(
  title: "When to Use Each Framework"
)[
  #v(0.3em)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 1em,
    block(
      fill: white,
      stroke: 2pt + rgb("#3498db"),
      radius: 8pt,
      inset: 14pt,
      width: 100%,
    )[
      #text(weight: "bold", fill: rgb("#3498db"), size: 14pt, "Use CrewAI When...")
      #v(0.3em)
      #text(size: 12pt)[
        - Your problem maps to a *team of specialists* \
        - You want *fast setup* with YAML configs \
        - Tasks flow *sequentially* or via delegation \
        - You need *role-based* autonomy \
        - Building content pipelines, research bots, dev teams
      ]
    ],
    block(
      fill: white,
      stroke: 2pt + rgb("#27ae60"),
      radius: 8pt,
      inset: 14pt,
      width: 100%,
    )[
      #text(weight: "bold", fill: rgb("#27ae60"), size: 14pt, "Use LangGraph When...")
      #v(0.3em)
      #text(size: 12pt)[
        - You need *complex branching* logic \
        - Workflows require *cycles* or loops \
        - *Human-in-the-loop* approval steps \
        - State must persist across nodes \
        - Building chatbots, approval flows, multi-step reasoning
      ]
    ],
    block(
      fill: white,
      stroke: 2pt + rgb("#9b59b6"),
      radius: 8pt,
      inset: 14pt,
      width: 100%,
    )[
      #text(weight: "bold", fill: rgb("#9b59b6"), size: 14pt, "Use DSPy When...")
      #v(0.3em)
      #text(size: 12pt)[
        - You need to *optimize prompts* automatically \
        - Accuracy on benchmarks matters most \
        - Building *retrieval-augmented* pipelines \
        - You want *compiler-driven* prompt tuning \
        - Research-grade NLP tasks
      ]
    ],
  )
  #v(0.5em)
  #info-card(title: "Rule of Thumb", [
    *"Who does what?"* → CrewAI · *"What happens next?"* → LangGraph · *"How do I say it best?"* → DSPy
  ])
]

// =======================================================
// SLIDE 7: Real-World Use Cases
// 0:13 – Use cases
// =======================================================
#slide(
  title: "Real-World Use Cases"
)[
  #v(0.2em)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    concept-box(title: "Software Development Crew", [
      *Agents:* Product Manager, Developer, QA Tester, Tech Writer \
      \
      The PM breaks down a feature request → Developer writes code → QA writes tests → Tech Writer produces docs. \
      \
      _Automates the entire sprint cycle for small features._
    ], color: rgb("#3498db")),
    concept-box(title: "Research & Report Writing", [
      *Agents:* Researcher, Analyst, Editor \
      \
      Researcher gathers sources → Analyst synthesizes key findings → Editor produces a formatted report. \
      \
      _Turn a topic into a polished brief in minutes._
    ], color: rgb("#27ae60")),
  )
  #v(0.5em)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    concept-box(title: "Customer Support Triage", [
      *Agents:* Classifier, Resolver, Escalator \
      \
      Classifier categorizes tickets → Resolver drafts responses → Escalator flags complex issues for humans.
    ], color: rgb("#e67e22")),
    concept-box(title: "Content Marketing Pipeline", [
      *Agents:* SEO Analyst, Copywriter, Social Media Manager \
      \
      SEO identifies keywords → Copywriter drafts blog post → Social Manager creates platform-specific snippets.
    ], color: rgb("#9b59b6")),
  )
  #v(0.3em)
  #info-card(title: "Bottom Line", [
    Any workflow that involves *multiple specialist roles collaborating on a shared deliverable* is a perfect CrewAI candidate.
  ])
]

// =======================================================
// SLIDE 8: Architecture – How Agents Work Together
// 0:16 – Architecture diagram
// =======================================================
#slide(
  title: "Architecture: How Agents Work Together"
)[
  #v(0.3em)
  // Architecture flow: User → Crew → Agents → Output
  #align(center)[
    #canvas(length: 1cm, {
      import draw: *

      // ── User Input ──
      rect((0, 3.5), (2.8, 5.5), fill: formula-bg, stroke: 1.5pt + rgb("#3498db"), radius: 0.2)
      content((1.4, 4.9), text(size: 11pt, weight: "bold", fill: primary-color, "User Input"))
      content((1.4, 4.3), text(size: 9pt, fill: rgb("#555"), "topic, query,\nor data"))

      // Arrow to Crew
      line((2.8, 4.5), (4.0, 4.5), stroke: 2pt + accent-color, mark: (end: ">"))

      // ── Crew Orchestrator ──
      rect((4.0, 2.0), (10.5, 7.0), fill: rgb(255, 255, 255, 200), stroke: 2pt + primary-color, radius: 0.3)
      content((7.25, 6.5), text(size: 13pt, weight: "bold", fill: primary-color, "Crew (Orchestrator)"))

      // Process label
      rect((4.5, 5.5), (7.0, 6.1), fill: accent-color.lighten(70%), stroke: 0.5pt + accent-color, radius: 0.15)
      content((5.75, 5.8), text(size: 9pt, weight: "bold", fill: primary-color, "Process: Sequential"))

      // Agent 1
      rect((4.5, 3.3), (7.2, 5.1), fill: formula-bg, stroke: 1.5pt + rgb("#3498db"), radius: 0.15)
      content((5.85, 4.7), text(size: 10pt, weight: "bold", fill: rgb("#3498db"), "Agent 1"))
      content((5.85, 4.25), text(size: 8pt, fill: rgb("#555"), "Role: Theme Analyst"))
      content((5.85, 3.8), text(size: 8pt, fill: rgb("#555"), "Task: analyze_theme"))

      // Arrow between agents
      line((7.2, 4.2), (7.8, 4.2), stroke: 2pt + rgb("#27ae60"), mark: (end: ">"))
      content((7.5, 4.6), text(size: 7pt, fill: rgb("#27ae60"), "context"))

      // Agent 2
      rect((7.8, 3.3), (10.2, 5.1), fill: formula-bg, stroke: 1.5pt + rgb("#27ae60"), radius: 0.15)
      content((9.0, 4.7), text(size: 10pt, weight: "bold", fill: rgb("#27ae60"), "Agent 2"))
      content((9.0, 4.25), text(size: 8pt, fill: rgb("#555"), "Role: Haiku Poet"))
      content((9.0, 3.8), text(size: 8pt, fill: rgb("#555"), "Task: write_haiku"))

      // LLM box below
      rect((5.5, 2.3), (8.8, 3.0), fill: primary-color, stroke: 1pt + primary-color, radius: 0.15)
      content((7.15, 2.65), text(size: 9pt, weight: "bold", fill: white, "LLM (GPT-4o / Claude / Ollama)"))

      // Dashed lines from agents to LLM
      line((5.85, 3.3), (6.5, 3.0), stroke: (paint: rgb("#3498db"), thickness: 1pt, dash: "dashed"))
      line((9.0, 3.3), (7.8, 3.0), stroke: (paint: rgb("#27ae60"), thickness: 1pt, dash: "dashed"))

      // Arrow to output
      line((10.5, 4.5), (11.5, 4.5), stroke: 2pt + accent-color, mark: (end: ">"))

      // ── Final Output ──
      rect((11.5, 3.5), (14.3, 5.5), fill: formula-bg, stroke: 1.5pt + rgb("#9b59b6"), radius: 0.2)
      content((12.9, 4.9), text(size: 11pt, weight: "bold", fill: primary-color, "Final Output"))
      content((12.9, 4.3), text(size: 9pt, fill: rgb("#555"), "result.raw\n(structured text)"))
    })
  ]
  #v(0.3em)
  #align(center)[#text(size: 10pt, style: "italic", fill: rgb("#555555"), "Figure 1. CrewAI sequential execution — agents process tasks in order, passing context downstream.")]
  #v(0.3em)
  #info-card(title: "How It Works", [
    `crew.kickoff(inputs)` starts execution. Each agent receives its task, calls the *LLM*, and passes output as *context* to the next agent. The final task's output is the crew result.
  ])
]

// =======================================================
// SLIDE 9: Project Structure
// 0:18 – File layout
// =======================================================
#slide(
  title: "Project Structure"
)[
  #grid(
    columns: (1.2fr, 1fr),
    gutter: 1.2em,
    [
      #code-box(title: "Standard CrewAI Project Layout")[
        ```
        my_crew/
        ├── pyproject.toml          # Dependencies & scripts
        ├── .env                    # API keys (OPENAI_API_KEY)
        └── src/
            └── my_crew/
                ├── __init__.py
                ├── crew.py         # Agents, Tasks, Crew
                ├── main.py         # Entry point (kickoff)
                └── config/
                    ├── agents.yaml # Agent definitions
                    └── tasks.yaml  # Task definitions
        ```
      ]
    ],
    [
      #v(0.5em)
      #concept-box(title: "Key Files", [
        `agents.yaml` \
        Defines *who* (role, goal, backstory) \
        \
        `tasks.yaml` \
        Defines *what* (description, output, agent) \
        \
        `crew.py` \
        Wires agents + tasks via decorators \
        \
        `main.py` \
        Calls `crew.kickoff()`
      ])
      #v(0.3em)
      #info-card(title: "Scaffold Command", [
        `crewai create crew my_crew` \
        Generates this entire structure.
      ])
    ]
  )
]

// =======================================================
// SLIDE 10: YAML Config – Agents
// 0:20 – agents.yaml deep dive
// =======================================================
#slide(
  title: "Defining Agents (agents.yaml)"
)[
  #grid(
    columns: (1.2fr, 1fr),
    gutter: 1.2em,
    [
      #code-box(title: "config/agents.yaml")[
        ```yaml
        theme_analyst:
          role: "Theme Analyst"
          goal: >
            Pick one vivid poetic angle
            for the word '{topic}'.
          backstory: >
            You are a literary analyst who finds
            the most evocative angle in any subject.
            Respond in ONE short sentence.

        haiku_poet:
          role: "Haiku Poet"
          goal: >
            Write a single haiku (5-7-5 syllables)
            about the theme you receive.
          backstory: >
            You are a minimalist poet.
            Output ONLY the three-line haiku.
        ```
      ]
    ],
    [
      #v(0.5em)
      #styled-table(
        ("Field", "Purpose"),
        (
          ("role", "The agent's job title / persona"),
          ("goal", "What the agent is trying to achieve"),
          ("backstory", "Persona context that shapes behavior"),
          ("{topic}", "Variable — injected at kickoff"),
        ),
        title: "Agent YAML Schema"
      )
      #v(0.3em)
      #info-card(title: "Design Tip", [
        The *backstory* is your prompt engineering lever. A well-crafted backstory dramatically improves output quality.
      ])
    ]
  )
]

// =======================================================
// SLIDE 11: YAML Config – Tasks
// 0:22 – tasks.yaml deep dive
// =======================================================
#slide(
  title: "Defining Tasks (tasks.yaml)"
)[
  #grid(
    columns: (1.2fr, 1fr),
    gutter: 1.2em,
    [
      #code-box(title: "config/tasks.yaml")[
        ```yaml
        analyze_theme:
          description: >
            The user gave the word '{topic}'.
            Pick ONE specific poetic angle.
            Reply in a single sentence, max 15 words.
          expected_output: >
            One sentence describing the poetic angle.
          agent: theme_analyst

        write_haiku:
          description: >
            Using the theme from the previous analysis,
            write a haiku. Format: three lines,
            5-7-5 syllables. Nothing else.
          expected_output: >
            A three-line haiku (5-7-5 syllable pattern).
          agent: haiku_poet
          context:
            - analyze_theme
        ```
      ]
    ],
    [
      #v(0.5em)
      #styled-table(
        ("Field", "Purpose"),
        (
          ("description", "Instructions for the agent"),
          ("expected_output", "Acceptance criteria for the result"),
          ("agent", "Which agent executes this task"),
          ("context", "Tasks whose output is passed as input"),
        ),
        title: "Task YAML Schema"
      )
      #v(0.3em)
      #info-card(title: "Context Chaining", [
        `context: [analyze_theme]` means `write_haiku` receives the *output* of `analyze_theme` automatically. This is how agents collaborate.
      ])
    ]
  )
]

// =======================================================
// SLIDE 12: The Crew Class (crew.py)
// 0:24 – Code walkthrough
// =======================================================
#slide(
  title: "Wiring It Together (crew.py)"
)[
  #set text(size: 11pt)
  #grid(
    columns: (1.3fr, 1fr),
    gutter: 1em,
    [
      #code-box(title: "crew.py — The Orchestrator")[
        ```python
        from crewai import Agent, Crew, Process, Task
        from crewai.project import CrewBase, agent, crew, task

        @CrewBase
        class DemoCrew:
            """2-agent crew: Theme Analyst → Haiku Poet."""

            agents_config = "config/agents.yaml"
            tasks_config  = "config/tasks.yaml"

            @agent
            def theme_analyst(self) -> Agent:
                return Agent(
                    config=self.agents_config["theme_analyst"],
                    verbose=True,
                )

            @agent
            def haiku_poet(self) -> Agent:
                return Agent(
                    config=self.agents_config["haiku_poet"],
                    verbose=True,
                )

            @task
            def analyze_theme(self) -> Task:
                return Task(
                    config=self.tasks_config["analyze_theme"])

            @task
            def write_haiku(self) -> Task:
                return Task(
                    config=self.tasks_config["write_haiku"])

            @crew
            def crew(self) -> Crew:
                return Crew(
                    agents=self.agents,
                    tasks=self.tasks,
                    process=Process.sequential,
                    verbose=True,
                )
        ```
      ]
    ],
    [
      #v(0.5em)
      #concept-box(title: "Key Decorators", [
        `@CrewBase` \
        Marks the class as a crew definition \
        \
        `@agent` \
        Registers a method as an agent factory \
        \
        `@task` \
        Registers a method as a task factory \
        \
        `@crew` \
        Builds the crew from registered agents & tasks
      ])
      #v(0.3em)
      #info-card(title: "Magic Properties", [
        `self.agents` and `self.tasks` are *auto-populated* by the decorators — no manual list needed.
      ])
    ]
  )
]

// =======================================================
// SLIDE 13: Running the Crew (main.py)
// 0:26 – Execution entry point
// =======================================================
#slide(
  title: "Running the Crew (main.py)"
)[
  #grid(
    columns: (1.2fr, 1fr),
    gutter: 1.2em,
    [
      #code-box(title: "main.py — Entry Point")[
        ```python
        from dotenv import load_dotenv
        load_dotenv()       # loads OPENAI_API_KEY from .env

        from demo_crew.crew import DemoCrew

        def run():
            topic = input("Enter a topic: ").strip() or "rain"
            result = DemoCrew().crew().kickoff(
                inputs={"topic": topic}
            )
            print(result.raw)

        if __name__ == "__main__":
            run()
        ```
      ]
      #v(0.5em)
      #code-box(title: "Terminal Commands")[
        ```bash
        # Install
        pip install crewai python-dotenv

        # Scaffold a new project
        crewai create crew my_crew

        # Run (via pyproject.toml script)
        poetry run demo_crew
        ```
      ]
    ],
    [
      #v(0.5em)
      #concept-box(title: "Execution Flow", [
        1. Load environment variables (API key) \
        2. Instantiate the `DemoCrew` class \
        3. Call `.crew()` to build the Crew \
        4. `.kickoff(inputs={...})` starts execution \
        5. `result.raw` contains final output
      ])
      #v(0.3em)
      #styled-table(
        ("Package", "Purpose"),
        (
          ([`crewai`], "Core framework (agents, tasks, crews)"),
          ([`python-dotenv`], "Load .env files for API keys"),
          ([`crewai-tools`], "Pre-built tools (search, file, scrape)"),
        ),
        title: "Essential Packages"
      )
    ]
  )
]

// =======================================================
// SLIDE 14: Key Concepts Cheat Sheet
// 0:28 – Quick reference
// =======================================================
#slide(
  title: "Key Concepts Cheat Sheet"
)[
  #v(0.2em)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    [
      #styled-table(
        ("Keyword", "What It Does"),
        (
          ([`@CrewBase`], "Marks a class as a crew definition"),
          ([`@agent`], "Registers an agent factory method"),
          ([`@task`], "Registers a task factory method"),
          ([`@crew`], "Builds the crew from all registered parts"),
          ([`Process.sequential`], "Tasks run in defined order"),
          ([`Process.hierarchical`], "Manager agent delegates tasks"),
          ([`kickoff(inputs={})`], "Starts crew execution with variables"),
          ([`result.raw`], "Final text output from the crew"),
        ),
        title: "Decorators & API"
      )
    ],
    [
      #styled-table(
        ("YAML Field", "Applies To"),
        (
          ([`role`], "Agent — job title / persona"),
          ([`goal`], "Agent — objective to achieve"),
          ([`backstory`], "Agent — persona prompt engineering"),
          ([`description`], "Task — instructions for the agent"),
          ([`expected_output`], "Task — acceptance criteria"),
          ([`agent`], "Task — which agent executes it"),
          ([`context`], "Task — depends on other tasks' output"),
          ([`tools`], "Agent — list of tool classes"),
        ),
        title: "YAML Configuration"
      )
    ]
  )
  #v(0.3em)
  #info-card(title: "Process Types", [
    *Sequential:* Task 1 → Task 2 → Task 3 (pipeline). *Hierarchical:* A manager agent dynamically assigns tasks to workers based on their roles.
  ])
]

// =======================================================
// SLIDE 15: Live Demo & Wrap-Up
// 0:29 – Demo transition + summary
// =======================================================
#slide(
  title: "Live Demo & Wrap-Up"
)[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.2em,
    [
      #concept-box(title: "What We Covered", [
        - *CrewAI* orchestrates role-playing AI agents as a team \
        - *Agents* have roles, goals, backstories \
        - *Tasks* chain via context dependencies \
        - *Crews* manage process flow (sequential / hierarchical) \
        - YAML config + Python decorators = rapid setup
      ])
      #v(0.5em)
      #concept-box(title: "CrewAI vs. Alternatives", [
        - *CrewAI:* Team metaphor, YAML-first, fast to prototype \
        - *LangGraph:* Graph-based, stateful, complex branching \
        - *DSPy:* Prompt optimization, compiler-driven
      ], color: accent-color)
    ],
    [
      #v(0.5em)
      #block(
        fill: primary-color,
        radius: 8pt,
        inset: 16pt,
        width: 100%,
      )[
        #text(size: 16pt, weight: "bold", fill: accent-color, "Live Demo")
        #v(0.5em)
        #text(size: 13pt, fill: white)[
          1. Walk through the demo_crew project \
          #v(0.2em)
          2. Run `poetry run demo_crew` \
          #v(0.2em)
          3. Watch agents collaborate in real-time \
          #v(0.2em)
          4. Observe context passing between agents \
          #v(0.2em)
          5. Inspect the final haiku output
        ]
      ]
      #v(0.5em)
      #info-card(title: "Try It Yourself", [
        ```
        git clone <repo>
        cd demo_crew
        poetry install
        poetry run demo_crew
        ```
      ])
    ]
  )
]

// =======================================================
// END SLIDE: Thank You
// =======================================================
#end-slide()
