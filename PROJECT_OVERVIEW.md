# MOHINI AI - Complete Project Overview

## 1. What is MOHINI AI?
MOHINI AI is a Java-based desktop application that serves as an intelligent, interactive learning companion and personal assistant. It provides a beautiful, user-friendly interface for chatting with an advanced AI model. Instead of just answering questions linearly, MOHINI AI can interpret your intentions to perform actual tasks like creating reminders, maintaining a to-do list, tracking your learning progress, and even dynamically generating diagrams or roadmaps based on what you are studying.

## 2. Core Architecture: How It Works

The magic of MOHINI AI happens through a coordinated interaction between several main pillars:

### A. The Brain (`OpenAIService.java`)
MOHINI AI doesn't run its own massive neural network locally; instead, it borrows supercomputing power over the internet.
*   It securely connects to an API called **OpenRouter**.
*   It packages your chat messages and a "System Prompt" (which gives Mohini her friendly, supportive persona) into a JSON envelope.
*   It sends this package over the internet and receives the AI's intelligent response back, also formatted in JSON.

### B. The Director (`IntentDetector.java`)
When the AI sends back a response, the application needs to know whether to just display a message or actually *do* something.
*   The Intent Detector parses the JSON.
*   If the AI determines you want a chat, it displays the text.
*   If you ask to "set a reminder" or "draw a flowchart," the Intent Detector triggers specific Java code to perform that task exactly as the AI commanded in its JSON response.

### C. The Canvas (`ui/` folder)
This is the visual face of the application.
*   It is built using Java's built-in GUI toolkit called **Swing**.
*   We use a modern look-and-feel library called **FlatLaf** to make the UI look crisp, premium, and beautiful (discarding the old, clunky default Java styling).
*   This module is responsible for drawing chat bubbles, interactive buttons, dynamic layouts, and rendering graphics like concept maps and flowcharts.

### D. The Voice (`TTSEngine`)
MOHINI AI can speak its answers out loud.
*   Since Java doesn't have a great out-of-the-box voice, the app generates a temporary, hidden Windows PowerShell script (`.ps1`).
*   This script commands the built-in Windows Operating System Speech Synthesizer (`System.Speech`) to read the AI's text aloud.
*   The text is scrubbed of emojis and markdown first so it sounds natural.

### E. The Memory (`data/` folder)
Instead of a heavy, complicated SQL database, MOHINI uses simple Javascript Object Notation (JSON) text files to remember things.
*   **Chat History:** (`chat_history.json`)
*   **Tasks & Reminders:** (`todos.json`, `notes.json`)
*   **Gamification & Roadmaps:** Tracks user progress (`progress.json`), achievements (`achievements.json`), and syllabus modules (`ai_ml.json`).

## 3. Technologies & Tools Used
This project relies on several key technologies to function:

1.  **Java (JDK 11+):** The core programming language running the entire application.
2.  **Maven (`pom.xml`):** The ultimate project manager. It handles downloading all the necessary third-party tools (dependencies) automatically, manages the build configuration, and bundles everything into the final runnable program.
3.  **JSON (JavaScript Object Notation):** The universal language used for *everything* in the app—from talking to the remote AI, to saving tasks, to telling the UI how to draw a diagram.
4.  **OpenRouter API:** The gateway that routes our requests to leading Large Language Models (like `gpt-4o-mini`).
5.  **Java Swing & FlatLaf:** The libraries used to wire together the Graphical User Interface (GUI).
6.  **Windows PowerShell:** Leveraged behind the scenes to automate Text-To-Speech (TTS) capabilities.

## 4. The Development & Build Process
To move from raw code to a playable app, the ecosystem works like this:
*   Developers write raw code in the `src/` folder.
*   When it's time to build, we run a Maven script (often triggered via a PowerShell script like `build.ps1`).
*   Maven checks `pom.xml`, downloads required libraries, compiles the Java code from human-readable text to machine code, and packages it.
*   The final result is dumped in the `target/` folder as a single `.jar` file (e.g., `MohiniAI-1.0.jar`).
*   The user simply double-clicks this `JAR` file (which acts like an archive containing everything needed) to launch the app instantly.

---
*This document provides a high-level summary of the architecture, data flow, and technologies powering the MOHINI AI project.*
