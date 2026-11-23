


# Define a variable for the channel name to be used in the bucket name
variable "channel_name" {
  description = "The name of the channel"
  type        = string
  default     = "my-unique"
}

# Define a variable for the AWS region

variable "region"{
    description = "The AWS region to deploy resources"
    default     = "us-east-1"
}


# Define a variable for the environment
variable "environment" {
  description = "The environment for the resources"
  type        = string
  default     = "dev"
}