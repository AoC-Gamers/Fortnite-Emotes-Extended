# Changelog

## Unreleased

### Cambiado

- El ZIP distribuye los audios únicamente como `.mp3.bz2`. La instalación
  reconstruye los MP3 para el servidor y conserva los archivos comprimidos para FastDL.

### Desarrollo

- En Linux local, `make deps-smx` reutiliza paquetes de SourceMod de la caché compartida si el servidor confirma el ETag y el SHA-256 local coincide. Cada proyecto conserva su propia copia de los compiladores y los includes.

- Make y GitHub Actions comparten el flujo de compilación y validación del ZIP instalable. El empaquetado usa los recursos actuales y sus archivos FastDL.
