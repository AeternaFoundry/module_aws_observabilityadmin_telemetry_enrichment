resource "aws_observabilityadmin_telemetry_enrichment" "observabilityadmin_telemetry_enrichments" {
  for_each = var.observabilityadmin_telemetry_enrichments

  region = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
    }
  }
}

