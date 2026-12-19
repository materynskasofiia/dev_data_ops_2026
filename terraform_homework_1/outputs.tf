output "bucket_name" { value = google_storage_bucket.data.name }
output "dataset_id" { value = google_bigquery_dataset.homework.dataset_id }
output "vm_name" { value = google_compute_instance.vm.name }