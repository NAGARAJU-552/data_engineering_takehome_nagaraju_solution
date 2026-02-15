# Setup Instructions for Running the Assessment Notebook

## Python Version (Important)

**PySpark does not yet support Python 3.14.** Please use **Python 3.11** or **Python 3.12**.

### Option A: Install Python 3.11 or 3.12

1. Download Python 3.11 or 3.12 from https://www.python.org/downloads/
2. During install, check **"Add Python to PATH"**
3. Use that Python for the project (e.g., `py -3.11` or `python3.11`)

### Option B: Run in VS Code

1. Install the **Python** extension in VS Code
2. Install **Python 3.11** or **3.12** on your system
3. Open the notebook and select **Python 3.11** (or 3.12) as the kernel:
   - Click the kernel selector in the top-right of the notebook
   - Choose "Select Another Kernel" → "Python Environments"
   - Pick Python 3.11 or 3.12

---

## Install Dependencies

Open a terminal in the project folder and run:

```powershell
cd c:\Users\HP\Downloads\Nagaraju_Assesment\data_engineering_takehome1-main
python -m pip install -r requirements.txt
```

Or install individually:

```powershell
python -m pip install pyspark findspark matplotlib pandas jupyter
```

---

## Run the Notebook

### In VS Code
1. Open `jupyter/notebook/assesment_notebook.ipynb`
2. Select the Python 3.11 (or 3.12) kernel
3. Use **Run All** (Ctrl+Shift+P → "Notebook: Run All Cells") or run cells with Shift+Enter

### From Terminal
```powershell
cd c:\Users\HP\Downloads\Nagaraju_Assesment\data_engineering_takehome1-main
python -m jupyter notebook
```
Then open the notebook in the browser and run all cells.

### Execute and Save Output (Headless)
```powershell
python -m nbconvert --to notebook --execute jupyter/notebook/assesment_notebook.ipynb --output assesment_output.ipynb --ExecutePreprocessor.timeout=600
```
Open `assesment_output.ipynb` in VS Code to view results.

---

## Option: Use Docker (Original Setup)

If Docker is installed:
```powershell
cd c:\Users\HP\Downloads\Nagaraju_Assesment\data_engineering_takehome1-main
docker compose -f ./docker-compose.yml --project-name my_assesment up
```
Then open http://localhost:8888 in your browser.
