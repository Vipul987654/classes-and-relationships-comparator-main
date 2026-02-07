# Classes and Relationships Comparator

A tool to compare class structures and relationships, featuring a Spring Boot backend and a static HTML/JS frontend.

## 🚀 Tech Stack

*   **Backend:** Java 17, Spring Boot
*   **Frontend:** HTML, JavaScript (Vanilla), CSS
*   **Build Tool:** Maven (Backend)
*   **Runtime:** Node.js (`npx` for serving frontend)

## 📋 Prerequisites

Ensure you have the following installed:
*   Java Development Kit (JDK) 17 or higher
*   Maven (`mvn`)
*   Node.js (for `npx`)

## 🛠️ Installation & Running

1.  **Clone the repository:**
    ```bash
    git clone <repository-url>
    cd classes-and-relationships-comparator
    ```

2.  **Run the Application:**
    The easiest way to run the application is using the provided PowerShell script, which handles port conflicts automatically.
    ```powershell
    .\run-dynamic.ps1
    ```
    This script will:
    *   Find available ports for the backend and frontend.
    *   Update the frontend configuration to point to the correct backend port.
    *   Build and start the Spring Boot backend.
    *   Serve the frontend using `http-server`.

3.  **Access the Application:**
    The script will output the URL for the frontend (typically `http://localhost:3000` or similar).

## 📂 Project Structure

*   `class-comparer/backend`: Spring Boot application source code.
*   `class-comparer/frontend`: Static frontend files (`index.html`, `config.js`).
*   `run-dynamic.ps1`: Main entry point script for running the app.
*   `create_sample_files.py` / `.js`: Helper scripts for generating sample data.