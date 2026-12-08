configuration = {
  access_key      = "[YOUR_ACCESS_KEY]"
  secret_key      = "[YOUR_SECRET_KEY]"
  organization_id = "b1b492b4-ec94-41a8-aabf-2a89f660ca1c"
  project_id      = "e3ce6fdc-e6a0-4dd2-a94e-6c11cd53abda"
}

remote_state = {
  bucket   = "but3a-tp-terraform-states"
  key      = "terraform.tfstate"
  region   = "fr-par"
  endpoint = "https://s3.fr-par.scw.cloud"
}
