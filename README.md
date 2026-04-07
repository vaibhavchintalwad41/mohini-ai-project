# 🤖 MOHINI AI: Advanced AI Developer Assistant Platform

> **MOHINI AI** is a professional-grade, autonomous AI Developer Assistant. Built in Java, it bridges the gap between raw LLM chat and production engineering by offering a suite of intelligent tools for software architecture, code generation, security auditing, and professional learning.

---

## 💎 Project Philosophy

MOHINI is designed for developers who value **privacy**, **speed**, and **agency**. Unlike web-based AI tools, MOHINI operates as a heavy-client desktop application, giving you a centralized workspace for your entire development lifecycle.

### 🛡 Core Pillars

*   **🔒 Local-First Security**: Your API keys, chat history, and project notes never leave your machine. Everything is persisted using industrial-grade **AES-256 encryption**.
*   **⚙️ Autonomous Execution**: The system doesn't just suggest code; it plans architectures. It understands file relationships and dependency hierarchies.
*   **🎓 Educational Synergy**: MOHINI acts as a "Senior Peer." It explains the *why* behind every refactor, helping you grow while you build.

---

## 🚀 Technical Features in Detail

### 🛠 1. AI Developer Suite (The "Forge")
*   **Autonomous Project Planner**: Describe a high-level idea (e.g., "Build a Spring Boot library management system"), and MOHINI generates a multi-directory architecture plan, defines module responsibilities, and drafts class stubs.
*   **Deep-Trace Debugger**: Paste raw stack traces. The system performs a multi-pass analysis to identify root causes, from thread deadlocks to simple null pointers, providing a "Fix & Explanation" package.
*   **Structural Refactoring**: Re-write code to adhere to specific design patterns (Singleton, Factory, Strategy) or to optimize for O(n) complexity.
*   **Documentation Automation**: Instantly generates rich Javadocs/Docstrings with parameter descriptions and usage examples tailored to your specific code context.

### 🧠 2. Intelligence & Visuals
*   **Concept Mapping**: Generate recursive visual diagrams of project structures or technical concepts using MOHINI's built-in vector rendering engine.
*   **Intent Clarification**: If a prompt is vague, the IntentAnalyzer module interrupts to ask logical follow-up questions instead of guessing.
*   **Fact-Check Guard**: Integrated hallucination detection that cross-references AI claims against known technical documentation patterns.

### 📁 3. Knowledge Management
*   **Encrypted Smart Notes**: A markdown-ready editor for technical documentation, thoughts, and snippets—all secured with your master key.
*   **Persistent To-Dos**: A locally synchronized task manager that keeps your project goals tied to your AI assistant.
*   **Research Roadmaps**: Transforms a "Learning Goal" into a structured 8-week curriculum with weekly targets and resource suggestions.

---

## ⚡ Comprehensive Command Catalog

MOHINI uses a high-performance slash-command system for rapid, keyboard-first navigation.

| Command | Syntax | Detailed Description |
| :--- | :--- | :--- |
| **`/agent`** | `/agent [goal]` | Triggers the TaskPlanner to orchestrate a multi-step project execution. |
| **`/debug`** | `/debug [code/log]` | Analyzes code snippets for bugs, security flaws, and performance leaks. |
| **`/visualize`**| `/visualize [topic]` | Renders a native GFX2D diagram of project architecture or technical concepts. |

| **`/roadmap`** | `/roadmap [skill]` | Generates a structured learning path with milestones and check-ins. |
| **`/ppt`** | `/ppt [subject]` | Compiles current research/context into a multi-slide PowerPoint file. |
| **`/brain`** | `/brain search [q]` | Queries the locally stored knowledge graph and linked project data. |
| **`/quiz`** | `/quiz [topic]` | Generates a 10-question technical competency test with instant feedback. |
| **`/analyze`** | `/analyze [file]` | Performs deep content extraction on PDFs or text files using PDFBox. |
| **`/compare`** | `/compare [a] [b]` | Structural comparison between two frameworks, libraries, or patterns. |
| **`/summarize`**| `/summarize [text]` | Compresses long documentation into bulleted key takeaways. |
| **`/todo`** | `/todo add [task]` | Syncs a task to your persistent local project board. |
| **`/notes`** | `/notes save [msg]` | Commits a technical note to the AES-encrypted storage. |

---

## 📂 Project Architecture

MOHINI is built on a modular, service-oriented architecture designed for extensibility.

```text
src/main/java/com/mohini/
├── ai/                  # Intelligence Layer: API orchestration & Message handling.
├── dev/                 # Forge Layer: Code Generation, Validation, & Refactoring.
├── commands/            # Interface Layer: Slash command parsing and routing.
├── learning/            # Pedagogy Layer: Roadmap generation and Quiz engines.
├── services/            # Logic Layer: Memory management, Fact-checking, Document analysis.
├── storage/             # Persistence Layer: AES-256 Encrypted JSON handling.
├── ui/                  # Presentation Layer: Main GUI, Theme management (FlatLaf).
├── visualization/       # Graphics Layer: Native GFX2D rendering for diagrams.
└── utils/               # Foundation Layer: Configs, Validators, and Security utils.
```

---

## ⚙️ Setup & Installation

### Prerequisites
*   **Java Development Kit (JDK) 11 or higher**.
*   **Apache Maven 3.6+**.
*   **OpenRouter API Key** for LLM access.

### Installation Steps
1.  **Clone the Repository**:
    `git clone https://github.com/IDZz/MohiniAI.git`
2.  **Configure Security**:
    Set your API Key as an environment variable:
    `SET OPENROUTER_API_KEY=your_key_here`
3.  **Build the Project**:
    `mvn clean package`
4.  **Launch**:
    `java -jar target/MohiniAI-1.0.jar`

---

## 🛡 Security & Privacy Notice

MOHINI uses **AES-256 (Advanced Encryption Standard)** for all local storage.
*   **API Keys**: Masked and encrypted before disk commit.
*   **History**: Chat logs are never sent to external servers except to the LLM endpoint during active requests.
*   **Local-Only**: No external database is used; your data stays in `/data/` and `/storage/`.

---

## 🤝 Project Links
*   **Official Website**: [Mohini AI Platform](website/index.html)
*   **Lead Developer**: [@IDZz](https://github.com/IDZz)

---

*MOHINI AI is an open-source initiative dedicated to empowering developers with high-agency AI tools.*
