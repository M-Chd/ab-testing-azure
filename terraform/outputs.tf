output "container_registry_login_server" {
  description = "Adresse du registre ACR"
  value       = azurerm_container_registry.acr.login_server
}

output "spring_web_app_url" {
  description = "URL complète de l'application web"
  value       = "https://${azurerm_linux_web_app.spring.default_hostname}/"
}

output "django_web_app_url" {
  description = "URL complète de l'application web"
  value       = "https://${azurerm_linux_web_app.django.default_hostname}/"
}

output "nginx_url" {
  value       = "https://${azurerm_linux_web_app.nginx.default_hostname}/"
}