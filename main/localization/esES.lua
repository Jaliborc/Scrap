local AceLocale = LibStub('AceLocale-3.0')
local L = AceLocale:NewLocale('Scrap2', 'esES') or AceLocale:NewLocale('Scrap2', 'esMX')
if not L then return end

L.AddItem = 'Asignar %s a %s'
L.Banked = 'Has guardado %d |4montón:montones; de objetos en %s'
L.GuildRepaired = 'Tu hermandad ha reparado tu armadura por %s'
L.RemoveItem = 'Quitar %s de %s'
L.Repaired = 'Has reparado tu armadura por %s'
L.SellJunk = 'Vender chatarra'
L.SoldJunk = 'Has vendido %s por %s'
