{{- define "artex.name" -}}
{{- default "artex" .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "artex.fullname" -}}
{{- default (include "artex.name" .) .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "artex.labels" -}}
app.kubernetes.io/name: {{ include "artex.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- end -}}

{{- define "artex.serviceAccountName" -}}
{{ include "artex.fullname" . }}
{{- end -}}

{{- define "artex.postgresName" -}}
{{ include "artex.fullname" . }}-postgres
{{- end -}}
