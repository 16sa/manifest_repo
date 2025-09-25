{{- define "productcatalogue.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "productcatalogue.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "productcatalogue.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}