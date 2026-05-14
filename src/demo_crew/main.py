from dotenv import load_dotenv

load_dotenv()

from demo_crew.crew import DemoCrew


def run():
    topic = input("Enter a word or topic: ").strip() or "rain"
    result = DemoCrew().crew().kickoff(inputs={"topic": topic})
    print("\n" + "=" * 40)
    print("HAIKU:")
    print("=" * 40)
    print(result.raw)


if __name__ == "__main__":
    run()
