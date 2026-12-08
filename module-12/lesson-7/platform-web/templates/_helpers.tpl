{{/*
Return the chart name, allowing a short override.
*/}}
{{- define "platform-web.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Return a full resource name.
*/}}
{{- define "platform-web.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- $name := default .Chart.Name .Values.nameOverride -}}
{{- if contains $name .Release.Name -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{/*
Return chart name and chart version label.
*/}}
{{- define "platform-web.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Common labels applied to chart-managed resources.
*/}}
{{- define "platform-web.labels" -}}
helm.sh/chart: {{ include "platform-web.chart" . }}
{{ include "platform-web.selectorLabels" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}

{{/*
Labels used by workload selectors.
*/}}
{{- define "platform-web.selectorLabels" -}}
app.kubernetes.io/name: {{ include "platform-web.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{/*
Resolve the ServiceAccount name.
*/}}
{{- define "platform-web.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
{{- default (include "platform-web.fullname" .) .Values.serviceAccount.name -}}
{{- else -}}
{{- default "default" .Values.serviceAccount.name -}}
{{- end -}}
{{- end -}}
