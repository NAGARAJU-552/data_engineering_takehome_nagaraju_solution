# My Document - Learnings, Challenges, Considerations & Assumptions

## Learnings

1. **Data Profiling**: The NYC jobs dataset has 28 columns with mixed types. All columns are initially read as string from CSV. Several columns (Job ID, # Of Positions, Title Code No, Level, Salary Range From/To) should be cast to numeric types for analysis.

2. **Salary Frequency**: Salary values are meaningful only when considered with `Salary Frequency` (Annual, Hourly, Daily). For cross-comparison, we normalized salaries to annual equivalent (Hourly × 2080, Daily × 260).

3. **Education Extraction**: Education level is embedded in free-text `Minimum Qual Requirements`. We used keyword extraction (baccalaureate, master, doctorate, high school, GED) to derive an `education_level` feature. Higher degrees (doctorate, masters) correlate with higher average salaries.

4. **Skills Extraction**: `Preferred Skills` is free-text. We extracted common skill keywords and aggregated average salary per skill. Skills like "project management", "management", "analytics" tend to have higher associated salaries.

## Challenges

1. **Missing Values**: Job Category, Level, and several other columns have many nulls. We filled categorical nulls with "Unknown" for downstream analysis.

2. **Duplicate Postings**: Same Job ID can appear multiple times (Internal/External). We treated each row as a distinct posting for KPI counts. For salary analysis, this may slightly inflate counts.

3. **Date Range**: The dataset contains historical postings (some from 2011). For "last 2 years" KPIs, we used the max `Posting Date` in the dataset and filtered accordingly.

4. **Non-Annual Salaries**: Some postings have Hourly/Daily salary. We normalized to annual for consistency, but actual annual earnings may vary based on hours worked.

## Considerations

1. **Job Category**: Many rows have empty Job Category. We filtered these out for category-level KPIs to avoid skew.

2. **US Market Skills**: The README asks for "highest paid skills in the US market." This dataset is NYC Government jobs only. We interpreted this as skills that command higher pay within this dataset. For true US market, external data sources would be needed.

3. **Level Column**: Level has mixed formats (numeric like 0, 1, 2 and alphanumeric like M1, M2, M3). We handled both for seniority feature engineering.

## Assumptions

1. **Education Keywords**: Assumed keywords like "baccalaureate", "master", "graduate degree" indicate higher education. Some postings may have equivalent experience without explicit degree mention.

2. **Salary Midpoint**: Used (Salary Range From + Salary Range To) / 2 as average salary for analysis.

3. **Feature Removal**: Removed long text columns (Job Description, Additional Information, To Apply) as they are not suitable for numeric/aggregate analytics. Kept `Minimum Qual Requirements` and `Preferred Skills` for feature extraction.

4. **Output Format**: Processed data is stored as Parquet for efficient columnar storage and Spark compatibility.

---

## Deployment Proposal

### Option 1: Docker-based (Current Setup)

1. **Prerequisites**: Docker Desktop, 8GB+ RAM
2. **Start Cluster**:  
   `docker compose -f ./docker-compose.yml --project-name my_assesment up`
3. **Access Jupyter**: Open `http://localhost:8888` (check token in container logs)
4. **Run Notebook**: Execute `assesment_notebook.ipynb` cells sequentially
5. **Output**: Processed data at `/dataset/nyc-jobs-processed` (Parquet); visualizations in `/notebook/`

### Option 2: Airflow / Scheduled Pipeline

1. Convert notebook logic to Python scripts under `./code/`
2. Create DAG with tasks: `read_data` → `clean_transform` → `feature_engineering` → `write_processed`
3. Schedule: Daily or weekly based on data refresh cadence
4. Use SparkSubmitOperator or Spark connection to submit PySpark jobs

### Option 3: Databricks / Cloud Spark

1. Upload notebook to Databricks workspace
2. Attach to a Spark cluster (auto-scaling)
3. Use Job clusters for scheduled runs
4. Store processed data in DBFS or cloud storage (S3, ADLS)

---

## Code Trigger Approach

### Manual Trigger (Development)

- Run Jupyter notebook interactively; execute cells in order.

### Automated Trigger (Production)

1. **Cron / Task Scheduler**:  
   - Use `papermill` or `jupyter nbconvert --execute` to run notebook non-interactively  
   - Example: `jupyter nbconvert --to notebook --execute assesment_notebook.ipynb --output=run_$(date +%Y%m%d).ipynb`

2. **CI/CD**:  
   - On new data push to S3/GCS, trigger Lambda/Cloud Function that starts Spark job (EMR, Dataproc) or runs `spark-submit` with the packaged script.

3. **Airflow**:  
   - DAG triggered by sensor (e.g., new file in landing zone) or schedule (cron expression).

4. **REST API**:  
   - Expose an endpoint that accepts a "run" command and submits the Spark job asynchronously; return job ID for status polling.
