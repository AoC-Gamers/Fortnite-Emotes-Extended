# Compilación y distribución

GNU Make y Python 3.10 o posterior ejecutan las mismas fases en local y en
[GitHub Actions](../../.github/workflows/sourcemod-build.yml).

```sh
make deps-smx
make build-smx
make package-smx
make release
make validate-artifact
```

- `deps-smx` descarga `spcomp` y sus includes en `.deps/smx/`. El build local Linux conserva la URL fijada a `1.12.0-git7223`. Para elegir otra rama local, pasa `SOURCEMOD_ARCHIVE_URL=` junto con `SOURCEMOD_VERSION`. Windows selecciona el SDK mediante `SOURCEMOD_VERSION`.
  `SPCOMP` permite seleccionar un compilador ya instalado.
- `build-smx` deja los binarios y recursos en `.build/smx/` y el diagnóstico en
  `.build/build-smx-compile.log`.
- `package-smx` prepara y valida el árbol en `.build/package-smx/`.
- `release` prepara `dist/sourcemod/artifact/`, lo valida y genera el ZIP local
  en `dist/release/`. `RELEASE_BASENAME` permite cambiar el nombre.
- `validate-artifact` compara el árbol final con el mapa y las fuentes actuales.
  `SOURCEMOD_ARTIFACT_DIR` permite seleccionar otro árbol.
- `clean` limpia `.build/` y `dist/`. `clean-all` también limpia `.deps/`.

Desde otro directorio se puede usar `make -f "/ruta/al repositorio/Makefile" <target>`.
Las rutas relativas de las opciones de build y paquete se resuelven desde el
repositorio. Las variables se pueden pasar a Make o heredar del entorno.

## Contenido

El [mapa de paquete](../../scripts/package/package-map.json) declara los
entrypoints, sus destinos y los archivos que acompañan a cada plugin.

- `fortnite_emotes_extended.sp` → `addons/sourcemod/plugins/fortnite_emotes_extended.smx`

El paquete incluye los recursos de `models/fortnite_emotes/`, `sound/fortnite_emotes/` y `addons/sourcemod/data/fnemotes/`. Los modelos conservan su archivo original y su `.bz2`. El ZIP distribuye los audios como `.mp3.bz2`. [Extráelos](../../README.md#instalación) antes de cargar el plugin. SourceMod ejecuta `cfg/sourcemod/fortnite_emotes_extended.cfg` si el administrador lo proporciona. [Referencia de AutoExecConfig](https://sm.alliedmods.net/new-api/sourcemod/AutoExecConfig)
El ZIP incluye las fuentes SourcePawn de producto, los recursos seleccionados, el
README y los textos legales disponibles. El mapa, las guías técnicas y el log de
compilación se consultan por separado.

## Dependencias

El build utiliza los includes de SourceMod y los que están versionados en
`addons/sourcemod/scripting/include/`. Consulta la [API pública y los includes](../emotes/README.md#api-pública).

## CI

GitHub Actions usa la variable de organización `SOURCEMOD_VERSION` para
seleccionar la rama del SDK. La preparación falla si la variable falta o tiene
un formato distinto de `mayor.menor`.

GitHub Actions prepara el host, ejecuta las fases de Make y guarda el ZIP como artefacto. El job `publish-channel` toma ese ZIP y publica desde `main` o `develop` con permisos de escritura. Las pull requests generan artefactos temporales.

| Canal o versión | Tag | ZIP |
|---|---|---|
| Estable | `channel/latest` | `fortnite-emotes-extended-latest.zip` |
| Integración | `channel/develop` | `fortnite-emotes-extended-develop.zip` |
| Versionada | `sourcemod/vX.Y.Z` | `fortnite-emotes-extended-<version>.zip` |

Consulta el [workflow de releases versionadas](../../.github/workflows/release.yml).

## Caché local de SourceMod en Linux

`make deps-smx` comparte los paquetes por SHA-256 en
`${XDG_CACHE_HOME:-$HOME/.cache}/sourcemod`.
Cada preparación consulta el origen de la rama móvil. Si el servidor confirma el ETag y el SHA-256 local coincide, se reutiliza la descarga. Cada proyecto recibe una copia privada de los compiladores y los includes en la ruta habitual.

Para cambiar de ubicación, define `SMX_CACHE_DIR` con una ruta absoluta
externa al proyecto. Usa `make deps-smx SMX_CACHE_DIR=off` para seguir
el flujo anterior. La caché local no participa en CI.
