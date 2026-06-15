# Hello Vibe Coding! 🐍⚡

A lightweight, modern, and responsive Python web application built using **Flask**. The homepage showcases clean glassmorphism styling, a floating particle glow effect, and an interactive "Vibe Controller" to dynamically transition color themes in real-time.

---

## 🚀 Getting Started

### Prerequisites
- Python 3.8 or higher

### Installation & Run

1. **Clone or download the project** to your working directory:
   ```bash
   cd D:\MyVibeApp
   ```

2. **Set up the virtual environment**:
   ```bash
   python -m venv .venv
   ```

3. **Activate the virtual environment**:
   - **Windows (PowerShell)**:
     ```powershell
     .\.venv\Scripts\Activate.ps1
     ```
   - **Windows (CMD)**:
     ```cmd
     .\.venv\Scripts\activate.bat
     ```
   - **macOS/Linux**:
     ```bash
     source .venv/bin/activate
     ```

4. **Install dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

5. **Start the server**:
   ```bash
   python app.py
   ```

6. **View the website**:
   Open [http://127.0.0.1:5000](http://127.0.0.1:5000) in your browser.

---

## 📁 Project Structure

- `app.py` - Flask web application initialization and routing logic.
- `requirements.txt` - Python dependencies list.
- `static/css/index.css` - Custom styling library defining colors, glassmorphism cards, glowing orbs, and button themes.
- `templates/index.html` - Semantic HTML5 template containing structural elements and interactive vibe scripts.

---

## 🎨 Interactive Features

The homepage features a **Vibe Selector** component. Clicking on the different vibes dynamically updates the following CSS variables on the client-side:
- `--active-color` (The main accent color)
- `--active-glow` (The drop-shadow glow color around the card)
- `--orb-1-color` / `--orb-2-color` / `--orb-3-color` (The gradient values for background floating spheres)
