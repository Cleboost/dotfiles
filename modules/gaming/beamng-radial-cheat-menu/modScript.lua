-- Auto-load CheatMenu GE extension with manual unload mode so it persists across maps
log('D', 'CheatMenu_modScript', 'Executing modScript: loading cheatMenuu')
setExtensionUnloadMode('cheatMenuu', 'manual')
extensions.load('cheatMenuu')
