{{- define "network-policy.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "network-policy.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "network-policy.name" .) | trunc 63 | trimSuffix "-" }}
{{- end }}
