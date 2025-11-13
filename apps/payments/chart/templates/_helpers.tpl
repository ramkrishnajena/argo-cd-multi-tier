{{- define "payments.name" -}}
{{- default .Chart.Name .Values.nameOverride -}}
{{- end -}}

{{- define "payments.fullname" -}}
{{- printf "%s-%s" (include "payments.name" .) .Release.Namespace | trunc 63 | trimSuffix "-" -}}
{{- end -}}
