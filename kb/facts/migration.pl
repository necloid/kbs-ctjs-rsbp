% GENERATED oleh scripts/build_migration.py (T13). Jangan diedit manual; ubah tabel di skrip.
% Sumber: docs/MIGRATION.md (Breaking Changes) @ vendor/ctjs. Butir yang dilewati: kb/migration_skipped.md.
% Pengganti `none` = dihapus tanpa pengganti. Rantai A -> B -> C ditelusuri aturan R2.

% --- removed_class/2 ---
removed_class('EventLib', 'event.message').
source(removed_class('EventLib', 'event.message'), 'docs/MIGRATION.md', 81).
removed_class('Message', 'TextComponent').
source(removed_class('Message', 'TextComponent'), 'docs/MIGRATION.md', 94).
removed_class('EntityLivingBase', 'LivingEntity').
source(removed_class('EntityLivingBase', 'LivingEntity'), 'docs/MIGRATION.md', 111).
removed_class('TileEntity', 'BlockEntity').
source(removed_class('TileEntity', 'BlockEntity'), 'docs/MIGRATION.md', 113).
removed_class('DisplayLine', 'Text').
source(removed_class('DisplayLine', 'Text'), 'docs/MIGRATION.md', 172).
removed_class('Tessellator', 'Renderer3d').
source(removed_class('Tessellator', 'Renderer3d'), 'docs/MIGRATION.md', 179).
removed_class('GuiHandler', 'Client.currentGui.set').
source(removed_class('GuiHandler', 'Client.currentGui.set'), 'docs/MIGRATION.md', 193).

% --- removed_method/3 ---
removed_method('Entity', setAir, none).
source(removed_method('Entity', setAir, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', dropItem, none).
source(removed_method('Entity', dropItem, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', setIsOutsideBorder, none).
source(removed_method('Entity', setIsOutsideBorder, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', setPosition, none).
source(removed_method('Entity', setPosition, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', setAngles, none).
source(removed_method('Entity', setAngles, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', setOnFire, none).
source(removed_method('Entity', setOnFire, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', extinguish, none).
source(removed_method('Entity', extinguish, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', move, none).
source(removed_method('Entity', move, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', setIsSilent, none).
source(removed_method('Entity', setIsSilent, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', addVelocity, none).
source(removed_method('Entity', addVelocity, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', setIsSneaking, none).
source(removed_method('Entity', setIsSneaking, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', setIsSprinting, none).
source(removed_method('Entity', setIsSprinting, none), 'docs/MIGRATION.md', 60).
removed_method('Entity', setIsInvisible, none).
source(removed_method('Entity', setIsInvisible, none), 'docs/MIGRATION.md', 60).
removed_method('LivingEntity', addPotionEffect, none).
source(removed_method('LivingEntity', addPotionEffect, none), 'docs/MIGRATION.md', 61).
removed_method('LivingEntity', clearPotionEffects, none).
source(removed_method('LivingEntity', clearPotionEffects, none), 'docs/MIGRATION.md', 61).
removed_method('LivingEntity', setHP, none).
source(removed_method('LivingEntity', setHP, none), 'docs/MIGRATION.md', 61).
removed_method('LivingEntity', setAbsorption, none).
source(removed_method('LivingEntity', setAbsorption, none), 'docs/MIGRATION.md', 61).
removed_method('Settings', setDifficulty, none).
source(removed_method('Settings', setDifficulty, none), 'docs/MIGRATION.md', 62).
removed_method('World', getSeed, none).
source(removed_method('World', getSeed, none), 'docs/MIGRATION.md', 63).
removed_method('World', getType, none).
source(removed_method('World', getType, none), 'docs/MIGRATION.md', 63).
removed_method('Particle', multiplyVelocity, none).
source(removed_method('Particle', multiplyVelocity, none), 'docs/MIGRATION.md', 64).
removed_method('ClassFilterTrigger', setPacketClass, setFilteredClass).
source(removed_method('ClassFilterTrigger', setPacketClass, setFilteredClass), 'docs/MIGRATION.md', 80).
removed_method('ClassFilterTrigger', setPacketClasses, setFilteredClasses).
source(removed_method('ClassFilterTrigger', setPacketClasses, setFilteredClasses), 'docs/MIGRATION.md', 80).
removed_method('Entity', getRider, getRiders).
source(removed_method('Entity', getRider, getRiders), 'docs/MIGRATION.md', 107).
removed_method('Entity', isAirborne, none).
source(removed_method('Entity', isAirborne, none), 'docs/MIGRATION.md', 108).
removed_method('LivingEntity', getItemInSlot, getStackInSlot).
source(removed_method('LivingEntity', getItemInSlot, getStackInSlot), 'docs/MIGRATION.md', 112).
removed_method('PotionEffect', isDurationMax, isInfinite).
source(removed_method('PotionEffect', isDurationMax, isInfinite), 'docs/MIGRATION.md', 116).
removed_method('Item', isDamagable, isDamageable).
source(removed_method('Item', isDamagable, isDamageable), 'docs/MIGRATION.md', 119).
removed_method('Item', getRawNBT, getNBT).
source(removed_method('Item', getRawNBT, getNBT), 'docs/MIGRATION.md', 120).
removed_method('Chunk', getAllTileEntities, getAllBlockEntities).
source(removed_method('Chunk', getAllTileEntities, getAllBlockEntities), 'docs/MIGRATION.md', 125).
removed_method('Chunk', getAllTilesEntitiesOfType, getAllBlockEntitiesOfType).
source(removed_method('Chunk', getAllTilesEntitiesOfType, getAllBlockEntitiesOfType), 'docs/MIGRATION.md', 126).
removed_method('Block', getMetadata, none).
source(removed_method('Block', getMetadata, none), 'docs/MIGRATION.md', 128).
removed_method('Block', isPowered, isReceivingPower).
source(removed_method('Block', isPowered, isReceivingPower), 'docs/MIGRATION.md', 129).
removed_method('Block', getRedstoneStrength, getReceivingPower).
source(removed_method('Block', getRedstoneStrength, getReceivingPower), 'docs/MIGRATION.md', 129).
removed_method('BlockFace', fromMCEnumFacing, fromMC).
source(removed_method('BlockFace', fromMCEnumFacing, fromMC), 'docs/MIGRATION.md', 131).
removed_method('BlockType', getDefaultMetadata, none).
source(removed_method('BlockType', getDefaultMetadata, none), 'docs/MIGRATION.md', 133).
removed_method('BlockType', getHarvestLevel, none).
source(removed_method('BlockType', getHarvestLevel, none), 'docs/MIGRATION.md', 133).
removed_method('Scoreboard', getScoreboardTitle, getTitle).
source(removed_method('Scoreboard', getScoreboardTitle, getTitle), 'docs/MIGRATION.md', 135).
removed_method('Scoreboard.Score', getPoints, getScore).
source(removed_method('Scoreboard.Score', getPoints, getScore), 'docs/MIGRATION.md', 139).
removed_method('Scoreboard.Score', setPoints, setScore).
source(removed_method('Scoreboard.Score', setPoints, setScore), 'docs/MIGRATION.md', 139).
removed_method('Settings.SkinWrapper', getCape, isCapeEnabled).
source(removed_method('Settings.SkinWrapper', getCape, isCapeEnabled), 'docs/MIGRATION.md', 144).
removed_method('Settings.VideoWrapper', getGraphics, getGraphicsMode).
source(removed_method('Settings.VideoWrapper', getGraphics, getGraphicsMode), 'docs/MIGRATION.md', 145).
removed_method('Settings.VideoWrapper', get3dAnaglyph, none).
source(removed_method('Settings.VideoWrapper', get3dAnaglyph, none), 'docs/MIGRATION.md', 146).
removed_method('ChatLib', getChatMessage, 'event.message').
source(removed_method('ChatLib', getChatMessage, 'event.message'), 'docs/MIGRATION.md', 154).
removed_method('Player', getRawYaw, none).
source(removed_method('Player', getRawYaw, none), 'docs/MIGRATION.md', 156).
removed_method('World', getAllTileEntities, getAllBlockEntities).
source(removed_method('World', getAllTileEntities, getAllBlockEntities), 'docs/MIGRATION.md', 164).
removed_method('World', getAllTilesEntitiesOfType, getAllBlockEntitiesOfType).
source(removed_method('World', getAllTilesEntitiesOfType, getAllBlockEntitiesOfType), 'docs/MIGRATION.md', 165).
removed_method('Renderer', drawShape, 'Shape.draw').
source(removed_method('Renderer', drawShape, 'Shape.draw'), 'docs/MIGRATION.md', 181).
removed_method('Renderer', getDrawMode, begin).
source(removed_method('Renderer', getDrawMode, begin), 'docs/MIGRATION.md', 188).
removed_method('Renderer', setDrawMode, begin).
source(removed_method('Renderer', setDrawMode, begin), 'docs/MIGRATION.md', 188).
removed_method('Renderer', retainTransforms, none).
source(removed_method('Renderer', retainTransforms, none), 'docs/MIGRATION.md', 189).
removed_method('Renderer', enableAlpha, none).
source(removed_method('Renderer', enableAlpha, none), 'docs/MIGRATION.md', 191).
removed_method('Renderer', disableAlpha, none).
source(removed_method('Renderer', disableAlpha, none), 'docs/MIGRATION.md', 191).
removed_method('Gui', isControlDown, hasControlDown).
source(removed_method('Gui', isControlDown, hasControlDown), 'docs/MIGRATION.md', 194).
removed_method('Gui', isAltDown, hasAltDown).
source(removed_method('Gui', isAltDown, hasAltDown), 'docs/MIGRATION.md', 194).
removed_method('Gui', isShiftDown, hasShiftDown).
source(removed_method('Gui', isShiftDown, hasShiftDown), 'docs/MIGRATION.md', 194).
removed_method('TabList', getHeaderMessage, getHeaderComponent).
source(removed_method('TabList', getHeaderMessage, getHeaderComponent), 'docs/MIGRATION.md', 200).
removed_method('TabList', getFooterMessage, getFooterComponent).
source(removed_method('TabList', getFooterMessage, getFooterComponent), 'docs/MIGRATION.md', 201).
removed_method('Client', getChatGUI, getChatGui).
source(removed_method('Client', getChatGUI, getChatGui), 'docs/MIGRATION.md', 211).
removed_method('Config', modulesFolder, 'ChatTriggers.MODULES_FOLDER').
source(removed_method('Config', modulesFolder, 'ChatTriggers.MODULES_FOLDER'), 'docs/MIGRATION.md', 213).
removed_method('ChatTriggers', loadCT, load).
source(removed_method('ChatTriggers', loadCT, load), 'docs/MIGRATION.md', 214).
removed_method('ChatTriggers', unloadCT, unload).
source(removed_method('ChatTriggers', unloadCT, unload), 'docs/MIGRATION.md', 214).

% --- removed_trigger/2 ---
removed_trigger(screenshottaken, none).
source(removed_trigger(screenshottaken, none), 'docs/MIGRATION.md', 72).
removed_trigger(pickupitem, none).
source(removed_trigger(pickupitem, none), 'docs/MIGRATION.md', 72).
removed_trigger(chatcomponentclicked, none).
source(removed_trigger(chatcomponentclicked, none), 'docs/MIGRATION.md', 72).
removed_trigger(chatcomponenthovered, none).
source(removed_trigger(chatcomponenthovered, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderslot, none).
source(removed_trigger(renderslot, none), 'docs/MIGRATION.md', 72).
removed_trigger(guidrawbackground, none).
source(removed_trigger(guidrawbackground, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderbosshealth, none).
source(removed_trigger(renderbosshealth, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderdebug, none).
source(removed_trigger(renderdebug, none), 'docs/MIGRATION.md', 72).
removed_trigger(rendercrosshair, none).
source(removed_trigger(rendercrosshair, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderhotbar, none).
source(removed_trigger(renderhotbar, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderexperience, none).
source(removed_trigger(renderexperience, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderarmor, none).
source(removed_trigger(renderarmor, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderhealth, none).
source(removed_trigger(renderhealth, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderfood, none).
source(removed_trigger(renderfood, none), 'docs/MIGRATION.md', 72).
removed_trigger(rendermounthealth, none).
source(removed_trigger(rendermounthealth, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderair, none).
source(removed_trigger(renderair, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderportal, none).
source(removed_trigger(renderportal, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderjumpbar, none).
source(removed_trigger(renderjumpbar, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderchat, none).
source(removed_trigger(renderchat, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderhelmet, none).
source(removed_trigger(renderhelmet, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderhand, none).
source(removed_trigger(renderhand, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderscoreboard, none).
source(removed_trigger(renderscoreboard, none), 'docs/MIGRATION.md', 72).
removed_trigger(rendertitle, none).
source(removed_trigger(rendertitle, none), 'docs/MIGRATION.md', 72).
removed_trigger(preitemrender, none).
source(removed_trigger(preitemrender, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderitemintogui, none).
source(removed_trigger(renderitemintogui, none), 'docs/MIGRATION.md', 72).
removed_trigger(noteblockplay, none).
source(removed_trigger(noteblockplay, none), 'docs/MIGRATION.md', 72).
removed_trigger(noteblockchange, none).
source(removed_trigger(noteblockchange, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderitemoverlayintogui, none).
source(removed_trigger(renderitemoverlayintogui, none), 'docs/MIGRATION.md', 72).
removed_trigger(renderslothighlight, none).
source(removed_trigger(renderslothighlight, none), 'docs/MIGRATION.md', 72).
removed_trigger(postrenderentity, none).
source(removed_trigger(postrenderentity, none), 'docs/MIGRATION.md', 72).
removed_trigger(postrendertileentity, none).
source(removed_trigger(postrendertileentity, none), 'docs/MIGRATION.md', 72).
removed_trigger(attackentity, playerinteract).
source(removed_trigger(attackentity, playerinteract), 'docs/MIGRATION.md', 74).
removed_trigger(hitblock, playerinteract).
source(removed_trigger(hitblock, playerinteract), 'docs/MIGRATION.md', 74).
removed_trigger(blockbreak, playerinteract).
source(removed_trigger(blockbreak, playerinteract), 'docs/MIGRATION.md', 74).
removed_trigger(guimouserelease, guimouseclick).
source(removed_trigger(guimouserelease, guimouseclick), 'docs/MIGRATION.md', 74).
removed_trigger(rendertileentity, renderblockentity).
source(removed_trigger(rendertileentity, renderblockentity), 'docs/MIGRATION.md', 79).
