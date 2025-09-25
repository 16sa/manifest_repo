{{- define "shopfront.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "shopfront.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "shopfront.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}