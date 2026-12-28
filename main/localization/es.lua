local AceLocale = LibStub('AceLocale-3.0')
local L = AceLocale:NewLocale('Scrap2', 'esES') or AceLocale:NewLocale('Scrap2', 'esMX')
if not L then return end

L.Banked = 'Has guardado %d |4montón:montones; de objetos en %s'
L.ConfirmDestroy = 'Tu inventario está lleno. ¿Quieres destruir este montón valorado en %s?'
L.DestroyCheapestJunk = 'Destruir la chatarra de menor valor'
L.Destroyed = 'Has destruido %s'
L.GuildRepaired = 'Tu hermandad ha reparado tu armadura por %s'
L.MissingAddon = 'No se ha encontrado el accesorio |cffffffff%s|r. Comprueba que esté instalado y activado en la lista de accesorios.'
L.Repaired = 'Has reparado tu armadura por %s'
L.SellJunk = 'Vender chatarra'
L.SettingsConverted = '|cffffffffScrap2|r ha detectado y convertido tus |cffffffffajustes de Scrap1|r. Los ajustes originales de Scrap1 |cffffffffse conservan|r por seguridad.'
L.SoldJunk = 'Has vendido los montones con la etiqueta %s por %s'
L.TagBinding = 'Etiquetar  %s'
L.TagItem = 'Asignar %s a %s'
L.TagPicker = 'Selector de etiquetas'
L.ToggleWindow = 'Mostrar u ocultar la ventana'
