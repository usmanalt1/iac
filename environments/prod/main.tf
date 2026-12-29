terraform {
  required_version = ">= 1.5"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# module "bigquery" {
#   source = "../../modules/bigquery"

#   project_id = var.project_id
#   env        = var.env
# }

# module "iam" {
#   source = "../../modules/iam"

#   project_id = var.project_id
#   env        = var.env
# }

module "gcs_buckets" {
  source = "../../modules/gcs_buckets"

  project_id    = var.project_id
  bucket_name   = local.bucket_name
  bucket_region = var.region

  force_destroy     = false
  delete_after_days = null
}

module "injury_report_gcs_bucket" {
  source = "../../modules/gcs_buckets"

  project_id    = var.project_id
  bucket_name   = local.injury_report_bucket_name
  bucket_region = var.region

  force_destroy     = false
  delete_after_days = null
}

module "app_service_account" {
  source = "../../modules/app_service_account"

  project_id  = var.project_id
  env         = var.env
  bucket_name = module.gcs_buckets.bucket_name
}

module "nba_api" {
  source = "../../modules/cloud_run_service"

  project_id            = var.project_id
  region                = var.region
  name                  = "nba-api"
  image                 = "europe-west2-docker.pkg.dev/nba-ua-prod/cloud-run-source-deploy/nba-api"
  service_account_email = "89602149983-compute@developer.gserviceaccount.com"

  env_vars = {
    ALLOWED_HOSTS      = "nba-api-89602149983.europe-west2.run.app"
    CORS_EXTRA_ORIGINS = "https://worm.usmanalt.workers.dev"
    LLM_DB_USER        = "llm_readonly"
  }

  secret_env_vars = [
    "DATABASE_URL",
    "REDIS_URL",
    "DJANGO_SECRET_KEY",
    "JWT_SIGNING_KEY",
    "ANTHROPIC_API_KEY",
    "LLM_DB_PASSWORD",
    "BIGBALLS_API_KEY"
  ]
}

import {
  to = module.nba_api.google_cloud_run_v2_service.service
  id = "projects/nba-ua-prod/locations/europe-west2/services/nba-api"
}

module "nightly_pipeline_trigger" {
  source = "../../modules/github_workflow_trigger"

  project_id    = var.project_id
  region        = var.region
  name          = "nightly-pipeline-trigger"
  schedule      = "30 6 * * *"
  github_repo   = "usmanalt1/worm"
  workflow_file = "nightly.yml"
  time_zone     = "Europe/London"
}

module "injury_report_pipeline_trigger" {
  source = "../../modules/github_workflow_trigger"

  project_id    = var.project_id
  region        = var.region
  name          = "injury-report-pipeline-trigger"
  schedule      = "15 10-21 * * *"
  github_repo   = "usmanalt1/worm"
  workflow_file = "pregame.yml"
  time_zone     = "America/New_York"
}

module "live_scores_poller" {
  source = "../../modules/scheduled_cloud_run_job"

  project_id            = var.project_id
  region                = var.region
  name                  = "live-scores-poller"
  image                 = "europe-west2-docker.pkg.dev/nba-ua-prod/cloud-run-source-deploy/nba-api"
  command               = ["python", "backend/src/manage.py", "poll_live_scores"]
  service_account_email = "89602149983-compute@developer.gserviceaccount.com"

  # Exits within seconds unless a game is live or close; a Redis lock stops two polling at once.
  schedule = "0 * * * *"
  # Just over the poller's own 14 hour limit, so it stops itself first.
  timeout_seconds = 51000

  env_vars = {
    NBA_API_REQUIRE_PROXY = "1"
  }

  secret_env_vars = ["NBA_API_PROXY"]

  shared_secret_ids = {
    for name in ["REDIS_URL", "DJANGO_SECRET_KEY", "JWT_SIGNING_KEY"] :
    name => module.nba_api.secret_ids[name]
  }
}
