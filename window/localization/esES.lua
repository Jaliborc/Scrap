local AceLocale = LibStub('AceLocale-3.0')
local L = AceLocale:NewLocale('Scrap2_Window', 'esES') or AceLocale:NewLocale('Scrap2_Window', 'esMX')
if not L then return end

L.AutoDeposit = 'Depósito automático'
L.AutoRepair = 'Reparación automática'
L.AutoSell = 'Venta automática'
L.ConsumableThreshold = 'Determina lo bajo que debe ser el nivel requerido de un consumible para considerarlo de nivel bajo. Con un 50 %, por ejemplo, el nivel requerido debe ser la mitad del nivel de tu personaje.'
L.DeleteTag = '¿Seguro que quieres eliminar |cnNORMAL_FONT_COLOR:|A:%s:14:14|a %s|r de todas las listas?\nEsta acción no se puede deshacer.'
L.EnterTagName = 'Introduce el nombre de la etiqueta:'
L.EquipmentThreshold = 'Determina lo bajo que debe ser el nivel de un objeto para considerarlo de nivel bajo. Con un 50 %, por ejemplo, debe tener la mitad del nivel del objeto que llevas equipado en esa ranura.'
L.Glow = 'Resplandor'
L.ItemFilters = 'Filtros de objetos'
L.ItemLevelThreshold = 'Umbral de nivel de objeto'
L.LowLevel = 'Nivel bajo'
L.NewTag = 'Nueva etiqueta'
L.SafeSell = 'Venta segura'
L.SetItemTag = 'Marcar %s como %s'
L.ShowIcon = 'Mostrar icono'
L.UseGuildFunds = 'Usar fondos de la hermandad'
