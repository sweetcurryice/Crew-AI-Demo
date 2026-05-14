from crewai import Agent, Crew, Process, Task
from crewai.project import CrewBase, agent, crew, task


@CrewBase
class DemoCrew:
    """Minimal 2-agent crew: Theme Analyst → Haiku Poet."""

    agents_config = "config/agents.yaml"
    tasks_config = "config/tasks.yaml"

    # ── Agents ──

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

    # ── Tasks ──

    @task
    def analyze_theme(self) -> Task:
        return Task(config=self.tasks_config["analyze_theme"])

    @task
    def write_haiku(self) -> Task:
        return Task(config=self.tasks_config["write_haiku"])

    # ── Crew ──

    @crew
    def crew(self) -> Crew:
        return Crew(
            agents=self.agents,   # auto-collected by @agent decorators
            tasks=self.tasks,     # auto-collected by @task decorators
            process=Process.sequential,  # tasks run in order
            verbose=True,
        )
