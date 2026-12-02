local panel = LibStub('Sushi-3.3').ScrollingOptions('|Tinterface/addons/scrap/art/scrap-small:16:16:2:0|t Scrap2'):SetChildren(function(panel)
	panel:Add('Group')
	     :SetKeys {centerX = true, top = 30, right = 10}
	     :SetBackdrop {atlas='Scrap2BackdropTemplate', padding={top=2,bottom=3,right=2,left=2}}
	     :SetFlow('HORIZONTAL', 'HORIZONTAL')
	     :SetChildren(function(group)
			group:Add('Card', 'Welcome Screen', 'Learn how Scrap works and change basic settings.', 'Interface/Icons/INV_Misc_Book_07', 'VERTICAL')
			group:Add('Card', 'Window', 'Manage automatic actions, item lists, and tags.|n|cff808080Enter |cffa0ff00/scrap|r to open.|r', 'Interface/Addons/Scrap/art/scrap-big', 'VERTICAL')
			group:Add('Card', 'Key Bindings', 'Set shortcuts for tagging or destroying items.', 'Interface/Addons/Scrap2/art/keyboard', 'VERTICAL')
		end)

	panel:Add('Header', 'Frequently Asked Questions', 'GameFontHighlightLarge'):SetKeys {top = 30, bottom = 20}
end)

local about = LibStub('Sushi-3.3').Header(panel, 'Cleaning bags since |cffffffff2008|r|nBy João L. Cardoso', 'GameFontDisableSmall')
about:SetPoint('RIGHT', panel.Title)
about:SetJustifyH('RIGHT')