{{- define "stockmanager.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "stockmanager.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "stockmanager.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}