{{- define "restaurant-app.name" -}}
{{- .Chart.Name }}
{{- end }}

{{- define "restaurant-app.fullname" -}}
{{- printf "%s-%s" .Release.Name .Chart.Name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "restaurant-app.labels" -}}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
app.kubernetes.io/name: {{ include "restaurant-app.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define "restaurant-app.selectorLabels" -}}
app.kubernetes.io/name: {{ include "restaurant-app.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
