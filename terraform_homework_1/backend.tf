terraform {
  backend "gcs" {
    bucket = "dev-data-ops-518221-tfstate"
    prefix = "terraform_homework_1/state"
  }
}