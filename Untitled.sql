-------------------------------------------------
--  Create an OIDC Service User in Snowflake 
--This avoids storing long-lived credentials.GitHub Actions authenticates via short-lived OIDC tokens:
-------------------------------------------------
-- Create a service user that trusts GitHub Actions
----------------------------------------------------------------------------------------------------
CREATE USER IF NOT EXISTS GITHUB_ACTIONS_SERVICE_USER
  TYPE = SERVICE
  DEFAULT_ROLE = ACCOUNTADMIN
  DEFAULT_WAREHOUSE = COMPUTE_WH
  COMMENT = 'Service user for GitHub Actions DCM deployments';
----------------------------------------------------------------------------------------------------
ALTER USER GITHUB_ACTIONS_SERVICE_USER SET
  WORKLOAD_IDENTITY = (
    TYPE = OIDC
    ISSUER = 'https://token.actions.githubusercontent.com'
    SUBJECT = 'repo:tawandalloyd/ASSA_REPO:ref:refs/heads/main'
  );

-------------------------------------------------------------------------------------------
GRANT ROLE ACCOUNTADMIN TO USER GITHUB_ACTIONS_SERVICE_USER;