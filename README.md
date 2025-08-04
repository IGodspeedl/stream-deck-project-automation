# 🧰 Project Automation Toolkit (Stream Deck + PowerShell)

This repository contains a suite of Windows batch (`.bat`) and PowerShell (`.ps1`) scripts designed to fully automate the setup of new Python-based data projects. These scripts are integrated with an Elgato Stream Deck for one-touch project scaffolding, virtual environment setup, and environment activation.

---

## 🎯 Purpose
Speed up and standardize your Python data project setup by:
- Creating consistent folder structures
- Spinning up isolated virtual environments
- Installing key Python packages
- Activating environments without terminal typing

Ideal for analysts, developers, or students who want to hit the ground running on every new project.

---

## 🚀 Workflow Overview

### 1. `launch_project_creator.bat`
Top-level launcher. Triggers other scripts to create a new project workspace.

### 2. `setup_data_project.bat` / `setup_data_project.ps1`
- Prompts the user for a project name
- Creates the project root folder
- Calls the scaffold + venv scripts

### 3. `create_project_scaffold.bat` / `.ps1`
- Builds a standardized folder structure:
  - `data/raw`
  - `data/cleaned`
  - `notebooks`
  - `outputs`
  - `scripts`
  - `venv`

### 4. `create_venv.bat` / `.ps1`
- Creates a virtual environment inside the `/venv` folder
- Installs:
  - `pandas`
  - `sqlalchemy`
  - `psycopg2-binary`
- Generates a `requirements.txt` file

### 5. `activate_venv.bat` / `.ps1`
- Activates the virtual environment for immediate use

---

## 🖲️ Stream Deck Integration
Each script is triggered via a Stream Deck button. Common use cases:
- One button to scaffold + create + install in a single flow
- Separate buttons for individual steps (debugging, testing, partial workflows)

Use `.bat` files for broad compatibility, or `.ps1` if you prefer PowerShell-specific logic.

---

## 🧩 Dependencies
- Python 3.x installed and added to PATH
- PowerShell execution policy set to allow local script execution:

```powershell
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

- Optional: Stream Deck software installed with custom action buttons

---

## 🛠️ Customization
You can edit the following to suit your workflow:
- Default packages installed (`create_venv.ps1`)
- Folder structure (`create_project_scaffold.ps1`)
- Project naming and root directory (`setup_data_project.ps1`)

---

## 📁 File List
| Script Name                  | Description |
|-----------------------------|-------------|
| `launch_project_creator.bat` | Starts the full automation workflow |
| `setup_data_project.bat/ps1` | Asks for a project name and initializes it |
| `create_project_scaffold.*` | Builds out the folder layout |
| `create_venv.*`              | Creates venv and installs packages |
| `activate_venv.*`            | Activates the environment |

---

## 🤝 Contributions
Pull requests welcome if you have better ideas for structure, error handling, or cross-platform support.

---

## 📸 Screenshots / Demo (Optional)
Coming soon: Stream Deck button layout & demo GIF

---

## 📜 License
MIT License

