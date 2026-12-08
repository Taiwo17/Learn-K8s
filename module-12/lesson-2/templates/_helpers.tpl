{{- define "web-platform.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "web-platform.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "web-platform.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "web-platform.labels" -}}
app.kubernetes.io/name: {{ include "web-platform.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | quote }}
{{- end -}}

{{- define "web-platform.selectorLabels" -}}
app.kubernetes.io/name: {{ include "web-platform.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}
