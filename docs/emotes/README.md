# Emotes y bailes

## Comandos principales

- `sm_emote`
- `sm_emotecode`
- `sm_dance`
- `sm_dancecode`
- `sm_setemote`
- `sm_setdance`
- `sm_emotes_resources`
- `sm_emotes_reloadresources`

## Configuración relevante

- `sm_emotes_cooldown`
- `sm_emotes_sounds`
- `sm_emotes_soundvolume`
- `sm_emotes_hide_weapons`
- `sm_emotes_hide_enemies`
- `sm_emotes_teleportonend`
- `sm_emotes_speed`
- `sm_emotes_download_resources`
- `sm_emotes_admin_flag_menu`
- `sm_dances_admin_flag_menu`

## API pública

La biblioteca pública registrada por el plugin es `fnemotes`.

- `native bool fnemotes_IsClientEmoting(int iClient)`
- `forward void fnemotes_OnEmote(int iClient)`

El contrato está declarado en [`fnemotes.inc`](../../addons/sourcemod/scripting/include/fnemotes.inc).
El ZIP distribuye este include. `colors.inc`, `pause.inc`, `readyup.inc` y
`vip_core.inc` son dependencias de compilación.

## Recursos

Las rutas del catálogo original son `models/fortnite_emotes/original/` y
`sound/fortnite_emotes/original/`. El ZIP incluye los modelos `.mdl`, `.vvd`
y `.dx90.vtx` y sus copias `.bz2`. Los audios del ZIP están en formato
`.mp3.bz2`. Sigue los pasos de [instalación](../../README.md#instalación)
para obtener los MP3 en el servidor.
