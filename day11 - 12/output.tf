# output "formatted_project_name" {
#   value       = local.formatted_project_name
#   description = "The formatted name of the project"
# }


# output "formatted_bucket_name" {
#   value       = local.formatted_bucket_name
#   description = "The formatted name of the S3 bucket"
# }

# output "port_list" {
#   value       = local.port_list
#   description = "The list of allowed ports"
# }

# output "sg_rules" {
#   value       = local.sg_rules
#   description = "The security group rules"
# }

# output "instance_sizes" {
#   value       = local.instance_sizes
#   description = "The instance sizes for each environment"
# }
 
# output "credential" {
#   value       = var.credential
#   description = "The AWS credentials"
#   sensitive   = true

#  }


#  output "all_location" {
#   value       = local.all_location
#   description = "The list of all AWS regions where the resources will be created"

#  }

#  output "unique_location" {
#   value       = local.unique_location
#   description = "The unique list of AWS regions where the resources will be created"
#  }

#  output "positive_cost" {
#   value       = local.positive_cost
#   description = "The absolute value of the monthly cost"
# #  }

# output "max_cost" {
#   value       = local.max_cost
#   description = "The maximum monthly cost"
# }

# output "min_cost" {
#   value       = local.min_cost
#   description = "The minimum monthly cost"
# }

# output "total_cost" {
#   value       = local.total_cost
#   description = "The total monthly cost"
# }

# output "avg_cost" {
#   value       = local.avg_cost
#   description = "The average monthly cost"
# }

output "current_time" {
  value       = local.current_time
  description = "The current timestamp"
  
}

output "format_time" {
  value       = local.format_time
  description = "The formatted timestamp"
}

output "config_file_exists" {
  value       = local.config_file_exists
  description = "Whether the config.json file exists"
}

output "config_data" {
  value       = local.config_data
  description = "The data from the config.json file"
}