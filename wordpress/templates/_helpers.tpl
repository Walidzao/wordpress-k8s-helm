{{- define "wordpress.fullname" -}}
{{- .Release.Name }}-wordpress
{{- end }}

{{- define "wordpress.mysql.fullname" -}}
{{- .Release.Name }}-mysql
{{- end }}

{{- define "wordpress.labels" -}}
app: {{ .Release.Name }}
{{- end }}
