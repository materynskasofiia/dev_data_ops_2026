resource "google_storage_bucket" "data" {
  name                        = "${var.project_id}-data" # must be globally unique
  location                    = var.region
  uniform_bucket_level_access = true
  force_destroy               = true # lets destroy remove it even if it isn't empty
}

resource "google_bigquery_dataset" "homework" {
  dataset_id                 = "homework_dataset" # letters, digits and underscores only
  location                   = var.region
  delete_contents_on_destroy = true
}

resource "google_compute_instance" "vm" {
  name         = "test-vm"
  machine_type = var.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      type  = "pd-standard"
    }
  }

  network_interface {
    network = "default"
  }
}