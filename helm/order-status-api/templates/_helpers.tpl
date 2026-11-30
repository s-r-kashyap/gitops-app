{{/*
Expand the name of the chart.
*/}}
{{- define "order-status-api.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "order-status-api.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Target namespace: explicit namespaceOverride if set, otherwise Helm release namespace.
*/}}
{{- define "order-status-api.namespace" -}}
{{- default .Release.Namespace .Values.namespaceOverride }}
{{- end }}

{{/*
Chart label string.
*/}}
{{- define "order-status-api.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels combining chart metadata and user-supplied labels.
*/}}
{{- define "order-status-api.labels" -}}
helm.sh/chart: {{ include "order-status-api.chart" . }}
{{ include "order-status-api.selectorLabels" . }}
{{- with .Values.labels }}
{{- toYaml . | nindent 0 }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels (immutable once Deployment is created).
*/}}
{{- define "order-status-api.selectorLabels" -}}
app.kubernetes.io/name: {{ include "order-status-api.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}