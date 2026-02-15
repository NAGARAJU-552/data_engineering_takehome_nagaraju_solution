# How to Run the Assessment Notebook

## Option 1: VS Code (Recommended)

1. **Install Python** (if not installed):  
   - Download from https://www.python.org/downloads/  
   - During install, check "Add Python to PATH"

2. **Install extensions in VS Code**:  
   - Jupyter (ms-toolsai.jupyter)  
   - Python (ms-python.python)

3. **Install dependencies** (in a terminal):
   ```powershell
   cd c:\Users\HP\Downloads\Nagaraju_Assesment\data_engineering_takehome1-main
   pip install pyspark findspark matplotlib pandas
   ```

4. **Open the notebook**:  
   - File → Open Folder → select `data_engineering_takehome1-main`  
   - Open `jupyter/notebook/assesment_notebook.ipynb`  
   - Select the Python kernel when prompted  
   - Use **Run All** (Ctrl+Shift+P → "Run All Cells") or run cells one by one (Shift+Enter)

---

## Option 2: Terminal (Jupyter)

1. **Install Python** and dependencies (see above)

2. **Start Jupyter**:
   ```powershell
   cd c:\Users\HP\Downloads\Nagaraju_Assesment\data_engineering_takehome1-main
   jupyter notebook
   ```

3. In the browser, open `jupyter/notebook/assesment_notebook.ipynb` and use **Cell → Run All**

---

## Option 3: Terminal (Execute without browser)

```powershell
cd c:\Users\HP\Downloads\Nagaraju_Assesment\data_engineering_takehome1-main
jupyter nbconvert --to notebook --execute jupyter/notebook/assesment_notebook.ipynb --output assesment_output.ipynb --ExecutePreprocessor.timeout=600
```

This runs all cells and saves output to `assesment_output.ipynb`. Open that file in VS Code to view results.

---

## Option 4: Docker (Original setup)

1. Start Docker Desktop  
2. Run:
   ```powershell
   cd c:\Users\HP\Downloads\Nagaraju_Assesment\data_engineering_takehome1-main
   docker compose -f ./docker-compose.yml --project-name my_assesment up
   ```
3. Open http://localhost:8888 in browser (get token from container logs)  
4. Open `assesment_notebook.ipynb` and run all cells

---

## Paths (auto-detected)

- **Docker**: Uses `/dataset/` and `/notebook/`
- **Local**: Uses `dataset/` and `jupyter/notebook/` relative to project
