variable "location" {
  description = "Azure region"
  type        = string
  default     = "germanywestcentral"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-container-app"
}

variable "acr_name" {
  description = "Name of the Azure Container Registry"
  type        = string
  default     = "abtestingacrchangeme"
}

variable "identity_name" {
  description = "Name of the user-assigned managed identity"
  type        = string
  default     = "container-app-identity"
}

variable "service_plan_name" {
  description = "Name of the App Service plan"
  type        = string
  default     = "appserviceplan"
}

variable "spring_app_name" {
  description = "Name of the Web App"
  type        = string
  default     = "springboot-app-devops"
}
variable "spring_docker_image_name" {
  description = "Docker image name and tag"
  type        = string
  default     = "springboot:latest"
}

variable "spring_app_port" {
  description = "Port on which the web app listens"
  type        = string
  default     = "8080"
}

variable "django_app_name" {
  description = "Name of the Web App"
  type        = string
  default     = "django-app-devops"
}
variable "django_docker_image_name" {
  description = "Docker image name and tag"
  type        = string
  default     = "django:latest"
}

variable "django_app_port" {
  description = "Port on which the web app listens"
  type        = string
  default     = "8000"
}

variable "nginx_app_name" {
  type = string
  default = "nginx-abtest"
}

variable "nginx_docker_image_name" {
  type = string
  default = "nginxapp:latest"
}

variable "nginx_port" {
  type = string
  default = "80"
}