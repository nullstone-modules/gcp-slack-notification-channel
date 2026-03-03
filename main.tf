variable "slack_workspace" {
  type = string
  description = <<EOF
The name of the Slack workspace to send messages.
EOF
}

variable "slack_oauth_token" {
  type        = string
  sensitive   = true
  description = <<EOF
A Slack OAuth token used to authenticate the notification channel to send messages to your private Slack workspace channel.
EOF
}

variable "channel_name" {
  type        = string
  description = <<EOF
This notification source sends messages to this channel in Slack.
EOF
}

locals {
  // This local ensures channel_name starts with "#"
  channel_name = "#${trimprefix(var.channel_name, "#")}"
}

resource "google_monitoring_notification_channel" "this" {
  display_name = "Slack Alerts for ${local.channel_name} (${local.resource_name})"
  type         = "slack"

  labels = {
    channel_name = local.channel_name
    team         = var.slack_workspace
    auth_token   = nonsensitive(var.slack_oauth_token)
  }
}

output "notification_name" {
  value       = google_monitoring_notification_channel.this.name
  description = "string ||| The name of the notification channel"
}
