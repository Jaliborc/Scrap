### 1.1
* Turns out that Blizzard's Merchant window updates many times (unecessarily) at login. This could greatly slow down login by making Scrap2 repeatedly scan bags while the merchant window was closed. Added an workaround.
* Removed the BOE gray protection filter, as all gray items in Retail are BOE if appearance wasn't collected - the filter was too broad.
* Fixed an error that could occur when changing an item's tag after a bag button was detached.

## 1.0
* Tagging release!
* Weapons used in professions should no longer ever be considered as junk by default or any filter.
* Scrap2 now reports destroyed items in chat. If the item stays on your cursor, Scrap2 skips the message.
* Destroy Cheapest Junk and cleanup prompts now safely skip items whose vendor prices haven't loaded yet.
* Clarified how the low-level consumables filter compares item level with your character level.
* Made chat message icons slightly smaller.
* Bug fixes:
  * Fixed false update warnings caused by players running the original Scrap.
  * Fixed a bug that could occur if one character deleted another character's item list.
  * Fixed a bug that could cause low-level Warbound gear to be tagged as junk when only the Soulbound filter was set to Merchant.
  * Fixed a bug when checking low-level gear outside your bags.
  * Fixed an issue making StaleCheck look at Scrap1 versions.
  * Fixed a bank memory leak.

## 0.2 (beta)
* A chat message now appears whenever you change an item's tag.
* Scrap2 now skips items with no vendor value when selling junk.
* The low-level bound equipment filters no longer apply to raid/dungeon loot while a trade timer is active.
* Optimized tooltip scans when checking for quest items, unusable equipment and uncollected transmog appearances.
* Fixed issue detecting "binds on equip" gray items.
* Added the missing StaleChecks.

## 0.1 (beta)
* Had forgotten to implement the delete cheapest junk key! (^_^;)
* Fixed automatic tagging of off-hand weapons.
* Improved detection of uncollected transmog appearances on different versions of the same item.
* Improved tooltip data caching, resulting in greater prediction accuracy.
* Once you reach the collection limit for a pet, Scrap2 tags unbound, tradeable duplicates for auction and bound or untradeable duplicates as junk.
* Sale previews and bag cleanup now use the vendor price of the specific item in your bags, not the general price for that item ID.
* Goblin Glider Kit, Dalaran Hearthstone and Captain’s Signet of Command are now excluded from junk by default.

## 0.0 (beta)
* Initial release of Scrap2!
