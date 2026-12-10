
# Define a local variable for the instance name based on the environment
locals{
  instance_name = "${var.instance_name}-${var.environment}"

}
