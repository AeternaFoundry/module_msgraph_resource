output "resources_id" {
  description = "Map of id values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.id }
}
output "resources_api_version" {
  description = "Map of api_version values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.api_version }
}
output "resources_body" {
  description = "Map of body values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.body }
}
output "resources_create_method" {
  description = "Map of create_method values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.create_method }
}
output "resources_create_query_parameters" {
  description = "Map of create_query_parameters values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.create_query_parameters }
}
output "resources_delete_query_parameters" {
  description = "Map of delete_query_parameters values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.delete_query_parameters }
}
output "resources_ignore_missing_property" {
  description = "Map of ignore_missing_property values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.ignore_missing_property }
}
output "resources_output" {
  description = "Map of output values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.output }
}
output "resources_read_query_parameters" {
  description = "Map of read_query_parameters values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.read_query_parameters }
}
output "resources_resource_url" {
  description = "Map of resource_url values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.resource_url }
}
output "resources_response_export_values" {
  description = "Map of response_export_values values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.response_export_values }
}
output "resources_retry" {
  description = "Map of retry values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.retry }
}
output "resources_update_method" {
  description = "Map of update_method values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.update_method }
}
output "resources_update_query_parameters" {
  description = "Map of update_query_parameters values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.update_query_parameters }
}
output "resources_url" {
  description = "Map of url values across all resources, keyed the same as var.resources"
  value       = { for k, v in msgraph_resource.resources : k => v.url }
}

