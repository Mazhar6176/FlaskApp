# Azure Flask CI/CD

A small, single-page Flask application prepared for deployment to Azure App
Service on Linux using GitHub Actions.

## Project files

- `app.py` creates the Flask application and serves the page at `/`. The
  `app:app` entry point is compatible with Gunicorn.
- `templates/index.html` contains the single-page HTML and CSS.
- `requirements.txt` lists Flask and Gunicorn.
- `.github/workflows/blank.yml` installs the requirements, validates the page,
  and deploys to Azure whenever code is pushed to `main`.
- `.gitignore` keeps local virtual environments, caches, and generated files
  out of Git.

## Configure GitHub Actions for Azure

Create a Linux App Service configured for Python, then add the following
repository settings in **GitHub → Settings → Secrets and variables → Actions**
before pushing to `main`:

1. Add a repository **variable** named `AZURE_WEBAPP_NAME` with your Azure App
   Service's name (not its URL).
2. Add a repository **secret** named `AZURE_WEBAPP_PUBLISH_PROFILE` containing
   the publish profile downloaded from your App Service in the Azure portal.

The workflow reads the app name from the variable and the publishing
credential from the secret. No Azure credentials belong in the repository.
The deployment step runs only after the Flask validation succeeds. No
deployment is performed just by creating these files.

## Run locally on Windows

Open this folder in Visual Studio Code, then open **Terminal → New Terminal**.
Run:

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
python app.py
```

Open <http://127.0.0.1:5000> in your browser. Stop the local server with
**Ctrl+C** in the terminal.
