# WHERE the state is stored: a remote HTTP backend (GitLab).
# The address and login are not written here: the workflow supplies them
# through the TF_HTTP_* environment variables, so no secret is in the code.
terraform {
  backend "http" {}
}
