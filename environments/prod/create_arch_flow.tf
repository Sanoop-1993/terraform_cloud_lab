# WHAT to build: the flow, created and published from the master template.
resource "genesyscloud_flow" "prod_inbound_call_flow" {
  # The master template: the flow design with {{placeholders}}
  filepath = "${path.module}/../../genesys_templates/aj_labs_genesys_inbound_call_flow_template.yaml"

  # The substitutions: each {{placeholder}} is replaced by one of these values
  substitutions = {
    flow_name     = "2275_CICD_PROD_BASIC_FLOW1"
    division_name = "A_CICD_PROD_ORG_DIV"
    support_queue = "GENERIC_CICD_SUPPORT_QUEUE"
    sales_queue   = "GENERIC_CICD_SALES_QUEUE"
  }
}
