# MOHINI AI - Learning Q&A

This document contains a summary of questions and answers about how the MOHINI AI project works under the hood.

---

### 1. What does JSON do in this project and why do we use it?
**JSON (JavaScript Object Notation)** is a standardized way to write down data so humans can read it and computers can easily parse it. 
In MOHINI AI, JSON acts as the "translator" between the creative AI (which talks in paragraphs) and the strict Java application (which needs exact instructions to draw shapes or set alarms). By forcing the AI to respond in JSON (e.g., `{"type": "flowchart", "title": "Rules"}`), the Java code knows exactly where to look for data without crashing.

### 2. Where exactly do we use JSON in this project?
JSON is the backbone of the entire project:
*   **The "Phone Line" (OpenAIService):** We wrap your chat messages in JSON before sending them to the AI, and the AI replies in JSON.
*   **The "Database" (`data/` folder):** Instead of a complex database, we save your info into simple text files like `todos.json`, `notes.json`, and `chat_history.json`.
*   **The "Scoreboard":** Gamification progress and achievements are tracked in `progress.json` and `achievements.json`.
*   **The "Syllabus":** Roadmaps (like `ai_ml.json`) use JSON to outline step-by-step learning modules for the app to load.
*   **The "Brain" (Intent Detector):** AI returns JSON commands (like `{"action": "set_reminder"}`) so the app knows when to execute real tasks like setting an alarm.

### 3. What is OpenRouter and how do we use it?
OpenRouter is like an "App Store" for AI brains. Instead of hardcoding the app to only use ChatGPT, we connect to OpenRouter, which routes our messages to dozens of different AI models (we use `gpt-4o-mini` by default). We attach an API Key (a VIP Pass) to our JSON question, shoot it over the internet to OpenRouter, and it returns the AI's intelligent answer back to our Java app.

### 4. How do we code the connection to the AI?
All of this lives in `OpenAIService.java`:
1.  **Setup:** We define the web address (`URL`) and the AI Model name.
2.  **Envelope:** We use Java to build a JSON package containing the "System Prompt" (the rules for the AI) and your actual question.
3.  **Sending:** We use Java's `HttpURLConnection` to send the JSON package over the internet using a `POST` request.
4.  **Receiving:** We wait for the web response, read it line by line, unpackage the JSON envelope, and extract the text to display on your screen.

### 5. Why do we have a `pom.xml` file?
`pom.xml` is the instruction manual for a tool called **Maven**. We have it for three reasons:
1.  **The Shopping List:** We tell it what external tools (dependencies) we need (like JSON parsers or UI themes). Maven fetches them from the internet automatically.
2.  **The Blueprint:** It explicitly tells Java we are building a version 1.0 app using Java 11.
3.  **The Assembly Line:** It tells Maven how to smash all 100+ Java files and external tools into one final `.jar` file when we build the app.

### 6. How does the Text-To-Speech (TTS) work?
Since Java doesn't have a built-in voice, we use a clever shortcut:
*   **Cleanup:** Java scans the AI's answer and deletes emojis, markdown formatting, and code blocks so the robot voice doesn't read symbol-by-symbol.
*   **Windows Magic:** Java creates an invisible PowerShell script. This script asks the built-in Windows Operating System voice (`System.Speech`) to read the sentence out loud. Java runs the script in the background and deletes it when it finishes.

### 7. What is Maven and why do we use it?
Maven is the Ultimate Project Manager for Java. Without Maven, we would suffer from "Dependency Hell"—manually downloading third-party tools (like PDF readers) and typing horrible terminal commands to translate (compile) code.
We use it because it automatically downloads required external tools, translates our human-readable Java code to machine code in one click, and packages the final app file. 

### 8. Why do we need all these different folders?
A professional Java project acts like a well-organized restaurant to prevent chaos:
*   **`src/` (Source):** The kitchen. Where all the raw `.java` code we wrote lives.
*   **`data/`:** The filing cabinet. The `.json` files where Mohini saves your tasks and memory.
*   **`target/`:** The delivery box. Where Maven dumps the final, compiled `.jar` file (we never edit this manually).
*   **`website/`:** The billboard. The HTML/CSS code for the promotional landing page.
*   **`.maven/` & `.github/`:** Hidden management folders that automate building and testing the code.

### 9. What are the most important things to know about the code?
There are three main pillars:
1.  **The Brain (`OpenAIService.java`):** Connects to the internet to borrow supercomputing intelligence.
2.  **The Director (`IntentDetector.java`):** Reads the AI's JSON and triggers real Java code (like setting alarms or drawing diagrams) instead of just chatting.
3.  **The Canvas (`ui/` folder):** Draws the buttons, chat bubbles, and diagrams on your screen using Java Swing and FlatLaf.

### 10. Why do we use Windows PowerShell scripts and JAR files?
*   **PowerShell (`.ps1`):** We use scripts like `build.ps1` to automate boring terminal typing (it triggers Maven to build the app for us in one click). We also use them to command Windows to speak (TTS).
*   **JAR Files (`.jar`):** A JAR is a "Java Archive" (just like a zip file). We use them to bundle thousands of files into one Master File. Instead of giving a user 105 loose files, Maven outputs `MohiniAI-1.0.jar`, which any computer with Java can double-click and launch instantly!

### 11. What is the complete overview of the project?
MOHINI AI is a Java application (`src/ui`) that acts as a beautiful interface. When you type a request, it packages it into JSON and uses the internet to borrow a massive AI brain (`OpenAIService`). When the AI returns a JSON answer, the Director (`IntentDetector`) figures out if you wanted a chat, a task, or a diagram. It paints the result on the screen, saves your progress to local JSON text files (`data/`), and uses the Windows OS to speak the answer out loud (`TTSEngine`).

### 12. Why do we use strings like "You are an assistant, act like a friend, don't sound robotic"?
These strings are called **System Prompts** (or System Instructions). We use them to establish the AI's **Persona**, **Tone**, and **Rules** before it reads the user's question.

1.  **Setting the Persona:** By default, AI models are designed to be generic bots. By telling it, *"You are MOHINI, a helpful coding assistant and friend,"* we force the AI to adopt a specific personality that fits our app.
2.  **Controlling the Tone:** When we tell it to *"act like a friend"*, we ensure the AI uses casual, friendly language instead of complex, academic jargon, and avoids emotionless, robotic phrases.
3.  **Improving the User Experience:** Since MOHINI AI is a learning companion, a friendly tone transforms the app from a rigid software tool into a supportive study buddy, making users feel more comfortable.
4.  **Enforcing Rules:** System prompts also act as the "jail" or "boundary" for the AI, ensuring it follows strict rules like *"Always respond using JSON format."*
