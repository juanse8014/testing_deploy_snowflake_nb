CREATE OR REPLACE NOTEBOOK PROJECT SANDBOX_DB.NOTEBOOKS.MY_FIRST_NB_PROJECT
  FROM 'snow://workspace/USER$.PUBLIC."testing_deploy_snowflake_nb"/versions/live/';
  
EXECUTE NOTEBOOK PROJECT SANDBOX_DB.NOTEBOOKS.MY_FIRST_NB_PROJECT
  MAIN_FILE = 'test_nb.ipynb'
  COMPUTE_POOL = 'SYSTEM_COMPUTE_POOL_CPU'
  QUERY_WAREHOUSE = 'COMPUTE_WH'
  RUNTIME = 'V2.2-CPU-PY3.10';

select * from sandbox_db.notebooks.test_table;
select current_timestamp();