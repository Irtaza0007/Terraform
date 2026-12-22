locals {

  formatted_project_name = lower(var.project_name)
  new_tags = merge(var.default_tags, var.environment_tags)
  formatted_bucket_name = replace(replace(substr(lower(var.bucket_name), 
  0, 63), " ", ""), "", "-")

# creating a funcation to split the allowed ports into a list
  port_list = split(",", var.allowed_ports) 

# creating a list of security group rules based on the allowed ports
  sg_rules = [ for port in local.port_list :
  
  { 
    name = "port-${port}" 
    #this is also called string interpolation, 
    #basically we are using the value of the variable port in the name of the security group rule
    port = port
    description = "Allow traffic on port ${port}" # this is called string interpolation
  }]

  instance_sizes = lookup(var.instance_sizes, var.environment, "t2.micro") 
  # lookup function will return the value of the key in the map, if the key is not found it will return the default value

  # creating a list of all locations by concatenating the user provided locations and the default locations
  all_location = concat(var.user_location, var.default_location)
  # creating a unique list of locations by converting the list to a set and then back to a list
  unique_location = toset(local.all_location)

  # creating a list of positive costs by taking the absolute value of the monthly costs
  positive_cost = [ for cost in var.monthly_cost : cost if cost > 0 ]

  max_cost = max(local.positive_cost...)
  min_cost = min(local.positive_cost...)

  total_cost = sum(local.positive_cost)

  avg_cost = local.total_cost / length(local.positive_cost)


  current_time = timestamp()
  
  format_time = formatdate("YYYY-MM-DD HH:MM:SS", local.current_time)
  
  # checking with the funcation if the file exist 
  config_file_exists = fileexists("./config.json")
  # if the file exist then print it's content
  config_data = local.config_file_exists ? jsondecode(file("./config.json")) : {}
}


resource "aws_s3_bucket" "my_bucket" {
  
  bucket = local.formatted_bucket_name
 
  tags = local.new_tags
}