% GENERATED oleh scripts/extract_methods.py (T11). Jangan diedit manual.
% Sumber: source Kotlin di vendor/ctjs (tree-sitter-kotlin). Aturan pemetaan: docstring skrip
% dan kb/README.md. Max `inf` = vararg. Akses properti bean (`x` dari getX) dicatat sebagai
% method(C, x, 0, 0). Kelas bersarang memakai nama 'Luar.Dalam'.

% --- Action (class com.chattriggers.ctjs.api.inventory.action.Action) ---
method('Action', 'Companion', 0, 0).
source(method('Action', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 31).
method('Action', 'Type', 0, 0).
source(method('Action', 'Type', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 52).
method('Action', getSlot, 0, 0).
source(method('Action', getSlot, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 8).
method('Action', getWindowId, 0, 0).
source(method('Action', getWindowId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 8).
method('Action', of, 3, 3).
source(method('Action', of, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 43).
method('Action', setSlot, 1, 1).
source(method('Action', setSlot, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 8).
method('Action', setWindowId, 1, 1).
source(method('Action', setWindowId, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 8).
method('Action', slot, 0, 0).
source(method('Action', slot, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 8).
method('Action', windowId, 0, 0).
source(method('Action', windowId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 8).
returns('Action', 'Type', 'Action.Type').
source(returns('Action', 'Type', 'Action.Type'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 52).
complete_owner('Action').
source(complete_owner('Action'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 8).

% --- Action.Type (enum com.chattriggers.ctjs.api.inventory.action.Action.Type) ---
method('Action.Type', 'CLICK', 0, 0).
source(method('Action.Type', 'CLICK', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 53).
method('Action.Type', 'DRAG', 0, 0).
source(method('Action.Type', 'DRAG', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 53).
method('Action.Type', 'DROP', 0, 0).
source(method('Action.Type', 'DROP', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 53).
method('Action.Type', 'KEY', 0, 0).
source(method('Action.Type', 'KEY', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 53).
method('Action.Type', entries, 0, 0).
source(method('Action.Type', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 52).
method('Action.Type', getEntries, 0, 0).
source(method('Action.Type', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 52).
method('Action.Type', valueOf, 1, 1).
source(method('Action.Type', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 52).
method('Action.Type', values, 0, 0).
source(method('Action.Type', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 52).
returns('Action.Type', 'CLICK', 'Action.Type').
source(returns('Action.Type', 'CLICK', 'Action.Type'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 53).
returns('Action.Type', 'DRAG', 'Action.Type').
source(returns('Action.Type', 'DRAG', 'Action.Type'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 53).
returns('Action.Type', 'DROP', 'Action.Type').
source(returns('Action.Type', 'DROP', 'Action.Type'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 53).
returns('Action.Type', 'KEY', 'Action.Type').
source(returns('Action.Type', 'KEY', 'Action.Type'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 53).
returns('Action.Type', valueOf, 'Action.Type').
source(returns('Action.Type', valueOf, 'Action.Type'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/Action.kt', 52).

% --- Block (class com.chattriggers.ctjs.api.world.block.Block) ---
method('Block', canBeHarvested, 0, 0).
source(method('Block', canBeHarvested, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 56).
method('Block', canBeHarvestedWith, 1, 1).
source(method('Block', canBeHarvestedWith, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 58).
method('Block', emittingPower, 0, 0).
source(method('Block', emittingPower, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 34).
method('Block', face, 0, 0).
source(method('Block', face, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 14).
method('Block', getEmittingPower, 0, 1).
source(method('Block', getEmittingPower, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 41).
method('Block', getFace, 0, 0).
source(method('Block', getFace, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 14).
method('Block', getPos, 0, 0).
source(method('Block', getPos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 13).
method('Block', getReceivingPower, 0, 0).
source(method('Block', getReceivingPower, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 49).
method('Block', getState, 0, 0).
source(method('Block', getState, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 31).
method('Block', getType, 0, 0).
source(method('Block', getType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 12).
method('Block', getX, 0, 0).
source(method('Block', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 16).
method('Block', getY, 0, 0).
source(method('Block', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 17).
method('Block', getZ, 0, 0).
source(method('Block', getZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 18).
method('Block', isEmittingPower, 0, 1).
source(method('Block', isEmittingPower, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 34).
method('Block', isReceivingPower, 0, 0).
source(method('Block', isReceivingPower, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 47).
method('Block', pos, 0, 0).
source(method('Block', pos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 13).
method('Block', receivingPower, 0, 0).
source(method('Block', receivingPower, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 47).
method('Block', state, 0, 0).
source(method('Block', state, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 31).
method('Block', toString, 0, 0).
source(method('Block', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 60).
method('Block', type, 0, 0).
source(method('Block', type, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 12).
method('Block', withFace, 1, 1).
source(method('Block', withFace, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 29).
method('Block', withPos, 1, 1).
source(method('Block', withPos, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 22).
method('Block', withType, 1, 1).
source(method('Block', withType, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 20).
method('Block', x, 0, 0).
source(method('Block', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 16).
method('Block', y, 0, 0).
source(method('Block', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 17).
method('Block', z, 0, 0).
source(method('Block', z, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 18).
returns('Block', face, 'BlockFace').
source(returns('Block', face, 'BlockFace'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 14).
returns('Block', getFace, 'BlockFace').
source(returns('Block', getFace, 'BlockFace'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 14).
returns('Block', getPos, 'BlockPos').
source(returns('Block', getPos, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 13).
returns('Block', getType, 'BlockType').
source(returns('Block', getType, 'BlockType'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 12).
returns('Block', pos, 'BlockPos').
source(returns('Block', pos, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 13).
returns('Block', type, 'BlockType').
source(returns('Block', type, 'BlockType'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 12).
returns('Block', withFace, 'Block').
source(returns('Block', withFace, 'Block'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 29).
returns('Block', withPos, 'Block').
source(returns('Block', withPos, 'Block'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 22).
returns('Block', withType, 'Block').
source(returns('Block', withType, 'Block'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 20).
complete_owner('Block').
source(complete_owner('Block'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/Block.kt', 11).

% --- BlockEntity (class com.chattriggers.ctjs.api.entity.BlockEntity) ---
extends('BlockEntity', 'CTWrapper').
source(extends('BlockEntity', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 10).
method('BlockEntity', block, 0, 0).
source(method('BlockEntity', block, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 22).
method('BlockEntity', blockPos, 0, 0).
source(method('BlockEntity', blockPos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 20).
method('BlockEntity', blockType, 0, 0).
source(method('BlockEntity', blockType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 18).
method('BlockEntity', getBlock, 0, 0).
source(method('BlockEntity', getBlock, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 22).
method('BlockEntity', getBlockPos, 0, 0).
source(method('BlockEntity', getBlockPos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 20).
method('BlockEntity', getBlockType, 0, 0).
source(method('BlockEntity', getBlockType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 18).
method('BlockEntity', getMcValue, 0, 0).
source(method('BlockEntity', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 10).
method('BlockEntity', getX, 0, 0).
source(method('BlockEntity', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 12).
method('BlockEntity', getY, 0, 0).
source(method('BlockEntity', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 14).
method('BlockEntity', getZ, 0, 0).
source(method('BlockEntity', getZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 16).
method('BlockEntity', mcValue, 0, 0).
source(method('BlockEntity', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 10).
method('BlockEntity', toString, 0, 0).
source(method('BlockEntity', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 24).
method('BlockEntity', x, 0, 0).
source(method('BlockEntity', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 12).
method('BlockEntity', y, 0, 0).
source(method('BlockEntity', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 14).
method('BlockEntity', z, 0, 0).
source(method('BlockEntity', z, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 16).
returns('BlockEntity', block, 'Block').
source(returns('BlockEntity', block, 'Block'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 22).
returns('BlockEntity', blockPos, 'BlockPos').
source(returns('BlockEntity', blockPos, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 20).
returns('BlockEntity', blockType, 'BlockType').
source(returns('BlockEntity', blockType, 'BlockType'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 18).
returns('BlockEntity', getBlock, 'Block').
source(returns('BlockEntity', getBlock, 'Block'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 22).
returns('BlockEntity', getBlockPos, 'BlockPos').
source(returns('BlockEntity', getBlockPos, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 20).
returns('BlockEntity', getBlockType, 'BlockType').
source(returns('BlockEntity', getBlockType, 'BlockType'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 18).
complete_owner('BlockEntity').
source(complete_owner('BlockEntity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/BlockEntity.kt', 10).

% --- BlockFace (enum com.chattriggers.ctjs.api.world.block.BlockFace) ---
extends('BlockFace', 'CTWrapper').
source(extends('BlockFace', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 9).
method('BlockFace', 'Axis', 0, 0).
source(method('BlockFace', 'Axis', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 95).
method('BlockFace', 'AxisDirection', 0, 0).
source(method('BlockFace', 'AxisDirection', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 79).
method('BlockFace', 'Companion', 0, 0).
source(method('BlockFace', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 121).
method('BlockFace', 'DOWN', 0, 0).
source(method('BlockFace', 'DOWN', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 16).
method('BlockFace', 'EAST', 0, 0).
source(method('BlockFace', 'EAST', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 21).
method('BlockFace', 'NORTH', 0, 0).
source(method('BlockFace', 'NORTH', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 18).
method('BlockFace', 'Plane', 0, 0).
source(method('BlockFace', 'Plane', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 65).
method('BlockFace', 'SOUTH', 0, 0).
source(method('BlockFace', 'SOUTH', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 19).
method('BlockFace', 'UP', 0, 0).
source(method('BlockFace', 'UP', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 17).
method('BlockFace', 'WEST', 0, 0).
source(method('BlockFace', 'WEST', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 20).
method('BlockFace', axis, 0, 0).
source(method('BlockFace', axis, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 12).
method('BlockFace', axisDirection, 0, 0).
source(method('BlockFace', axisDirection, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 11).
method('BlockFace', directionVec, 0, 0).
source(method('BlockFace', directionVec, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 13).
method('BlockFace', entries, 0, 0).
source(method('BlockFace', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 9).
method('BlockFace', fromMC, 1, 1).
source(method('BlockFace', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 123).
method('BlockFace', getAxis, 0, 0).
source(method('BlockFace', getAxis, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 12).
method('BlockFace', getAxisDirection, 0, 0).
source(method('BlockFace', getAxisDirection, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 11).
method('BlockFace', getDirectionVec, 0, 0).
source(method('BlockFace', getDirectionVec, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 13).
method('BlockFace', getEntries, 0, 0).
source(method('BlockFace', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 9).
method('BlockFace', getMcValue, 0, 0).
source(method('BlockFace', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 14).
method('BlockFace', getOffsetX, 0, 0).
source(method('BlockFace', getOffsetX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 25).
method('BlockFace', getOffsetY, 0, 0).
source(method('BlockFace', getOffsetY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 27).
method('BlockFace', getOffsetZ, 0, 0).
source(method('BlockFace', getOffsetZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 29).
method('BlockFace', getOpposite, 0, 0).
source(method('BlockFace', getOpposite, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 23).
method('BlockFace', getSerializedName, 0, 0).
source(method('BlockFace', getSerializedName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 63).
method('BlockFace', mcValue, 0, 0).
source(method('BlockFace', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 14).
method('BlockFace', offsetX, 0, 0).
source(method('BlockFace', offsetX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 25).
method('BlockFace', offsetY, 0, 0).
source(method('BlockFace', offsetY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 27).
method('BlockFace', offsetZ, 0, 0).
source(method('BlockFace', offsetZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 29).
method('BlockFace', opposite, 0, 0).
source(method('BlockFace', opposite, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 23).
method('BlockFace', rotateAround, 1, 1).
source(method('BlockFace', rotateAround, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 31).
method('BlockFace', rotateX, 0, 0).
source(method('BlockFace', rotateX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 39).
method('BlockFace', rotateY, 0, 0).
source(method('BlockFace', rotateY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 47).
method('BlockFace', rotateZ, 0, 0).
source(method('BlockFace', rotateZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 55).
method('BlockFace', serializedName, 0, 0).
source(method('BlockFace', serializedName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 63).
method('BlockFace', valueOf, 1, 1).
source(method('BlockFace', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 9).
method('BlockFace', values, 0, 0).
source(method('BlockFace', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 9).
returns('BlockFace', 'Axis', 'BlockFace.Axis').
source(returns('BlockFace', 'Axis', 'BlockFace.Axis'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 95).
returns('BlockFace', 'AxisDirection', 'BlockFace.AxisDirection').
source(returns('BlockFace', 'AxisDirection', 'BlockFace.AxisDirection'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 79).
returns('BlockFace', 'DOWN', 'BlockFace').
source(returns('BlockFace', 'DOWN', 'BlockFace'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 16).
returns('BlockFace', 'EAST', 'BlockFace').
source(returns('BlockFace', 'EAST', 'BlockFace'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 21).
returns('BlockFace', 'NORTH', 'BlockFace').
source(returns('BlockFace', 'NORTH', 'BlockFace'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 18).
returns('BlockFace', 'Plane', 'BlockFace.Plane').
source(returns('BlockFace', 'Plane', 'BlockFace.Plane'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 65).
returns('BlockFace', 'SOUTH', 'BlockFace').
source(returns('BlockFace', 'SOUTH', 'BlockFace'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 19).
returns('BlockFace', 'UP', 'BlockFace').
source(returns('BlockFace', 'UP', 'BlockFace'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 17).
returns('BlockFace', 'WEST', 'BlockFace').
source(returns('BlockFace', 'WEST', 'BlockFace'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 20).
returns('BlockFace', axis, 'BlockFace.Axis').
source(returns('BlockFace', axis, 'BlockFace.Axis'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 12).
returns('BlockFace', axisDirection, 'BlockFace.AxisDirection').
source(returns('BlockFace', axisDirection, 'BlockFace.AxisDirection'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 11).
returns('BlockFace', directionVec, 'Vec3i').
source(returns('BlockFace', directionVec, 'Vec3i'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 13).
returns('BlockFace', getAxis, 'BlockFace.Axis').
source(returns('BlockFace', getAxis, 'BlockFace.Axis'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 12).
returns('BlockFace', getAxisDirection, 'BlockFace.AxisDirection').
source(returns('BlockFace', getAxisDirection, 'BlockFace.AxisDirection'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 11).
returns('BlockFace', getDirectionVec, 'Vec3i').
source(returns('BlockFace', getDirectionVec, 'Vec3i'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 13).
returns('BlockFace', rotateAround, 'BlockFace').
source(returns('BlockFace', rotateAround, 'BlockFace'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 31).
returns('BlockFace', valueOf, 'BlockFace').
source(returns('BlockFace', valueOf, 'BlockFace'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 9).

% --- BlockFace.Axis (enum com.chattriggers.ctjs.api.world.block.BlockFace.Axis) ---
extends('BlockFace.Axis', 'CTWrapper').
source(extends('BlockFace.Axis', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 95).
method('BlockFace.Axis', 'Companion', 0, 0).
source(method('BlockFace.Axis', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 111).
method('BlockFace.Axis', 'X', 0, 0).
source(method('BlockFace.Axis', 'X', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 99).
method('BlockFace.Axis', 'Y', 0, 0).
source(method('BlockFace.Axis', 'Y', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 100).
method('BlockFace.Axis', 'Z', 0, 0).
source(method('BlockFace.Axis', 'Z', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 101).
method('BlockFace.Axis', entries, 0, 0).
source(method('BlockFace.Axis', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 95).
method('BlockFace.Axis', fromMC, 1, 1).
source(method('BlockFace.Axis', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 113).
method('BlockFace.Axis', getEntries, 0, 0).
source(method('BlockFace.Axis', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 95).
method('BlockFace.Axis', getMcValue, 0, 0).
source(method('BlockFace.Axis', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 97).
method('BlockFace.Axis', getPlane, 0, 0).
source(method('BlockFace.Axis', getPlane, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 96).
method('BlockFace.Axis', getSerializedName, 0, 0).
source(method('BlockFace.Axis', getSerializedName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 109).
method('BlockFace.Axis', horizontal, 0, 0).
source(method('BlockFace.Axis', horizontal, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 103).
method('BlockFace.Axis', isHorizontal, 0, 0).
source(method('BlockFace.Axis', isHorizontal, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 103).
method('BlockFace.Axis', isVertical, 0, 0).
source(method('BlockFace.Axis', isVertical, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 105).
method('BlockFace.Axis', mcValue, 0, 0).
source(method('BlockFace.Axis', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 97).
method('BlockFace.Axis', plane, 0, 0).
source(method('BlockFace.Axis', plane, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 96).
method('BlockFace.Axis', serializedName, 0, 0).
source(method('BlockFace.Axis', serializedName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 109).
method('BlockFace.Axis', test, 1, 1).
source(method('BlockFace.Axis', test, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 107).
method('BlockFace.Axis', valueOf, 1, 1).
source(method('BlockFace.Axis', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 95).
method('BlockFace.Axis', values, 0, 0).
source(method('BlockFace.Axis', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 95).
method('BlockFace.Axis', vertical, 0, 0).
source(method('BlockFace.Axis', vertical, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 105).
returns('BlockFace.Axis', 'X', 'BlockFace.Axis').
source(returns('BlockFace.Axis', 'X', 'BlockFace.Axis'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 99).
returns('BlockFace.Axis', 'Y', 'BlockFace.Axis').
source(returns('BlockFace.Axis', 'Y', 'BlockFace.Axis'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 100).
returns('BlockFace.Axis', 'Z', 'BlockFace.Axis').
source(returns('BlockFace.Axis', 'Z', 'BlockFace.Axis'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 101).
returns('BlockFace.Axis', getPlane, 'BlockFace.Plane').
source(returns('BlockFace.Axis', getPlane, 'BlockFace.Plane'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 96).
returns('BlockFace.Axis', plane, 'BlockFace.Plane').
source(returns('BlockFace.Axis', plane, 'BlockFace.Plane'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 96).
returns('BlockFace.Axis', valueOf, 'BlockFace.Axis').
source(returns('BlockFace.Axis', valueOf, 'BlockFace.Axis'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 95).

% --- BlockFace.AxisDirection (enum com.chattriggers.ctjs.api.world.block.BlockFace.AxisDirection) ---
extends('BlockFace.AxisDirection', 'CTWrapper').
source(extends('BlockFace.AxisDirection', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 79).
method('BlockFace.AxisDirection', 'Companion', 0, 0).
source(method('BlockFace.AxisDirection', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 86).
method('BlockFace.AxisDirection', 'NEGATIVE', 0, 0).
source(method('BlockFace.AxisDirection', 'NEGATIVE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 84).
method('BlockFace.AxisDirection', 'POSITIVE', 0, 0).
source(method('BlockFace.AxisDirection', 'POSITIVE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 83).
method('BlockFace.AxisDirection', entries, 0, 0).
source(method('BlockFace.AxisDirection', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 79).
method('BlockFace.AxisDirection', fromMC, 1, 1).
source(method('BlockFace.AxisDirection', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 88).
method('BlockFace.AxisDirection', getEntries, 0, 0).
source(method('BlockFace.AxisDirection', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 79).
method('BlockFace.AxisDirection', getMcValue, 0, 0).
source(method('BlockFace.AxisDirection', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 81).
method('BlockFace.AxisDirection', getOffset, 0, 0).
source(method('BlockFace.AxisDirection', getOffset, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 80).
method('BlockFace.AxisDirection', mcValue, 0, 0).
source(method('BlockFace.AxisDirection', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 81).
method('BlockFace.AxisDirection', offset, 0, 0).
source(method('BlockFace.AxisDirection', offset, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 80).
method('BlockFace.AxisDirection', valueOf, 1, 1).
source(method('BlockFace.AxisDirection', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 79).
method('BlockFace.AxisDirection', values, 0, 0).
source(method('BlockFace.AxisDirection', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 79).
returns('BlockFace.AxisDirection', 'NEGATIVE', 'BlockFace.AxisDirection').
source(returns('BlockFace.AxisDirection', 'NEGATIVE', 'BlockFace.AxisDirection'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 84).
returns('BlockFace.AxisDirection', 'POSITIVE', 'BlockFace.AxisDirection').
source(returns('BlockFace.AxisDirection', 'POSITIVE', 'BlockFace.AxisDirection'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 83).
returns('BlockFace.AxisDirection', valueOf, 'BlockFace.AxisDirection').
source(returns('BlockFace.AxisDirection', valueOf, 'BlockFace.AxisDirection'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 79).

% --- BlockFace.Plane (enum com.chattriggers.ctjs.api.world.block.BlockFace.Plane) ---
method('BlockFace.Plane', 'HORIZONTAL', 0, 0).
source(method('BlockFace.Plane', 'HORIZONTAL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 66).
method('BlockFace.Plane', 'VERTICAL', 0, 0).
source(method('BlockFace.Plane', 'VERTICAL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 67).
method('BlockFace.Plane', entries, 0, 0).
source(method('BlockFace.Plane', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 65).
method('BlockFace.Plane', facings, 0, 0).
source(method('BlockFace.Plane', facings, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 71).
method('BlockFace.Plane', getEntries, 0, 0).
source(method('BlockFace.Plane', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 65).
method('BlockFace.Plane', iterator, 0, 0).
source(method('BlockFace.Plane', iterator, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 76).
method('BlockFace.Plane', test, 1, 1).
source(method('BlockFace.Plane', test, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 69).
method('BlockFace.Plane', valueOf, 1, 1).
source(method('BlockFace.Plane', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 65).
method('BlockFace.Plane', values, 0, 0).
source(method('BlockFace.Plane', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 65).
returns('BlockFace.Plane', 'HORIZONTAL', 'BlockFace.Plane').
source(returns('BlockFace.Plane', 'HORIZONTAL', 'BlockFace.Plane'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 66).
returns('BlockFace.Plane', 'VERTICAL', 'BlockFace.Plane').
source(returns('BlockFace.Plane', 'VERTICAL', 'BlockFace.Plane'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 67).
returns('BlockFace.Plane', valueOf, 'BlockFace.Plane').
source(returns('BlockFace.Plane', valueOf, 'BlockFace.Plane'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockFace.kt', 65).

% --- BlockPos (class com.chattriggers.ctjs.api.world.block.BlockPos) ---
extends('BlockPos', 'Vec3i').
source(extends('BlockPos', 'Vec3i'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 11).
extends('BlockPos', 'CTWrapper').
source(extends('BlockPos', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 11).
method('BlockPos', crossProduct, 1, 1).
source(method('BlockPos', crossProduct, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 32).
method('BlockPos', distanceTo, 1, 1).
source(method('BlockPos', distanceTo, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 63).
method('BlockPos', down, 0, 1).
source(method('BlockPos', down, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 44).
method('BlockPos', east, 0, 1).
source(method('BlockPos', east, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 53).
method('BlockPos', getMcValue, 0, 0).
source(method('BlockPos', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 12).
method('BlockPos', mcValue, 0, 0).
source(method('BlockPos', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 12).
method('BlockPos', minus, 1, 1).
source(method('BlockPos', minus, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 38).
method('BlockPos', north, 0, 1).
source(method('BlockPos', north, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 47).
method('BlockPos', offset, 1, 2).
source(method('BlockPos', offset, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 59).
method('BlockPos', plus, 1, 1).
source(method('BlockPos', plus, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 36).
method('BlockPos', scaled, 1, 3).
source(method('BlockPos', scaled, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 28).
method('BlockPos', south, 0, 1).
source(method('BlockPos', south, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 50).
method('BlockPos', toVec3d, 0, 0).
source(method('BlockPos', toVec3d, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 70).
method('BlockPos', translated, 3, 3).
source(method('BlockPos', translated, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 26).
method('BlockPos', unaryMinus, 0, 0).
source(method('BlockPos', unaryMinus, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 34).
method('BlockPos', up, 0, 1).
source(method('BlockPos', up, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 41).
method('BlockPos', west, 0, 1).
source(method('BlockPos', west, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 56).
returns('BlockPos', crossProduct, 'BlockPos').
source(returns('BlockPos', crossProduct, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 32).
returns('BlockPos', down, 'BlockPos').
source(returns('BlockPos', down, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 44).
returns('BlockPos', east, 'BlockPos').
source(returns('BlockPos', east, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 53).
returns('BlockPos', minus, 'BlockPos').
source(returns('BlockPos', minus, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 38).
returns('BlockPos', north, 'BlockPos').
source(returns('BlockPos', north, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 47).
returns('BlockPos', offset, 'BlockPos').
source(returns('BlockPos', offset, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 59).
returns('BlockPos', plus, 'BlockPos').
source(returns('BlockPos', plus, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 36).
returns('BlockPos', scaled, 'BlockPos').
source(returns('BlockPos', scaled, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 28).
returns('BlockPos', south, 'BlockPos').
source(returns('BlockPos', south, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 50).
returns('BlockPos', translated, 'BlockPos').
source(returns('BlockPos', translated, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 26).
returns('BlockPos', unaryMinus, 'BlockPos').
source(returns('BlockPos', unaryMinus, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 34).
returns('BlockPos', up, 'BlockPos').
source(returns('BlockPos', up, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 41).
returns('BlockPos', west, 'BlockPos').
source(returns('BlockPos', west, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 56).
complete_owner('BlockPos').
source(complete_owner('BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockPos.kt', 11).

% --- BlockType (class com.chattriggers.ctjs.api.world.block.BlockType) ---
extends('BlockType', 'CTWrapper').
source(extends('BlockType', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 18).
method('BlockType', 'ID', 0, 0).
source(method('BlockType', 'ID', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 36).
method('BlockType', canProvidePower, 0, 0).
source(method('BlockType', canProvidePower, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 66).
method('BlockType', defaultState, 0, 0).
source(method('BlockType', defaultState, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 64).
method('BlockType', getDefaultState, 0, 0).
source(method('BlockType', getDefaultState, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 64).
method('BlockType', getID, 0, 0).
source(method('BlockType', getID, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 36).
method('BlockType', getLightValue, 0, 0).
source(method('BlockType', getLightValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 62).
method('BlockType', getMcValue, 0, 0).
source(method('BlockType', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 18).
method('BlockType', getName, 0, 0).
source(method('BlockType', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 60).
method('BlockType', getRegistryName, 0, 0).
source(method('BlockType', getRegistryName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 44).
method('BlockType', getTranslationKey, 0, 0).
source(method('BlockType', getTranslationKey, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 52).
method('BlockType', isTranslucent, 0, 0).
source(method('BlockType', isTranslucent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 68).
method('BlockType', lightValue, 0, 0).
source(method('BlockType', lightValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 62).
method('BlockType', mcValue, 0, 0).
source(method('BlockType', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 18).
method('BlockType', name, 0, 0).
source(method('BlockType', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 60).
method('BlockType', registryName, 0, 0).
source(method('BlockType', registryName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 44).
method('BlockType', toString, 0, 0).
source(method('BlockType', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 70).
method('BlockType', translationKey, 0, 0).
source(method('BlockType', translationKey, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 52).
method('BlockType', translucent, 0, 0).
source(method('BlockType', translucent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 68).
method('BlockType', withBlockPos, 1, 1).
source(method('BlockType', withBlockPos, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 34).
returns('BlockType', withBlockPos, 'Block').
source(returns('BlockType', withBlockPos, 'Block'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 34).
complete_owner('BlockType').
source(complete_owner('BlockType'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/block/BlockType.kt', 18).

% --- Book (class com.chattriggers.ctjs.api.render.Book) ---
method('Book', addPage, 1, 1).
source(method('Book', addPage, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Book.kt', 19).
method('Book', currentPage, 0, 0).
source(method('Book', currentPage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Book.kt', 82).
method('Book', display, 0, 1).
source(method('Book', display, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Book.kt', 70).
method('Book', getCurrentPage, 0, 0).
source(method('Book', getCurrentPage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Book.kt', 82).
method('Book', insertPage, 2, 2).
source(method('Book', insertPage, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Book.kt', 40).
method('Book', isOpen, 0, 0).
source(method('Book', isOpen, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Book.kt', 78).
method('Book', open, 0, 0).
source(method('Book', open, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Book.kt', 78).
method('Book', setPage, 2, 2).
source(method('Book', setPage, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Book.kt', 58).
returns('Book', addPage, 'Book').
source(returns('Book', addPage, 'Book'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Book.kt', 19).
complete_owner('Book').
source(complete_owner('Book'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Book.kt', 9).

% --- BossBars (object com.chattriggers.ctjs.api.world.BossBars) ---
method('BossBars', 'BossBar', 0, 0).
source(method('BossBars', 'BossBar', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 116).
method('BossBars', 'Color', 0, 0).
source(method('BossBars', 'Color', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 239).
method('BossBars', 'INSTANCE', 0, 0).
source(method('BossBars', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 16).
method('BossBars', 'Style', 0, 0).
source(method('BossBars', 'Style', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).
method('BossBars', addBossBar, 1, 1).
source(method('BossBars', addBossBar, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 59).
method('BossBars', bossBars, 0, 0).
source(method('BossBars', bossBars, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 26).
method('BossBars', clearBossBars, 0, 0).
source(method('BossBars', clearBossBars, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 90).
method('BossBars', getBossBars, 0, 0).
source(method('BossBars', getBossBars, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 26).
method('BossBars', getBossBarsByName, 1, 1).
source(method('BossBars', getBossBarsByName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 37).
method('BossBars', removeBossBar, 1, 1).
source(method('BossBars', removeBossBar, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 112).
method('BossBars', removeBossBarsByName, 1, 1).
source(method('BossBars', removeBossBarsByName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 100).
method('BossBars', toMC, 0, 0).
source(method('BossBars', toMC, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 18).
returns('BossBars', 'BossBar', 'BossBars.BossBar').
source(returns('BossBars', 'BossBar', 'BossBars.BossBar'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 116).
returns('BossBars', 'Color', 'BossBars.Color').
source(returns('BossBars', 'Color', 'BossBars.Color'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 239).
returns('BossBars', 'INSTANCE', 'BossBars').
source(returns('BossBars', 'INSTANCE', 'BossBars'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 16).
returns('BossBars', 'Style', 'BossBars.Style').
source(returns('BossBars', 'Style', 'BossBars.Style'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).
returns('BossBars', addBossBar, 'BossBars.BossBar').
source(returns('BossBars', addBossBar, 'BossBars.BossBar'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 59).
complete_owner('BossBars').
source(complete_owner('BossBars'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 16).

% --- BossBars.BossBar (class com.chattriggers.ctjs.api.world.BossBars.BossBar) ---
extends('BossBars.BossBar', 'CTWrapper').
source(extends('BossBars.BossBar', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 116).
method('BossBars.BossBar', 'UUID', 0, 0).
source(method('BossBars.BossBar', 'UUID', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 122).
method('BossBars.BossBar', color, 0, 0).
source(method('BossBars.BossBar', color, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 163).
method('BossBars.BossBar', getColor, 0, 0).
source(method('BossBars.BossBar', getColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 163).
method('BossBars.BossBar', getMcValue, 0, 0).
source(method('BossBars.BossBar', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 116).
method('BossBars.BossBar', getName, 0, 0).
source(method('BossBars.BossBar', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 131).
method('BossBars.BossBar', getPercent, 0, 0).
source(method('BossBars.BossBar', getPercent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 149).
method('BossBars.BossBar', getStyle, 0, 0).
source(method('BossBars.BossBar', getStyle, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 177).
method('BossBars.BossBar', getUUID, 0, 0).
source(method('BossBars.BossBar', getUUID, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 122).
method('BossBars.BossBar', hasDragonMusic, 0, 0).
source(method('BossBars.BossBar', hasDragonMusic, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 207).
method('BossBars.BossBar', mcValue, 0, 0).
source(method('BossBars.BossBar', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 116).
method('BossBars.BossBar', name, 0, 0).
source(method('BossBars.BossBar', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 131).
method('BossBars.BossBar', percent, 0, 0).
source(method('BossBars.BossBar', percent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 149).
method('BossBars.BossBar', setColor, 1, 1).
source(method('BossBars.BossBar', setColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 170).
method('BossBars.BossBar', setHasDragonMusic, 1, 1).
source(method('BossBars.BossBar', setHasDragonMusic, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 214).
method('BossBars.BossBar', setName, 1, 1).
source(method('BossBars.BossBar', setName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 140).
method('BossBars.BossBar', setPercent, 1, 1).
source(method('BossBars.BossBar', setPercent, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 156).
method('BossBars.BossBar', setShouldDarkenSky, 1, 1).
source(method('BossBars.BossBar', setShouldDarkenSky, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 199).
method('BossBars.BossBar', setShouldThickenFog, 1, 1).
source(method('BossBars.BossBar', setShouldThickenFog, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 228).
method('BossBars.BossBar', setStyle, 1, 1).
source(method('BossBars.BossBar', setStyle, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 185).
method('BossBars.BossBar', shouldDarkenSky, 0, 0).
source(method('BossBars.BossBar', shouldDarkenSky, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 192).
method('BossBars.BossBar', shouldThickenFog, 0, 0).
source(method('BossBars.BossBar', shouldThickenFog, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 221).
method('BossBars.BossBar', style, 0, 0).
source(method('BossBars.BossBar', style, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 177).
method('BossBars.BossBar', toString, 0, 0).
source(method('BossBars.BossBar', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 232).
returns('BossBars.BossBar', color, 'BossBars.Color').
source(returns('BossBars.BossBar', color, 'BossBars.Color'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 163).
returns('BossBars.BossBar', getColor, 'BossBars.Color').
source(returns('BossBars.BossBar', getColor, 'BossBars.Color'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 163).
returns('BossBars.BossBar', getStyle, 'BossBars.Style').
source(returns('BossBars.BossBar', getStyle, 'BossBars.Style'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 177).
returns('BossBars.BossBar', setColor, 'BossBars.BossBar').
source(returns('BossBars.BossBar', setColor, 'BossBars.BossBar'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 170).
returns('BossBars.BossBar', setHasDragonMusic, 'BossBars.BossBar').
source(returns('BossBars.BossBar', setHasDragonMusic, 'BossBars.BossBar'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 214).
returns('BossBars.BossBar', setName, 'BossBars.BossBar').
source(returns('BossBars.BossBar', setName, 'BossBars.BossBar'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 140).
returns('BossBars.BossBar', setPercent, 'BossBars.BossBar').
source(returns('BossBars.BossBar', setPercent, 'BossBars.BossBar'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 156).
returns('BossBars.BossBar', setShouldDarkenSky, 'BossBars.BossBar').
source(returns('BossBars.BossBar', setShouldDarkenSky, 'BossBars.BossBar'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 199).
returns('BossBars.BossBar', setShouldThickenFog, 'BossBars.BossBar').
source(returns('BossBars.BossBar', setShouldThickenFog, 'BossBars.BossBar'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 228).
returns('BossBars.BossBar', setStyle, 'BossBars.BossBar').
source(returns('BossBars.BossBar', setStyle, 'BossBars.BossBar'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 185).
returns('BossBars.BossBar', style, 'BossBars.Style').
source(returns('BossBars.BossBar', style, 'BossBars.Style'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 177).
complete_owner('BossBars.BossBar').
source(complete_owner('BossBars.BossBar'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 116).

% --- BossBars.Color (enum com.chattriggers.ctjs.api.world.BossBars.Color) ---
extends('BossBars.Color', 'CTWrapper').
source(extends('BossBars.Color', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 239).
method('BossBars.Color', 'BLUE', 0, 0).
source(method('BossBars.Color', 'BLUE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 241).
method('BossBars.Color', 'Companion', 0, 0).
source(method('BossBars.Color', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 248).
method('BossBars.Color', 'GREEN', 0, 0).
source(method('BossBars.Color', 'GREEN', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 243).
method('BossBars.Color', 'PINK', 0, 0).
source(method('BossBars.Color', 'PINK', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 240).
method('BossBars.Color', 'PURPLE', 0, 0).
source(method('BossBars.Color', 'PURPLE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 245).
method('BossBars.Color', 'RED', 0, 0).
source(method('BossBars.Color', 'RED', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 242).
method('BossBars.Color', 'WHITE', 0, 0).
source(method('BossBars.Color', 'WHITE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 246).
method('BossBars.Color', 'YELLOW', 0, 0).
source(method('BossBars.Color', 'YELLOW', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 244).
method('BossBars.Color', entries, 0, 0).
source(method('BossBars.Color', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 239).
method('BossBars.Color', from, 1, 1).
source(method('BossBars.Color', from, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 253).
method('BossBars.Color', fromMC, 1, 1).
source(method('BossBars.Color', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 250).
method('BossBars.Color', getEntries, 0, 0).
source(method('BossBars.Color', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 239).
method('BossBars.Color', getMcValue, 0, 0).
source(method('BossBars.Color', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 239).
method('BossBars.Color', mcValue, 0, 0).
source(method('BossBars.Color', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 239).
method('BossBars.Color', valueOf, 1, 1).
source(method('BossBars.Color', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 239).
method('BossBars.Color', values, 0, 0).
source(method('BossBars.Color', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 239).
returns('BossBars.Color', 'BLUE', 'BossBars.Color').
source(returns('BossBars.Color', 'BLUE', 'BossBars.Color'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 241).
returns('BossBars.Color', 'GREEN', 'BossBars.Color').
source(returns('BossBars.Color', 'GREEN', 'BossBars.Color'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 243).
returns('BossBars.Color', 'PINK', 'BossBars.Color').
source(returns('BossBars.Color', 'PINK', 'BossBars.Color'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 240).
returns('BossBars.Color', 'PURPLE', 'BossBars.Color').
source(returns('BossBars.Color', 'PURPLE', 'BossBars.Color'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 245).
returns('BossBars.Color', 'RED', 'BossBars.Color').
source(returns('BossBars.Color', 'RED', 'BossBars.Color'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 242).
returns('BossBars.Color', 'WHITE', 'BossBars.Color').
source(returns('BossBars.Color', 'WHITE', 'BossBars.Color'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 246).
returns('BossBars.Color', 'YELLOW', 'BossBars.Color').
source(returns('BossBars.Color', 'YELLOW', 'BossBars.Color'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 244).
returns('BossBars.Color', valueOf, 'BossBars.Color').
source(returns('BossBars.Color', valueOf, 'BossBars.Color'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 239).

% --- BossBars.Style (enum com.chattriggers.ctjs.api.world.BossBars.Style) ---
extends('BossBars.Style', 'CTWrapper').
source(extends('BossBars.Style', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).
method('BossBars.Style', 'Companion', 0, 0).
source(method('BossBars.Style', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 269).
method('BossBars.Style', 'ONE', 0, 0).
source(method('BossBars.Style', 'ONE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 263).
method('BossBars.Style', 'SIX', 0, 0).
source(method('BossBars.Style', 'SIX', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 264).
method('BossBars.Style', 'TEN', 0, 0).
source(method('BossBars.Style', 'TEN', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 265).
method('BossBars.Style', 'TWELVE', 0, 0).
source(method('BossBars.Style', 'TWELVE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 266).
method('BossBars.Style', 'TWENTY', 0, 0).
source(method('BossBars.Style', 'TWENTY', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 267).
method('BossBars.Style', entries, 0, 0).
source(method('BossBars.Style', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).
method('BossBars.Style', from, 1, 1).
source(method('BossBars.Style', from, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 274).
method('BossBars.Style', fromMC, 1, 1).
source(method('BossBars.Style', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 271).
method('BossBars.Style', getEntries, 0, 0).
source(method('BossBars.Style', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).
method('BossBars.Style', getMcValue, 0, 0).
source(method('BossBars.Style', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).
method('BossBars.Style', getSections, 0, 0).
source(method('BossBars.Style', getSections, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).
method('BossBars.Style', mcValue, 0, 0).
source(method('BossBars.Style', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).
method('BossBars.Style', sections, 0, 0).
source(method('BossBars.Style', sections, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).
method('BossBars.Style', valueOf, 1, 1).
source(method('BossBars.Style', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).
method('BossBars.Style', values, 0, 0).
source(method('BossBars.Style', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).
returns('BossBars.Style', 'ONE', 'BossBars.Style').
source(returns('BossBars.Style', 'ONE', 'BossBars.Style'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 263).
returns('BossBars.Style', 'SIX', 'BossBars.Style').
source(returns('BossBars.Style', 'SIX', 'BossBars.Style'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 264).
returns('BossBars.Style', 'TEN', 'BossBars.Style').
source(returns('BossBars.Style', 'TEN', 'BossBars.Style'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 265).
returns('BossBars.Style', 'TWELVE', 'BossBars.Style').
source(returns('BossBars.Style', 'TWELVE', 'BossBars.Style'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 266).
returns('BossBars.Style', 'TWENTY', 'BossBars.Style').
source(returns('BossBars.Style', 'TWENTY', 'BossBars.Style'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 267).
returns('BossBars.Style', valueOf, 'BossBars.Style').
source(returns('BossBars.Style', valueOf, 'BossBars.Style'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/BossBars.kt', 262).

% --- CancellableEvent (class com.chattriggers.ctjs.api.triggers.CancellableEvent) ---
method('CancellableEvent', cancelable, 0, 0).
source(method('CancellableEvent', cancelable, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CancellableEvent.kt', 16).
method('CancellableEvent', canceled, 0, 0).
source(method('CancellableEvent', canceled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CancellableEvent.kt', 20).
method('CancellableEvent', cancellable, 0, 0).
source(method('CancellableEvent', cancellable, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CancellableEvent.kt', 17).
method('CancellableEvent', cancelled, 0, 0).
source(method('CancellableEvent', cancelled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CancellableEvent.kt', 19).
method('CancellableEvent', isCancelable, 0, 0).
source(method('CancellableEvent', isCancelable, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CancellableEvent.kt', 16).
method('CancellableEvent', isCanceled, 0, 0).
source(method('CancellableEvent', isCanceled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CancellableEvent.kt', 20).
method('CancellableEvent', isCancellable, 0, 0).
source(method('CancellableEvent', isCancellable, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CancellableEvent.kt', 17).
method('CancellableEvent', isCancelled, 0, 0).
source(method('CancellableEvent', isCancelled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CancellableEvent.kt', 19).
method('CancellableEvent', setCanceled, 0, 1).
source(method('CancellableEvent', setCanceled, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CancellableEvent.kt', 7).
method('CancellableEvent', setCancelled, 0, 1).
source(method('CancellableEvent', setCancelled, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CancellableEvent.kt', 12).
complete_owner('CancellableEvent').
source(complete_owner('CancellableEvent'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CancellableEvent.kt', 3).

% --- ChatLib (object com.chattriggers.ctjs.api.message.ChatLib) ---
method('ChatLib', 'INSTANCE', 0, 0).
source(method('ChatLib', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 20).
method('ChatLib', actionBar, 1, 1).
source(method('ChatLib', actionBar, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 46).
method('ChatLib', addColor, 1, 1).
source(method('ChatLib', addColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 77).
method('ChatLib', addToSentMessageHistory, 1, 2).
source(method('ChatLib', addToSentMessageHistory, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 400).
method('ChatLib', chat, 1, 1).
source(method('ChatLib', chat, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 31).
method('ChatLib', chatBreak, 0, 0).
source(method('ChatLib', chatBreak, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 126).
method('ChatLib', chatLines, 0, 0).
source(method('ChatLib', chatLines, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 386).
method('ChatLib', chatWidth, 0, 0).
source(method('ChatLib', chatWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 138).
method('ChatLib', clearChat, 0, 0).
source(method('ChatLib', clearChat, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 111).
method('ChatLib', command, 1, 2).
source(method('ChatLib', command, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 98).
method('ChatLib', copyToClipboard, 1, 1).
source(method('ChatLib', copyToClipboard, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 194).
method('ChatLib', deleteChat, 1, 1).
source(method('ChatLib', deleteChat, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 304).
method('ChatLib', editChat, 1, inf).
source(method('ChatLib', editChat, 1, inf), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 206).
method('ChatLib', getCenteredText, 1, 1).
source(method('ChatLib', getCenteredText, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 171).
method('ChatLib', getChatBreak, 0, 1).
source(method('ChatLib', getChatBreak, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 126).
method('ChatLib', getChatLines, 0, 0).
source(method('ChatLib', getChatLines, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 386).
method('ChatLib', getChatWidth, 0, 0).
source(method('ChatLib', getChatWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 138).
method('ChatLib', removeFormatting, 1, 1).
source(method('ChatLib', removeFormatting, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 149).
method('ChatLib', replaceFormatting, 1, 1).
source(method('ChatLib', replaceFormatting, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 160).
method('ChatLib', say, 1, 1).
source(method('ChatLib', say, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 88).
method('ChatLib', simulateChat, 1, 1).
source(method('ChatLib', simulateChat, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 61).
returns('ChatLib', 'INSTANCE', 'ChatLib').
source(returns('ChatLib', 'INSTANCE', 'ChatLib'), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 20).
complete_owner('ChatLib').
source(complete_owner('ChatLib'), 'src/main/kotlin/com/chattriggers/ctjs/api/message/ChatLib.kt', 20).

% --- ChatTrigger (class com.chattriggers.ctjs.api.triggers.ChatTrigger) ---
extends('ChatTrigger', 'Trigger').
source(extends('ChatTrigger', 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 6).
method('ChatTrigger', 'Event', 0, 0).
source(method('ChatTrigger', 'Event', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 261).
method('ChatTrigger', addParameter, 1, 1).
source(method('ChatTrigger', addParameter, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 105).
method('ChatTrigger', addParameters, 0, inf).
source(method('ChatTrigger', addParameters, 0, inf), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 114).
method('ChatTrigger', setCaseInsensitive, 0, 0).
source(method('ChatTrigger', setCaseInsensitive, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 165).
method('ChatTrigger', setChatCriteria, 1, 1).
source(method('ChatTrigger', setChatCriteria, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 31).
method('ChatTrigger', setContains, 0, 0).
source(method('ChatTrigger', setContains, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 130).
method('ChatTrigger', setCriteria, 1, 1).
source(method('ChatTrigger', setCriteria, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 76).
method('ChatTrigger', setEnd, 0, 0).
source(method('ChatTrigger', setEnd, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 138).
method('ChatTrigger', setExact, 0, 0).
source(method('ChatTrigger', setExact, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 157).
method('ChatTrigger', setFormatted, 0, 1).
source(method('ChatTrigger', setFormatted, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 148).
method('ChatTrigger', setParameter, 1, 1).
source(method('ChatTrigger', setParameter, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 84).
method('ChatTrigger', setParameters, 0, inf).
source(method('ChatTrigger', setParameters, 0, inf), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 95).
method('ChatTrigger', setStart, 0, 0).
source(method('ChatTrigger', setStart, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 122).
method('ChatTrigger', triggerIfCanceled, 1, 1).
source(method('ChatTrigger', triggerIfCanceled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 21).
returns('ChatTrigger', 'Event', 'ChatTrigger.Event').
source(returns('ChatTrigger', 'Event', 'ChatTrigger.Event'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 261).
returns('ChatTrigger', addParameter, 'ChatTrigger').
source(returns('ChatTrigger', addParameter, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 105).
returns('ChatTrigger', addParameters, 'ChatTrigger').
source(returns('ChatTrigger', addParameters, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 114).
returns('ChatTrigger', setCaseInsensitive, 'ChatTrigger').
source(returns('ChatTrigger', setCaseInsensitive, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 165).
returns('ChatTrigger', setChatCriteria, 'ChatTrigger').
source(returns('ChatTrigger', setChatCriteria, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 31).
returns('ChatTrigger', setContains, 'ChatTrigger').
source(returns('ChatTrigger', setContains, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 130).
returns('ChatTrigger', setCriteria, 'ChatTrigger').
source(returns('ChatTrigger', setCriteria, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 76).
returns('ChatTrigger', setEnd, 'ChatTrigger').
source(returns('ChatTrigger', setEnd, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 138).
returns('ChatTrigger', setExact, 'ChatTrigger').
source(returns('ChatTrigger', setExact, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 157).
returns('ChatTrigger', setParameter, 'ChatTrigger').
source(returns('ChatTrigger', setParameter, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 84).
returns('ChatTrigger', setParameters, 'ChatTrigger').
source(returns('ChatTrigger', setParameters, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 95).
returns('ChatTrigger', setStart, 'ChatTrigger').
source(returns('ChatTrigger', setStart, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 122).
returns('ChatTrigger', triggerIfCanceled, 'ChatTrigger').
source(returns('ChatTrigger', triggerIfCanceled, 'ChatTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 21).

% --- ChatTrigger.Event (class com.chattriggers.ctjs.api.triggers.ChatTrigger.Event) ---
extends('ChatTrigger.Event', 'CancellableEvent').
source(extends('ChatTrigger.Event', 'CancellableEvent'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 261).
method('ChatTrigger.Event', message, 0, 0).
source(method('ChatTrigger.Event', message, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 261).
returns('ChatTrigger.Event', message, 'TextComponent').
source(returns('ChatTrigger.Event', message, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 261).
complete_owner('ChatTrigger.Event').
source(complete_owner('ChatTrigger.Event'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ChatTrigger.kt', 261).

% --- ChatTriggers (class com.chattriggers.ctjs.CTJS) ---
method('ChatTriggers', 'Companion', 0, 0).
source(method('ChatTriggers', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/CTJS.kt', 61).
method('ChatTriggers', 'MODULES_FOLDER', 0, 0).
source(method('ChatTriggers', 'MODULES_FOLDER', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/CTJS.kt', 65).
method('ChatTriggers', 'MOD_ID', 0, 0).
source(method('ChatTriggers', 'MOD_ID', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/CTJS.kt', 62).
method('ChatTriggers', 'MOD_VERSION', 0, 0).
source(method('ChatTriggers', 'MOD_VERSION', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/CTJS.kt', 64).
method('ChatTriggers', 'WEBSITE_ROOT', 0, 0).
source(method('ChatTriggers', 'WEBSITE_ROOT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/CTJS.kt', 63).
method('ChatTriggers', isLoaded, 0, 0).
source(method('ChatTriggers', isLoaded, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/CTJS.kt', 71).
method('ChatTriggers', load, 1, 1).
source(method('ChatTriggers', load, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/CTJS.kt', 121).
method('ChatTriggers', loaded, 0, 0).
source(method('ChatTriggers', loaded, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/CTJS.kt', 71).
method('ChatTriggers', onInitializeClient, 0, 0).
source(method('ChatTriggers', onInitializeClient, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/CTJS.kt', 30).
method('ChatTriggers', unload, 1, 1).
source(method('ChatTriggers', unload, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/CTJS.kt', 92).

% --- Chunk (class com.chattriggers.ctjs.api.world.Chunk) ---
extends('Chunk', 'CTWrapper').
source(extends('Chunk', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 14).
method('Chunk', allBlockEntities, 0, 0).
source(method('Chunk', allBlockEntities, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 65).
method('Chunk', allEntities, 0, 0).
source(method('Chunk', allEntities, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 44).
method('Chunk', getAllBlockEntities, 0, 0).
source(method('Chunk', getAllBlockEntities, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 65).
method('Chunk', getAllBlockEntitiesOfType, 1, 1).
source(method('Chunk', getAllBlockEntitiesOfType, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 75).
method('Chunk', getAllEntities, 0, 0).
source(method('Chunk', getAllEntities, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 44).
method('Chunk', getAllEntitiesOfType, 1, 1).
source(method('Chunk', getAllEntitiesOfType, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 52).
method('Chunk', getMcValue, 0, 0).
source(method('Chunk', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 14).
method('Chunk', getMinBlockX, 0, 0).
source(method('Chunk', getMinBlockX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 30).
method('Chunk', getMinBlockZ, 0, 0).
source(method('Chunk', getMinBlockZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 37).
method('Chunk', getX, 0, 0).
source(method('Chunk', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 18).
method('Chunk', getZ, 0, 0).
source(method('Chunk', getZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 23).
method('Chunk', mcValue, 0, 0).
source(method('Chunk', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 14).
method('Chunk', minBlockX, 0, 0).
source(method('Chunk', minBlockX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 30).
method('Chunk', minBlockZ, 0, 0).
source(method('Chunk', minBlockZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 37).
method('Chunk', x, 0, 0).
source(method('Chunk', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 18).
method('Chunk', z, 0, 0).
source(method('Chunk', z, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 23).
complete_owner('Chunk').
source(complete_owner('Chunk'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Chunk.kt', 14).

% --- ClassFilterTrigger (class com.chattriggers.ctjs.api.triggers.ClassFilterTrigger) ---
extends('ClassFilterTrigger', 'Trigger').
source(extends('ClassFilterTrigger', 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ClassFilterTrigger.kt', 9).
method('ClassFilterTrigger', setFilteredClass, 1, 1).
source(method('ClassFilterTrigger', setFilteredClass, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ClassFilterTrigger.kt', 21).
method('ClassFilterTrigger', setFilteredClasses, 1, 1).
source(method('ClassFilterTrigger', setFilteredClasses, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ClassFilterTrigger.kt', 30).
returns('ClassFilterTrigger', setFilteredClass, 'ClassFilterTrigger').
source(returns('ClassFilterTrigger', setFilteredClass, 'ClassFilterTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ClassFilterTrigger.kt', 21).
returns('ClassFilterTrigger', setFilteredClasses, 'ClassFilterTrigger').
source(returns('ClassFilterTrigger', setFilteredClasses, 'ClassFilterTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ClassFilterTrigger.kt', 30).

% --- ClickAction (class com.chattriggers.ctjs.api.inventory.action.ClickAction) ---
extends('ClickAction', 'Action').
source(extends('ClickAction', 'Action'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 6).
method('ClickAction', 'ClickType', 0, 0).
source(method('ClickAction', 'ClickType', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 80).
method('ClickAction', clickType, 0, 0).
source(method('ClickAction', clickType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 12).
method('ClickAction', getClickType, 0, 0).
source(method('ClickAction', getClickType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 12).
method('ClickAction', getHoldingShift, 0, 0).
source(method('ClickAction', getHoldingShift, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 23).
method('ClickAction', getItemInHand, 0, 0).
source(method('ClickAction', getItemInHand, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 34).
method('ClickAction', getPickupAll, 0, 0).
source(method('ClickAction', getPickupAll, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 46).
method('ClickAction', holdingShift, 0, 0).
source(method('ClickAction', holdingShift, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 23).
method('ClickAction', itemInHand, 0, 0).
source(method('ClickAction', itemInHand, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 34).
method('ClickAction', pickupAll, 0, 0).
source(method('ClickAction', pickupAll, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 46).
method('ClickAction', setClickString, 1, 1).
source(method('ClickAction', setClickString, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 65).
method('ClickAction', setClickType, 1, 1).
source(method('ClickAction', setClickType, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 19).
method('ClickAction', setHoldingShift, 1, 1).
source(method('ClickAction', setHoldingShift, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 30).
method('ClickAction', setItemInHand, 1, 1).
source(method('ClickAction', setItemInHand, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 42).
method('ClickAction', setPickupAll, 1, 1).
source(method('ClickAction', setPickupAll, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 54).
returns('ClickAction', 'ClickType', 'ClickAction.ClickType').
source(returns('ClickAction', 'ClickType', 'ClickAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 80).
returns('ClickAction', clickType, 'ClickAction.ClickType').
source(returns('ClickAction', clickType, 'ClickAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 12).
returns('ClickAction', getClickType, 'ClickAction.ClickType').
source(returns('ClickAction', getClickType, 'ClickAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 12).
returns('ClickAction', setClickString, 'ClickAction').
source(returns('ClickAction', setClickString, 'ClickAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 65).
returns('ClickAction', setClickType, 'ClickAction').
source(returns('ClickAction', setClickType, 'ClickAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 19).
returns('ClickAction', setHoldingShift, 'ClickAction').
source(returns('ClickAction', setHoldingShift, 'ClickAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 30).
returns('ClickAction', setItemInHand, 'ClickAction').
source(returns('ClickAction', setItemInHand, 'ClickAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 42).
returns('ClickAction', setPickupAll, 'ClickAction').
source(returns('ClickAction', setPickupAll, 'ClickAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 54).
complete_owner('ClickAction').
source(complete_owner('ClickAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 6).

% --- ClickAction.ClickType (enum com.chattriggers.ctjs.api.inventory.action.ClickAction.ClickType) ---
method('ClickAction.ClickType', 'LEFT', 0, 0).
source(method('ClickAction.ClickType', 'LEFT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 81).
method('ClickAction.ClickType', 'MIDDLE', 0, 0).
source(method('ClickAction.ClickType', 'MIDDLE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 81).
method('ClickAction.ClickType', 'RIGHT', 0, 0).
source(method('ClickAction.ClickType', 'RIGHT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 81).
method('ClickAction.ClickType', button, 0, 0).
source(method('ClickAction.ClickType', button, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 80).
method('ClickAction.ClickType', entries, 0, 0).
source(method('ClickAction.ClickType', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 80).
method('ClickAction.ClickType', getButton, 0, 0).
source(method('ClickAction.ClickType', getButton, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 80).
method('ClickAction.ClickType', getEntries, 0, 0).
source(method('ClickAction.ClickType', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 80).
method('ClickAction.ClickType', valueOf, 1, 1).
source(method('ClickAction.ClickType', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 80).
method('ClickAction.ClickType', values, 0, 0).
source(method('ClickAction.ClickType', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 80).
returns('ClickAction.ClickType', 'LEFT', 'ClickAction.ClickType').
source(returns('ClickAction.ClickType', 'LEFT', 'ClickAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 81).
returns('ClickAction.ClickType', 'MIDDLE', 'ClickAction.ClickType').
source(returns('ClickAction.ClickType', 'MIDDLE', 'ClickAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 81).
returns('ClickAction.ClickType', 'RIGHT', 'ClickAction.ClickType').
source(returns('ClickAction.ClickType', 'RIGHT', 'ClickAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 81).
returns('ClickAction.ClickType', valueOf, 'ClickAction.ClickType').
source(returns('ClickAction.ClickType', valueOf, 'ClickAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/ClickAction.kt', 80).

% --- Client (object com.chattriggers.ctjs.api.client.Client) ---
method('Client', 'CameraWrapper', 0, 0).
source(method('Client', 'CameraWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 329).
method('Client', 'CurrentGuiWrapper', 0, 0).
source(method('Client', 'CurrentGuiWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 288).
method('Client', 'FPS', 0, 0).
source(method('Client', 'FPS', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 145).
method('Client', 'INSTANCE', 0, 0).
source(method('Client', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 31).
method('Client', altDown, 0, 0).
source(method('Client', altDown, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 142).
method('Client', camera, 0, 0).
source(method('Client', camera, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 38).
method('Client', chatGui, 0, 0).
source(method('Client', chatGui, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 115).
method('Client', connect, 1, 2).
source(method('Client', connect, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 96).
method('Client', connection, 0, 0).
source(method('Client', connection, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 57).
method('Client', controlDown, 0, 0).
source(method('Client', controlDown, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 136).
method('Client', copy, 0, 1).
source(method('Client', copy, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 232).
method('Client', currentChatMessage, 0, 0).
source(method('Client', currentChatMessage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 180).
method('Client', currentGui, 0, 0).
source(method('Client', currentGui, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 35).
method('Client', disconnect, 0, 0).
source(method('Client', disconnect, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 76).
method('Client', freeMemory, 0, 0).
source(method('Client', freeMemory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 157).
method('Client', getChatGui, 0, 0).
source(method('Client', getChatGui, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 115).
method('Client', getConnection, 0, 0).
source(method('Client', getConnection, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 57).
method('Client', getCurrentChatMessage, 0, 0).
source(method('Client', getCurrentChatMessage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 180).
method('Client', getFPS, 0, 0).
source(method('Client', getFPS, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 145).
method('Client', getFreeMemory, 0, 0).
source(method('Client', getFreeMemory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 157).
method('Client', getKeyBindFromDescription, 1, 1).
source(method('Client', getKeyBindFromDescription, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 280).
method('Client', getKeyBindFromKey, 1, 3).
source(method('Client', getKeyBindFromKey, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 250).
method('Client', getMaxMemory, 0, 0).
source(method('Client', getMaxMemory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 151).
method('Client', getMemoryUsage, 0, 0).
source(method('Client', getMemoryUsage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 160).
method('Client', getMinecraft, 0, 0).
source(method('Client', getMinecraft, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 49).
method('Client', getMouseX, 0, 0).
source(method('Client', getMouseX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 166).
method('Client', getMouseY, 0, 0).
source(method('Client', getMouseY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 169).
method('Client', getSystemTime, 0, 0).
source(method('Client', getSystemTime, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 163).
method('Client', getTabGui, 0, 0).
source(method('Client', getTabGui, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 121).
method('Client', getTotalMemory, 0, 0).
source(method('Client', getTotalMemory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 154).
method('Client', getVersion, 0, 0).
source(method('Client', getVersion, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 148).
method('Client', inChat, 0, 0).
source(method('Client', inChat, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 118).
method('Client', inGui, 0, 0).
source(method('Client', inGui, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 172).
method('Client', inTab, 0, 0).
source(method('Client', inTab, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 124).
method('Client', isAltDown, 0, 0).
source(method('Client', isAltDown, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 142).
method('Client', isControlDown, 0, 0).
source(method('Client', isControlDown, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 136).
method('Client', isInChat, 0, 0).
source(method('Client', isInChat, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 118).
method('Client', isInGui, 0, 0).
source(method('Client', isInGui, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 172).
method('Client', isInTab, 0, 0).
source(method('Client', isInTab, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 124).
method('Client', isShiftDown, 0, 0).
source(method('Client', isShiftDown, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 139).
method('Client', isTabbedIn, 0, 0).
source(method('Client', isTabbedIn, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 133).
method('Client', maxMemory, 0, 0).
source(method('Client', maxMemory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 151).
method('Client', memoryUsage, 0, 0).
source(method('Client', memoryUsage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 160).
method('Client', minecraft, 0, 0).
source(method('Client', minecraft, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 49).
method('Client', mouseX, 0, 0).
source(method('Client', mouseX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 166).
method('Client', mouseY, 0, 0).
source(method('Client', mouseY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 169).
method('Client', paste, 0, 0).
source(method('Client', paste, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 240).
method('Client', scheduleTask, 1, 2).
source(method('Client', scheduleTask, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 67).
method('Client', sendPacket, 1, 1).
source(method('Client', sendPacket, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 201).
method('Client', setCurrentChatMessage, 1, 1).
source(method('Client', setCurrentChatMessage, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 193).
method('Client', settings, 0, 0).
source(method('Client', settings, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 41).
method('Client', shiftDown, 0, 0).
source(method('Client', shiftDown, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 139).
method('Client', showTitle, 5, 5).
source(method('Client', showTitle, 5, 5), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 215).
method('Client', systemTime, 0, 0).
source(method('Client', systemTime, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 163).
method('Client', tabGui, 0, 0).
source(method('Client', tabGui, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 121).
method('Client', tabbedIn, 0, 0).
source(method('Client', tabbedIn, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 133).
method('Client', totalMemory, 0, 0).
source(method('Client', totalMemory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 154).
method('Client', version, 0, 0).
source(method('Client', version, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 148).
returns('Client', 'CameraWrapper', 'Client.CameraWrapper').
source(returns('Client', 'CameraWrapper', 'Client.CameraWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 329).
returns('Client', 'CurrentGuiWrapper', 'Client.CurrentGuiWrapper').
source(returns('Client', 'CurrentGuiWrapper', 'Client.CurrentGuiWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 288).
returns('Client', 'INSTANCE', 'Client').
source(returns('Client', 'INSTANCE', 'Client'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 31).
returns('Client', camera, 'Client.CameraWrapper').
source(returns('Client', camera, 'Client.CameraWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 38).
returns('Client', currentGui, 'Client.CurrentGuiWrapper').
source(returns('Client', currentGui, 'Client.CurrentGuiWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 35).
returns('Client', getKeyBindFromDescription, 'KeyBind').
source(returns('Client', getKeyBindFromDescription, 'KeyBind'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 280).
returns('Client', getKeyBindFromKey, 'KeyBind').
source(returns('Client', getKeyBindFromKey, 'KeyBind'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 250).
complete_owner('Client').
source(complete_owner('Client'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 31).

% --- Client.CameraWrapper (class com.chattriggers.ctjs.api.client.Client.CameraWrapper) ---
method('Client.CameraWrapper', getX, 0, 0).
source(method('Client.CameraWrapper', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 330).
method('Client.CameraWrapper', getY, 0, 0).
source(method('Client.CameraWrapper', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 332).
method('Client.CameraWrapper', getZ, 0, 0).
source(method('Client.CameraWrapper', getZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 334).
method('Client.CameraWrapper', x, 0, 0).
source(method('Client.CameraWrapper', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 330).
method('Client.CameraWrapper', y, 0, 0).
source(method('Client.CameraWrapper', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 332).
method('Client.CameraWrapper', z, 0, 0).
source(method('Client.CameraWrapper', z, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 334).
complete_owner('Client.CameraWrapper').
source(complete_owner('Client.CameraWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 329).

% --- Client.CurrentGuiWrapper (class com.chattriggers.ctjs.api.client.Client.CurrentGuiWrapper) ---
method('Client.CurrentGuiWrapper', className, 0, 0).
source(method('Client.CurrentGuiWrapper', className, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 294).
method('Client.CurrentGuiWrapper', close, 0, 0).
source(method('Client.CurrentGuiWrapper', close, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 324).
method('Client.CurrentGuiWrapper', get, 0, 0).
source(method('Client.CurrentGuiWrapper', get, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 301).
method('Client.CurrentGuiWrapper', getClassName, 0, 0).
source(method('Client.CurrentGuiWrapper', getClassName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 294).
method('Client.CurrentGuiWrapper', getSlotUnderMouse, 0, 0).
source(method('Client.CurrentGuiWrapper', getSlotUnderMouse, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 314).
method('Client.CurrentGuiWrapper', set, 1, 1).
source(method('Client.CurrentGuiWrapper', set, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 303).
method('Client.CurrentGuiWrapper', slotUnderMouse, 0, 0).
source(method('Client.CurrentGuiWrapper', slotUnderMouse, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 314).
returns('Client.CurrentGuiWrapper', getSlotUnderMouse, 'Slot').
source(returns('Client.CurrentGuiWrapper', getSlotUnderMouse, 'Slot'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 314).
returns('Client.CurrentGuiWrapper', slotUnderMouse, 'Slot').
source(returns('Client.CurrentGuiWrapper', slotUnderMouse, 'Slot'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 314).
complete_owner('Client.CurrentGuiWrapper').
source(complete_owner('Client.CurrentGuiWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Client.kt', 288).

% --- Commands (object com.chattriggers.ctjs.api.commands.DynamicCommands) ---
method('Commands', 'AngleArgumentWrapper', 0, 0).
source(method('Commands', 'AngleArgumentWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 735).
method('Commands', 'BlockPredicateWrapper', 0, 0).
source(method('Commands', 'BlockPredicateWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 752).
method('Commands', 'BlockStateArgumentWrapper', 0, 0).
source(method('Commands', 'BlockStateArgumentWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 760).
method('Commands', 'EntitySelectorWrapper', 0, 0).
source(method('Commands', 'EntitySelectorWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 768).
method('Commands', 'INSTANCE', 0, 0).
source(method('Commands', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 194).
method('Commands', 'ItemStackArgumentWrapper', 0, 0).
source(method('Commands', 'ItemStackArgumentWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 880).
method('Commands', 'MessageFormatArgumentWrapper', 0, 0).
source(method('Commands', 'MessageFormatArgumentWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 888).
method('Commands', 'NbtPathWrapper', 0, 0).
source(method('Commands', 'NbtPathWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 919).
method('Commands', 'PosArgumentWrapper', 0, 0).
source(method('Commands', 'PosArgumentWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 742).
method('Commands', angle, 0, 0).
source(method('Commands', angle, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 337).
method('Commands', argument, 3, 3).
source(method('Commands', argument, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 218).
method('Commands', blockPos, 0, 0).
source(method('Commands', blockPos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 343).
method('Commands', blockPredicate, 0, 0).
source(method('Commands', blockPredicate, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 351).
method('Commands', blockState, 0, 0).
source(method('Commands', blockState, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 361).
method('Commands', bool, 0, 0).
source(method('Commands', bool, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 277).
method('Commands', buildCommand, 1, 2).
source(method('Commands', buildCommand, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 209).
method('Commands', choices, 0, inf).
source(method('Commands', choices, 0, inf), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 552).
method('Commands', color, 0, 0).
source(method('Commands', color, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 371).
method('Commands', columnPos, 0, 0).
source(method('Commands', columnPos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 377).
method('Commands', custom, 1, 1).
source(method('Commands', custom, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 639).
method('Commands', dimension, 0, 0).
source(method('Commands', dimension, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 383).
method('Commands', dispatcherRoot, 0, 0).
source(method('Commands', dispatcherRoot, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 267).
method('Commands', double, 0, 2).
source(method('Commands', double, 0, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 284).
method('Commands', entities, 0, 0).
source(method('Commands', entities, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 404).
method('Commands', entity, 0, 0).
source(method('Commands', entity, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 398).
method('Commands', error, 2, 2).
source(method('Commands', error, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 688).
method('Commands', exec, 1, 1).
source(method('Commands', exec, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 252).
method('Commands', float, 0, 2).
source(method('Commands', float, 0, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 292).
method('Commands', floatRange, 0, 0).
source(method('Commands', floatRange, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 410).
method('Commands', gameMode, 0, 0).
source(method('Commands', gameMode, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 442).
method('Commands', gameProfile, 0, 0).
source(method('Commands', gameProfile, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 416).
method('Commands', getDispatcherRoot, 0, 0).
source(method('Commands', getDispatcherRoot, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 267).
method('Commands', greedyString, 0, 0).
source(method('Commands', greedyString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 321).
method('Commands', intRange, 0, 0).
source(method('Commands', intRange, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 448).
method('Commands', integer, 0, 2).
source(method('Commands', integer, 0, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 300).
method('Commands', itemPredicate, 0, 0).
source(method('Commands', itemPredicate, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 454).
method('Commands', itemSlot, 0, 0).
source(method('Commands', itemSlot, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 464).
method('Commands', itemStack, 0, 0).
source(method('Commands', itemStack, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 470).
method('Commands', literal, 2, 2).
source(method('Commands', literal, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 227).
method('Commands', long, 0, 2).
source(method('Commands', long, 0, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 308).
method('Commands', message, 0, 0).
source(method('Commands', message, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 480).
method('Commands', nbtCompoundTag, 0, 0).
source(method('Commands', nbtCompoundTag, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 486).
method('Commands', nbtPath, 0, 0).
source(method('Commands', nbtPath, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 492).
method('Commands', nbtTag, 0, 0).
source(method('Commands', nbtTag, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 498).
method('Commands', player, 0, 0).
source(method('Commands', player, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 422).
method('Commands', players, 0, 0).
source(method('Commands', players, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 436).
method('Commands', redirect, 1, 1).
source(method('Commands', redirect, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 236).
method('Commands', registerCommand, 1, 2).
source(method('Commands', registerCommand, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 203).
method('Commands', resource, 0, 0).
source(method('Commands', resource, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 504).
method('Commands', rotation, 0, 0).
source(method('Commands', rotation, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 510).
method('Commands', string, 0, 0).
source(method('Commands', string, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 315).
method('Commands', swizzle, 0, 0).
source(method('Commands', swizzle, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 516).
method('Commands', time, 0, 1).
source(method('Commands', time, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 523).
method('Commands', uuid, 0, 0).
source(method('Commands', uuid, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 529).
method('Commands', vec2, 0, 1).
source(method('Commands', vec2, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 536).
method('Commands', vec3, 0, 1).
source(method('Commands', vec3, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 544).
method('Commands', word, 0, 0).
source(method('Commands', word, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 327).
returns('Commands', 'AngleArgumentWrapper', 'Commands.AngleArgumentWrapper').
source(returns('Commands', 'AngleArgumentWrapper', 'Commands.AngleArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 735).
returns('Commands', 'BlockPredicateWrapper', 'Commands.BlockPredicateWrapper').
source(returns('Commands', 'BlockPredicateWrapper', 'Commands.BlockPredicateWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 752).
returns('Commands', 'BlockStateArgumentWrapper', 'Commands.BlockStateArgumentWrapper').
source(returns('Commands', 'BlockStateArgumentWrapper', 'Commands.BlockStateArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 760).
returns('Commands', 'EntitySelectorWrapper', 'Commands.EntitySelectorWrapper').
source(returns('Commands', 'EntitySelectorWrapper', 'Commands.EntitySelectorWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 768).
returns('Commands', 'INSTANCE', 'Commands').
source(returns('Commands', 'INSTANCE', 'Commands'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 194).
returns('Commands', 'ItemStackArgumentWrapper', 'Commands.ItemStackArgumentWrapper').
source(returns('Commands', 'ItemStackArgumentWrapper', 'Commands.ItemStackArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 880).
returns('Commands', 'MessageFormatArgumentWrapper', 'Commands.MessageFormatArgumentWrapper').
source(returns('Commands', 'MessageFormatArgumentWrapper', 'Commands.MessageFormatArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 888).
returns('Commands', 'NbtPathWrapper', 'Commands.NbtPathWrapper').
source(returns('Commands', 'NbtPathWrapper', 'Commands.NbtPathWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 919).
returns('Commands', 'PosArgumentWrapper', 'Commands.PosArgumentWrapper').
source(returns('Commands', 'PosArgumentWrapper', 'Commands.PosArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 742).
returns('Commands', buildCommand, 'RootCommand').
source(returns('Commands', buildCommand, 'RootCommand'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 209).

% --- Commands.AngleArgumentWrapper (class com.chattriggers.ctjs.api.commands.DynamicCommands.AngleArgumentWrapper) ---
method('Commands.AngleArgumentWrapper', angle, 0, 0).
source(method('Commands.AngleArgumentWrapper', angle, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 735).
method('Commands.AngleArgumentWrapper', component1, 0, 0).
source(method('Commands.AngleArgumentWrapper', component1, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 735).
method('Commands.AngleArgumentWrapper', copy, 1, 1).
source(method('Commands.AngleArgumentWrapper', copy, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 735).
method('Commands.AngleArgumentWrapper', getAngle, 0, 1).
source(method('Commands.AngleArgumentWrapper', getAngle, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 735).
returns('Commands.AngleArgumentWrapper', copy, 'Commands.AngleArgumentWrapper').
source(returns('Commands.AngleArgumentWrapper', copy, 'Commands.AngleArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 735).
complete_owner('Commands.AngleArgumentWrapper').
source(complete_owner('Commands.AngleArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 735).

% --- Commands.BlockPredicateWrapper (class com.chattriggers.ctjs.api.commands.DynamicCommands.BlockPredicateWrapper) ---
method('Commands.BlockPredicateWrapper', component1, 0, 0).
source(method('Commands.BlockPredicateWrapper', component1, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 752).
method('Commands.BlockPredicateWrapper', copy, 1, 1).
source(method('Commands.BlockPredicateWrapper', copy, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 752).
method('Commands.BlockPredicateWrapper', getImpl, 0, 0).
source(method('Commands.BlockPredicateWrapper', getImpl, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 752).
method('Commands.BlockPredicateWrapper', impl, 0, 0).
source(method('Commands.BlockPredicateWrapper', impl, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 752).
method('Commands.BlockPredicateWrapper', test, 1, 1).
source(method('Commands.BlockPredicateWrapper', test, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 753).
method('Commands.BlockPredicateWrapper', toString, 0, 0).
source(method('Commands.BlockPredicateWrapper', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 757).
returns('Commands.BlockPredicateWrapper', copy, 'Commands.BlockPredicateWrapper').
source(returns('Commands.BlockPredicateWrapper', copy, 'Commands.BlockPredicateWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 752).
complete_owner('Commands.BlockPredicateWrapper').
source(complete_owner('Commands.BlockPredicateWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 752).

% --- Commands.BlockStateArgumentWrapper (class com.chattriggers.ctjs.api.commands.DynamicCommands.BlockStateArgumentWrapper) ---
method('Commands.BlockStateArgumentWrapper', component1, 0, 0).
source(method('Commands.BlockStateArgumentWrapper', component1, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 760).
method('Commands.BlockStateArgumentWrapper', copy, 1, 1).
source(method('Commands.BlockStateArgumentWrapper', copy, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 760).
method('Commands.BlockStateArgumentWrapper', getImpl, 0, 0).
source(method('Commands.BlockStateArgumentWrapper', getImpl, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 760).
method('Commands.BlockStateArgumentWrapper', impl, 0, 0).
source(method('Commands.BlockStateArgumentWrapper', impl, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 760).
method('Commands.BlockStateArgumentWrapper', test, 1, 1).
source(method('Commands.BlockStateArgumentWrapper', test, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 761).
method('Commands.BlockStateArgumentWrapper', toString, 0, 0).
source(method('Commands.BlockStateArgumentWrapper', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 765).
returns('Commands.BlockStateArgumentWrapper', copy, 'Commands.BlockStateArgumentWrapper').
source(returns('Commands.BlockStateArgumentWrapper', copy, 'Commands.BlockStateArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 760).
complete_owner('Commands.BlockStateArgumentWrapper').
source(complete_owner('Commands.BlockStateArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 760).

% --- Commands.EntitySelectorWrapper (class com.chattriggers.ctjs.api.commands.DynamicCommands.EntitySelectorWrapper) ---
method('Commands.EntitySelectorWrapper', entities, 0, 0).
source(method('Commands.EntitySelectorWrapper', entities, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 780).
method('Commands.EntitySelectorWrapper', entity, 0, 0).
source(method('Commands.EntitySelectorWrapper', entity, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 771).
method('Commands.EntitySelectorWrapper', getEntities, 0, 0).
source(method('Commands.EntitySelectorWrapper', getEntities, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 780).
method('Commands.EntitySelectorWrapper', getEntity, 0, 0).
source(method('Commands.EntitySelectorWrapper', getEntity, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 771).
method('Commands.EntitySelectorWrapper', getPlayers, 0, 0).
source(method('Commands.EntitySelectorWrapper', getPlayers, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 817).
method('Commands.EntitySelectorWrapper', players, 0, 0).
source(method('Commands.EntitySelectorWrapper', players, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 817).
returns('Commands.EntitySelectorWrapper', entity, 'Entity').
source(returns('Commands.EntitySelectorWrapper', entity, 'Entity'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 771).
returns('Commands.EntitySelectorWrapper', getEntity, 'Entity').
source(returns('Commands.EntitySelectorWrapper', getEntity, 'Entity'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 771).
complete_owner('Commands.EntitySelectorWrapper').
source(complete_owner('Commands.EntitySelectorWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 768).

% --- Commands.ItemStackArgumentWrapper (class com.chattriggers.ctjs.api.commands.DynamicCommands.ItemStackArgumentWrapper) ---
method('Commands.ItemStackArgumentWrapper', component1, 0, 0).
source(method('Commands.ItemStackArgumentWrapper', component1, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 880).
method('Commands.ItemStackArgumentWrapper', copy, 1, 1).
source(method('Commands.ItemStackArgumentWrapper', copy, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 880).
method('Commands.ItemStackArgumentWrapper', getItemType, 0, 0).
source(method('Commands.ItemStackArgumentWrapper', getItemType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 881).
method('Commands.ItemStackArgumentWrapper', itemType, 0, 0).
source(method('Commands.ItemStackArgumentWrapper', itemType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 881).
method('Commands.ItemStackArgumentWrapper', test, 1, 1).
source(method('Commands.ItemStackArgumentWrapper', test, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 883).
returns('Commands.ItemStackArgumentWrapper', copy, 'Commands.ItemStackArgumentWrapper').
source(returns('Commands.ItemStackArgumentWrapper', copy, 'Commands.ItemStackArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 880).
returns('Commands.ItemStackArgumentWrapper', getItemType, 'ItemType').
source(returns('Commands.ItemStackArgumentWrapper', getItemType, 'ItemType'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 881).
returns('Commands.ItemStackArgumentWrapper', itemType, 'ItemType').
source(returns('Commands.ItemStackArgumentWrapper', itemType, 'ItemType'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 881).

% --- Commands.MessageFormatArgumentWrapper (class com.chattriggers.ctjs.api.commands.DynamicCommands.MessageFormatArgumentWrapper) ---
method('Commands.MessageFormatArgumentWrapper', component1, 0, 0).
source(method('Commands.MessageFormatArgumentWrapper', component1, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 888).
method('Commands.MessageFormatArgumentWrapper', copy, 1, 1).
source(method('Commands.MessageFormatArgumentWrapper', copy, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 888).
method('Commands.MessageFormatArgumentWrapper', format, 0, 0).
source(method('Commands.MessageFormatArgumentWrapper', format, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 891).
method('Commands.MessageFormatArgumentWrapper', getText, 0, 0).
source(method('Commands.MessageFormatArgumentWrapper', getText, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 889).
method('Commands.MessageFormatArgumentWrapper', setText, 1, 1).
source(method('Commands.MessageFormatArgumentWrapper', setText, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 889).
method('Commands.MessageFormatArgumentWrapper', text, 0, 0).
source(method('Commands.MessageFormatArgumentWrapper', text, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 889).
method('Commands.MessageFormatArgumentWrapper', toString, 0, 0).
source(method('Commands.MessageFormatArgumentWrapper', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 916).
returns('Commands.MessageFormatArgumentWrapper', copy, 'Commands.MessageFormatArgumentWrapper').
source(returns('Commands.MessageFormatArgumentWrapper', copy, 'Commands.MessageFormatArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 888).
returns('Commands.MessageFormatArgumentWrapper', format, 'TextComponent').
source(returns('Commands.MessageFormatArgumentWrapper', format, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 891).
complete_owner('Commands.MessageFormatArgumentWrapper').
source(complete_owner('Commands.MessageFormatArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 888).

% --- Commands.NbtPathWrapper (class com.chattriggers.ctjs.api.commands.DynamicCommands.NbtPathWrapper) ---
method('Commands.NbtPathWrapper', component1, 0, 0).
source(method('Commands.NbtPathWrapper', component1, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 919).
method('Commands.NbtPathWrapper', copy, 1, 1).
source(method('Commands.NbtPathWrapper', copy, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 919).
method('Commands.NbtPathWrapper', count, 1, 1).
source(method('Commands.NbtPathWrapper', count, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 921).
method('Commands.NbtPathWrapper', get, 1, 1).
source(method('Commands.NbtPathWrapper', get, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 920).
method('Commands.NbtPathWrapper', getOrInit, 2, 2).
source(method('Commands.NbtPathWrapper', getOrInit, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 922).
method('Commands.NbtPathWrapper', insert, 3, 3).
source(method('Commands.NbtPathWrapper', insert, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 924).
method('Commands.NbtPathWrapper', put, 2, 2).
source(method('Commands.NbtPathWrapper', put, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 923).
method('Commands.NbtPathWrapper', remove, 1, 1).
source(method('Commands.NbtPathWrapper', remove, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 927).
method('Commands.NbtPathWrapper', toString, 0, 0).
source(method('Commands.NbtPathWrapper', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 929).
returns('Commands.NbtPathWrapper', copy, 'Commands.NbtPathWrapper').
source(returns('Commands.NbtPathWrapper', copy, 'Commands.NbtPathWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 919).
complete_owner('Commands.NbtPathWrapper').
source(complete_owner('Commands.NbtPathWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 919).

% --- Commands.PosArgumentWrapper (class com.chattriggers.ctjs.api.commands.DynamicCommands.PosArgumentWrapper) ---
method('Commands.PosArgumentWrapper', component1, 0, 0).
source(method('Commands.PosArgumentWrapper', component1, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 742).
method('Commands.PosArgumentWrapper', copy, 1, 1).
source(method('Commands.PosArgumentWrapper', copy, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 742).
method('Commands.PosArgumentWrapper', getImpl, 0, 0).
source(method('Commands.PosArgumentWrapper', getImpl, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 742).
method('Commands.PosArgumentWrapper', impl, 0, 0).
source(method('Commands.PosArgumentWrapper', impl, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 742).
method('Commands.PosArgumentWrapper', toAbsoluteBlockPos, 0, 0).
source(method('Commands.PosArgumentWrapper', toAbsoluteBlockPos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 745).
method('Commands.PosArgumentWrapper', toAbsolutePos, 0, 0).
source(method('Commands.PosArgumentWrapper', toAbsolutePos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 743).
method('Commands.PosArgumentWrapper', toAbsoluteRotation, 0, 0).
source(method('Commands.PosArgumentWrapper', toAbsoluteRotation, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 747).
method('Commands.PosArgumentWrapper', toString, 0, 0).
source(method('Commands.PosArgumentWrapper', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 749).
returns('Commands.PosArgumentWrapper', copy, 'Commands.PosArgumentWrapper').
source(returns('Commands.PosArgumentWrapper', copy, 'Commands.PosArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 742).
returns('Commands.PosArgumentWrapper', toAbsoluteBlockPos, 'BlockPos').
source(returns('Commands.PosArgumentWrapper', toAbsoluteBlockPos, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 745).
complete_owner('Commands.PosArgumentWrapper').
source(complete_owner('Commands.PosArgumentWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/DynamicCommands.kt', 742).

% --- CommandTrigger (class com.chattriggers.ctjs.api.triggers.CommandTrigger) ---
extends('CommandTrigger', 'Trigger').
source(extends('CommandTrigger', 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CommandTrigger.kt', 6).
method('CommandTrigger', setAliases, 0, inf).
source(method('CommandTrigger', setAliases, 0, inf), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CommandTrigger.kt', 59).
method('CommandTrigger', setCommandName, 1, 2).
source(method('CommandTrigger', setCommandName, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CommandTrigger.kt', 78).
method('CommandTrigger', setName, 1, 2).
source(method('CommandTrigger', setName, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CommandTrigger.kt', 92).
method('CommandTrigger', setTabCompletions, 0, inf).
source(method('CommandTrigger', setTabCompletions, 0, inf), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CommandTrigger.kt', 24).
returns('CommandTrigger', setAliases, 'CommandTrigger').
source(returns('CommandTrigger', setAliases, 'CommandTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CommandTrigger.kt', 59).
returns('CommandTrigger', setCommandName, 'CommandTrigger').
source(returns('CommandTrigger', setCommandName, 'CommandTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CommandTrigger.kt', 78).
returns('CommandTrigger', setName, 'CommandTrigger').
source(returns('CommandTrigger', setName, 'CommandTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CommandTrigger.kt', 92).
returns('CommandTrigger', setTabCompletions, 'CommandTrigger').
source(returns('CommandTrigger', setTabCompletions, 'CommandTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/CommandTrigger.kt', 24).

% --- Config (object com.chattriggers.ctjs.api.Config) ---
method('Config', 'ConsoleSettings', 0, 0).
source(method('Config', 'ConsoleSettings', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config', 'INSTANCE', 0, 0).
source(method('Config', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 13).
method('Config', autoUpdateModules, 0, 0).
source(method('Config', autoUpdateModules, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 48).
method('Config', clearConsoleOnLoad, 0, 0).
source(method('Config', clearConsoleOnLoad, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 65).
method('Config', consoleBackgroundColor, 0, 0).
source(method('Config', consoleBackgroundColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 140).
method('Config', consoleErrorColor, 0, 0).
source(method('Config', consoleErrorColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 148).
method('Config', consoleFiraCodeFont, 0, 0).
source(method('Config', consoleFiraCodeFont, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 82).
method('Config', consoleFontSize, 0, 0).
source(method('Config', consoleFontSize, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 92).
method('Config', consoleTextColor, 0, 0).
source(method('Config', consoleTextColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 132).
method('Config', consoleTheme, 0, 0).
source(method('Config', consoleTheme, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 124).
method('Config', consoleWarningColor, 0, 0).
source(method('Config', consoleWarningColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 156).
method('Config', customTheme, 0, 0).
source(method('Config', customTheme, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 100).
method('Config', getAutoUpdateModules, 0, 0).
source(method('Config', getAutoUpdateModules, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 48).
method('Config', getClearConsoleOnLoad, 0, 0).
source(method('Config', getClearConsoleOnLoad, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 65).
method('Config', getConsoleBackgroundColor, 0, 0).
source(method('Config', getConsoleBackgroundColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 140).
method('Config', getConsoleErrorColor, 0, 0).
source(method('Config', getConsoleErrorColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 148).
method('Config', getConsoleFiraCodeFont, 0, 0).
source(method('Config', getConsoleFiraCodeFont, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 82).
method('Config', getConsoleFontSize, 0, 0).
source(method('Config', getConsoleFontSize, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 92).
method('Config', getConsoleTextColor, 0, 0).
source(method('Config', getConsoleTextColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 132).
method('Config', getConsoleTheme, 0, 0).
source(method('Config', getConsoleTheme, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 124).
method('Config', getConsoleWarningColor, 0, 0).
source(method('Config', getConsoleWarningColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 156).
method('Config', getCustomTheme, 0, 0).
source(method('Config', getCustomTheme, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 100).
method('Config', getModuleChangelog, 0, 0).
source(method('Config', getModuleChangelog, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 30).
method('Config', getModuleImportHelp, 0, 0).
source(method('Config', getModuleImportHelp, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 21).
method('Config', getOpenConsoleOnError, 0, 0).
source(method('Config', getOpenConsoleOnError, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 74).
method('Config', getSendStatistics, 0, 0).
source(method('Config', getSendStatistics, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 57).
method('Config', getShowUpdatesInChat, 0, 0).
source(method('Config', getShowUpdatesInChat, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 39).
method('Config', moduleChangelog, 0, 0).
source(method('Config', moduleChangelog, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 30).
method('Config', moduleImportHelp, 0, 0).
source(method('Config', moduleImportHelp, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 21).
method('Config', openConsoleOnError, 0, 0).
source(method('Config', openConsoleOnError, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 74).
method('Config', sendStatistics, 0, 0).
source(method('Config', sendStatistics, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 57).
method('Config', setAutoUpdateModules, 1, 1).
source(method('Config', setAutoUpdateModules, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 48).
method('Config', setClearConsoleOnLoad, 1, 1).
source(method('Config', setClearConsoleOnLoad, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 65).
method('Config', setConsoleBackgroundColor, 1, 1).
source(method('Config', setConsoleBackgroundColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 140).
method('Config', setConsoleErrorColor, 1, 1).
source(method('Config', setConsoleErrorColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 148).
method('Config', setConsoleFiraCodeFont, 1, 1).
source(method('Config', setConsoleFiraCodeFont, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 82).
method('Config', setConsoleFontSize, 1, 1).
source(method('Config', setConsoleFontSize, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 92).
method('Config', setConsoleTextColor, 1, 1).
source(method('Config', setConsoleTextColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 132).
method('Config', setConsoleTheme, 1, 1).
source(method('Config', setConsoleTheme, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 124).
method('Config', setConsoleWarningColor, 1, 1).
source(method('Config', setConsoleWarningColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 156).
method('Config', setCustomTheme, 1, 1).
source(method('Config', setCustomTheme, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 100).
method('Config', setModuleChangelog, 1, 1).
source(method('Config', setModuleChangelog, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 30).
method('Config', setModuleImportHelp, 1, 1).
source(method('Config', setModuleImportHelp, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 21).
method('Config', setOpenConsoleOnError, 1, 1).
source(method('Config', setOpenConsoleOnError, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 74).
method('Config', setSendStatistics, 1, 1).
source(method('Config', setSendStatistics, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 57).
method('Config', setShowUpdatesInChat, 1, 1).
source(method('Config', setShowUpdatesInChat, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 39).
method('Config', showUpdatesInChat, 0, 0).
source(method('Config', showUpdatesInChat, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 39).
returns('Config', 'ConsoleSettings', 'Config.ConsoleSettings').
source(returns('Config', 'ConsoleSettings', 'Config.ConsoleSettings'), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
returns('Config', 'INSTANCE', 'Config').
source(returns('Config', 'INSTANCE', 'Config'), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 13).

% --- Config.ConsoleSettings (class com.chattriggers.ctjs.api.Config.ConsoleSettings) ---
method('Config.ConsoleSettings', 'Companion', 0, 0).
source(method('Config.ConsoleSettings', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 203).
method('Config.ConsoleSettings', clearConsoleOnLoad, 0, 0).
source(method('Config.ConsoleSettings', clearConsoleOnLoad, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 192).
method('Config.ConsoleSettings', component1, 0, 0).
source(method('Config.ConsoleSettings', component1, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config.ConsoleSettings', component10, 0, 0).
source(method('Config.ConsoleSettings', component10, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config.ConsoleSettings', component2, 0, 0).
source(method('Config.ConsoleSettings', component2, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config.ConsoleSettings', component3, 0, 0).
source(method('Config.ConsoleSettings', component3, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config.ConsoleSettings', component4, 0, 0).
source(method('Config.ConsoleSettings', component4, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config.ConsoleSettings', component5, 0, 0).
source(method('Config.ConsoleSettings', component5, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config.ConsoleSettings', component6, 0, 0).
source(method('Config.ConsoleSettings', component6, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config.ConsoleSettings', component7, 0, 0).
source(method('Config.ConsoleSettings', component7, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config.ConsoleSettings', component8, 0, 0).
source(method('Config.ConsoleSettings', component8, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config.ConsoleSettings', component9, 0, 0).
source(method('Config.ConsoleSettings', component9, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config.ConsoleSettings', consoleBackgroundColor, 0, 0).
source(method('Config.ConsoleSettings', consoleBackgroundColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 199).
method('Config.ConsoleSettings', consoleErrorColor, 0, 0).
source(method('Config.ConsoleSettings', consoleErrorColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 200).
method('Config.ConsoleSettings', consoleFiraCodeFont, 0, 0).
source(method('Config.ConsoleSettings', consoleFiraCodeFont, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 194).
method('Config.ConsoleSettings', consoleFontSize, 0, 0).
source(method('Config.ConsoleSettings', consoleFontSize, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 195).
method('Config.ConsoleSettings', consoleTextColor, 0, 0).
source(method('Config.ConsoleSettings', consoleTextColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 198).
method('Config.ConsoleSettings', consoleTheme, 0, 0).
source(method('Config.ConsoleSettings', consoleTheme, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 197).
method('Config.ConsoleSettings', consoleWarningColor, 0, 0).
source(method('Config.ConsoleSettings', consoleWarningColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 201).
method('Config.ConsoleSettings', copy, 10, 10).
source(method('Config.ConsoleSettings', copy, 10, 10), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
method('Config.ConsoleSettings', customTheme, 0, 0).
source(method('Config.ConsoleSettings', customTheme, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 196).
method('Config.ConsoleSettings', getClearConsoleOnLoad, 0, 0).
source(method('Config.ConsoleSettings', getClearConsoleOnLoad, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 192).
method('Config.ConsoleSettings', getConsoleBackgroundColor, 0, 0).
source(method('Config.ConsoleSettings', getConsoleBackgroundColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 199).
method('Config.ConsoleSettings', getConsoleErrorColor, 0, 0).
source(method('Config.ConsoleSettings', getConsoleErrorColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 200).
method('Config.ConsoleSettings', getConsoleFiraCodeFont, 0, 0).
source(method('Config.ConsoleSettings', getConsoleFiraCodeFont, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 194).
method('Config.ConsoleSettings', getConsoleFontSize, 0, 0).
source(method('Config.ConsoleSettings', getConsoleFontSize, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 195).
method('Config.ConsoleSettings', getConsoleTextColor, 0, 0).
source(method('Config.ConsoleSettings', getConsoleTextColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 198).
method('Config.ConsoleSettings', getConsoleTheme, 0, 0).
source(method('Config.ConsoleSettings', getConsoleTheme, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 197).
method('Config.ConsoleSettings', getConsoleWarningColor, 0, 0).
source(method('Config.ConsoleSettings', getConsoleWarningColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 201).
method('Config.ConsoleSettings', getCustomTheme, 0, 0).
source(method('Config.ConsoleSettings', getCustomTheme, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 196).
method('Config.ConsoleSettings', getOpenConsoleOnError, 0, 0).
source(method('Config.ConsoleSettings', getOpenConsoleOnError, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 193).
method('Config.ConsoleSettings', openConsoleOnError, 0, 0).
source(method('Config.ConsoleSettings', openConsoleOnError, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 193).
method('Config.ConsoleSettings', setClearConsoleOnLoad, 1, 1).
source(method('Config.ConsoleSettings', setClearConsoleOnLoad, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 192).
method('Config.ConsoleSettings', setConsoleBackgroundColor, 1, 1).
source(method('Config.ConsoleSettings', setConsoleBackgroundColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 199).
method('Config.ConsoleSettings', setConsoleErrorColor, 1, 1).
source(method('Config.ConsoleSettings', setConsoleErrorColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 200).
method('Config.ConsoleSettings', setConsoleFiraCodeFont, 1, 1).
source(method('Config.ConsoleSettings', setConsoleFiraCodeFont, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 194).
method('Config.ConsoleSettings', setConsoleFontSize, 1, 1).
source(method('Config.ConsoleSettings', setConsoleFontSize, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 195).
method('Config.ConsoleSettings', setConsoleTextColor, 1, 1).
source(method('Config.ConsoleSettings', setConsoleTextColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 198).
method('Config.ConsoleSettings', setConsoleTheme, 1, 1).
source(method('Config.ConsoleSettings', setConsoleTheme, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 197).
method('Config.ConsoleSettings', setConsoleWarningColor, 1, 1).
source(method('Config.ConsoleSettings', setConsoleWarningColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 201).
method('Config.ConsoleSettings', setCustomTheme, 1, 1).
source(method('Config.ConsoleSettings', setCustomTheme, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 196).
method('Config.ConsoleSettings', setOpenConsoleOnError, 1, 1).
source(method('Config.ConsoleSettings', setOpenConsoleOnError, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 193).
returns('Config.ConsoleSettings', copy, 'Config.ConsoleSettings').
source(returns('Config.ConsoleSettings', copy, 'Config.ConsoleSettings'), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).
complete_owner('Config.ConsoleSettings').
source(complete_owner('Config.ConsoleSettings'), 'src/main/kotlin/com/chattriggers/ctjs/api/Config.kt', 191).

% --- CPS (object com.chattriggers.ctjs.api.client.CPS) ---
method('CPS', 'INSTANCE', 0, 0).
source(method('CPS', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 11).
method('CPS', getLeftClicks, 0, 0).
source(method('CPS', getLeftClicks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 44).
method('CPS', getLeftClicksAverage, 0, 0).
source(method('CPS', getLeftClicksAverage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 53).
method('CPS', getLeftClicksMax, 0, 0).
source(method('CPS', getLeftClicksMax, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 35).
method('CPS', getMiddleClicks, 0, 0).
source(method('CPS', getMiddleClicks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 50).
method('CPS', getMiddleClicksAverage, 0, 0).
source(method('CPS', getMiddleClicksAverage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 59).
method('CPS', getMiddleClicksMax, 0, 0).
source(method('CPS', getMiddleClicksMax, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 41).
method('CPS', getRightClicks, 0, 0).
source(method('CPS', getRightClicks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 47).
method('CPS', getRightClicksAverage, 0, 0).
source(method('CPS', getRightClicksAverage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 56).
method('CPS', getRightClicksMax, 0, 0).
source(method('CPS', getRightClicksMax, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 38).
method('CPS', leftClicks, 0, 0).
source(method('CPS', leftClicks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 44).
method('CPS', leftClicksAverage, 0, 0).
source(method('CPS', leftClicksAverage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 53).
method('CPS', leftClicksMax, 0, 0).
source(method('CPS', leftClicksMax, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 35).
method('CPS', middleClicks, 0, 0).
source(method('CPS', middleClicks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 50).
method('CPS', middleClicksAverage, 0, 0).
source(method('CPS', middleClicksAverage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 59).
method('CPS', middleClicksMax, 0, 0).
source(method('CPS', middleClicksMax, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 41).
method('CPS', rightClicks, 0, 0).
source(method('CPS', rightClicks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 47).
method('CPS', rightClicksAverage, 0, 0).
source(method('CPS', rightClicksAverage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 56).
method('CPS', rightClicksMax, 0, 0).
source(method('CPS', rightClicksMax, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 38).
returns('CPS', 'INSTANCE', 'CPS').
source(returns('CPS', 'INSTANCE', 'CPS'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 11).
complete_owner('CPS').
source(complete_owner('CPS'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/CPS.kt', 11).

% --- CTWrapper (interface com.chattriggers.ctjs.api.CTWrapper) ---
method('CTWrapper', getMcValue, 0, 0).
source(method('CTWrapper', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/CTWrapper.kt', 4).
method('CTWrapper', mcValue, 0, 0).
source(method('CTWrapper', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/CTWrapper.kt', 4).
method('CTWrapper', toMC, 0, 0).
source(method('CTWrapper', toMC, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/CTWrapper.kt', 6).
complete_owner('CTWrapper').
source(complete_owner('CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/CTWrapper.kt', 3).

% --- Display (class com.chattriggers.ctjs.api.render.Display) ---
method('Display', 'Background', 0, 0).
source(method('Display', 'Background', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 188).
method('Display', 'Order', 0, 0).
source(method('Display', 'Order', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 192).
method('Display', addLine, 1, 1).
source(method('Display', addLine, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 106).
method('Display', addLines, 0, inf).
source(method('Display', addLines, 0, inf), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 110).
method('Display', align, 0, 0).
source(method('Display', align, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 46).
method('Display', background, 0, 0).
source(method('Display', background, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 71).
method('Display', backgroundColor, 0, 0).
source(method('Display', backgroundColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 81).
method('Display', clearLines, 0, 0).
source(method('Display', clearLines, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 118).
method('Display', draw, 1, 1).
source(method('Display', draw, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 140).
method('Display', getAlign, 0, 0).
source(method('Display', getAlign, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 46).
method('Display', getBackground, 0, 0).
source(method('Display', getBackground, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 71).
method('Display', getBackgroundColor, 0, 0).
source(method('Display', getBackgroundColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 81).
method('Display', getHeight, 0, 0).
source(method('Display', getHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 132).
method('Display', getLine, 1, 1).
source(method('Display', getLine, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 98).
method('Display', getLines, 0, 0).
source(method('Display', getLines, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 100).
method('Display', getMinWidth, 0, 0).
source(method('Display', getMinWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 134).
method('Display', getOrder, 0, 0).
source(method('Display', getOrder, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 61).
method('Display', getTextColor, 0, 0).
source(method('Display', getTextColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 35).
method('Display', getWidth, 0, 0).
source(method('Display', getWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 130).
method('Display', getX, 0, 0).
source(method('Display', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 122).
method('Display', getY, 0, 0).
source(method('Display', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 126).
method('Display', height, 0, 0).
source(method('Display', height, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 132).
method('Display', lines, 0, 0).
source(method('Display', lines, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 100).
method('Display', minWidth, 0, 0).
source(method('Display', minWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 134).
method('Display', order, 0, 0).
source(method('Display', order, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 61).
method('Display', removeLine, 1, 1).
source(method('Display', removeLine, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 114).
method('Display', setAlign, 1, 1).
source(method('Display', setAlign, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 53).
method('Display', setBackground, 1, 1).
source(method('Display', setBackground, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 73).
method('Display', setBackgroundColor, 1, 1).
source(method('Display', setBackgroundColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 83).
method('Display', setLine, 2, 2).
source(method('Display', setLine, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 87).
method('Display', setLines, 1, 1).
source(method('Display', setLines, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 102).
method('Display', setMinWidth, 1, 1).
source(method('Display', setMinWidth, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 136).
method('Display', setOrder, 1, 1).
source(method('Display', setOrder, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 63).
method('Display', setTextColor, 1, 1).
source(method('Display', setTextColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 42).
method('Display', setX, 1, 1).
source(method('Display', setX, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 124).
method('Display', setY, 1, 1).
source(method('Display', setY, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 128).
method('Display', textColor, 0, 0).
source(method('Display', textColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 35).
method('Display', toString, 0, 0).
source(method('Display', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 179).
method('Display', width, 0, 0).
source(method('Display', width, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 130).
method('Display', x, 0, 0).
source(method('Display', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 122).
method('Display', y, 0, 0).
source(method('Display', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 126).
returns('Display', 'Background', 'Display.Background').
source(returns('Display', 'Background', 'Display.Background'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 188).
returns('Display', 'Order', 'Display.Order').
source(returns('Display', 'Order', 'Display.Order'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 192).
returns('Display', addLine, 'Display').
source(returns('Display', addLine, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 106).
returns('Display', addLines, 'Display').
source(returns('Display', addLines, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 110).
returns('Display', align, 'Text.Align').
source(returns('Display', align, 'Text.Align'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 46).
returns('Display', background, 'Display.Background').
source(returns('Display', background, 'Display.Background'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 71).
returns('Display', clearLines, 'Display').
source(returns('Display', clearLines, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 118).
returns('Display', getAlign, 'Text.Align').
source(returns('Display', getAlign, 'Text.Align'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 46).
returns('Display', getBackground, 'Display.Background').
source(returns('Display', getBackground, 'Display.Background'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 71).
returns('Display', getLine, 'Text').
source(returns('Display', getLine, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 98).
returns('Display', getOrder, 'Display.Order').
source(returns('Display', getOrder, 'Display.Order'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 61).
returns('Display', order, 'Display.Order').
source(returns('Display', order, 'Display.Order'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 61).
returns('Display', removeLine, 'Display').
source(returns('Display', removeLine, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 114).
returns('Display', setAlign, 'Display').
source(returns('Display', setAlign, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 53).
returns('Display', setBackground, 'Display').
source(returns('Display', setBackground, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 73).
returns('Display', setBackgroundColor, 'Display').
source(returns('Display', setBackgroundColor, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 83).
returns('Display', setLine, 'Display').
source(returns('Display', setLine, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 87).
returns('Display', setLines, 'Display').
source(returns('Display', setLines, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 102).
returns('Display', setMinWidth, 'Display').
source(returns('Display', setMinWidth, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 136).
returns('Display', setOrder, 'Display').
source(returns('Display', setOrder, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 63).
returns('Display', setTextColor, 'Display').
source(returns('Display', setTextColor, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 42).
returns('Display', setX, 'Display').
source(returns('Display', setX, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 124).
returns('Display', setY, 'Display').
source(returns('Display', setY, 'Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 128).
complete_owner('Display').
source(complete_owner('Display'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 8).

% --- Display.Background (enum com.chattriggers.ctjs.api.render.Display.Background) ---
method('Display.Background', 'FULL', 0, 0).
source(method('Display.Background', 'FULL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 189).
method('Display.Background', 'NONE', 0, 0).
source(method('Display.Background', 'NONE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 189).
method('Display.Background', 'PER_LINE', 0, 0).
source(method('Display.Background', 'PER_LINE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 189).
method('Display.Background', entries, 0, 0).
source(method('Display.Background', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 188).
method('Display.Background', getEntries, 0, 0).
source(method('Display.Background', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 188).
method('Display.Background', valueOf, 1, 1).
source(method('Display.Background', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 188).
method('Display.Background', values, 0, 0).
source(method('Display.Background', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 188).
returns('Display.Background', 'FULL', 'Display.Background').
source(returns('Display.Background', 'FULL', 'Display.Background'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 189).
returns('Display.Background', 'NONE', 'Display.Background').
source(returns('Display.Background', 'NONE', 'Display.Background'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 189).
returns('Display.Background', 'PER_LINE', 'Display.Background').
source(returns('Display.Background', 'PER_LINE', 'Display.Background'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 189).
returns('Display.Background', valueOf, 'Display.Background').
source(returns('Display.Background', valueOf, 'Display.Background'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 188).

% --- Display.Order (enum com.chattriggers.ctjs.api.render.Display.Order) ---
method('Display.Order', 'NORMAL', 0, 0).
source(method('Display.Order', 'NORMAL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 193).
method('Display.Order', 'REVERSED', 0, 0).
source(method('Display.Order', 'REVERSED', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 193).
method('Display.Order', entries, 0, 0).
source(method('Display.Order', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 192).
method('Display.Order', getEntries, 0, 0).
source(method('Display.Order', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 192).
method('Display.Order', valueOf, 1, 1).
source(method('Display.Order', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 192).
method('Display.Order', values, 0, 0).
source(method('Display.Order', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 192).
returns('Display.Order', 'NORMAL', 'Display.Order').
source(returns('Display.Order', 'NORMAL', 'Display.Order'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 193).
returns('Display.Order', 'REVERSED', 'Display.Order').
source(returns('Display.Order', 'REVERSED', 'Display.Order'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 193).
returns('Display.Order', valueOf, 'Display.Order').
source(returns('Display.Order', valueOf, 'Display.Order'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Display.kt', 192).

% --- DragAction (class com.chattriggers.ctjs.api.inventory.action.DragAction) ---
extends('DragAction', 'Action').
source(extends('DragAction', 'Action'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 5).
method('DragAction', 'ClickType', 0, 0).
source(method('DragAction', 'ClickType', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 67).
method('DragAction', 'Stage', 0, 0).
source(method('DragAction', 'Stage', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 71).
method('DragAction', clickType, 0, 0).
source(method('DragAction', clickType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 9).
method('DragAction', getClickType, 0, 0).
source(method('DragAction', getClickType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 9).
method('DragAction', getStage, 0, 0).
source(method('DragAction', getStage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 20).
method('DragAction', setClickString, 1, 1).
source(method('DragAction', setClickString, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 41).
method('DragAction', setClickType, 1, 1).
source(method('DragAction', setClickType, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 16).
method('DragAction', setStage, 1, 1).
source(method('DragAction', setStage, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 30).
method('DragAction', setStageString, 1, 1).
source(method('DragAction', setStageString, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 52).
method('DragAction', stage, 0, 0).
source(method('DragAction', stage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 20).
returns('DragAction', 'ClickType', 'DragAction.ClickType').
source(returns('DragAction', 'ClickType', 'DragAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 67).
returns('DragAction', 'Stage', 'DragAction.Stage').
source(returns('DragAction', 'Stage', 'DragAction.Stage'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 71).
returns('DragAction', clickType, 'DragAction.ClickType').
source(returns('DragAction', clickType, 'DragAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 9).
returns('DragAction', getClickType, 'DragAction.ClickType').
source(returns('DragAction', getClickType, 'DragAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 9).
returns('DragAction', getStage, 'DragAction.Stage').
source(returns('DragAction', getStage, 'DragAction.Stage'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 20).
returns('DragAction', setClickString, 'DragAction').
source(returns('DragAction', setClickString, 'DragAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 41).
returns('DragAction', setClickType, 'DragAction').
source(returns('DragAction', setClickType, 'DragAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 16).
returns('DragAction', setStage, 'DragAction').
source(returns('DragAction', setStage, 'DragAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 30).
returns('DragAction', setStageString, 'DragAction').
source(returns('DragAction', setStageString, 'DragAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 52).
returns('DragAction', stage, 'DragAction.Stage').
source(returns('DragAction', stage, 'DragAction.Stage'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 20).
complete_owner('DragAction').
source(complete_owner('DragAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 5).

% --- DragAction.ClickType (enum com.chattriggers.ctjs.api.inventory.action.DragAction.ClickType) ---
method('DragAction.ClickType', 'LEFT', 0, 0).
source(method('DragAction.ClickType', 'LEFT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 68).
method('DragAction.ClickType', 'MIDDLE', 0, 0).
source(method('DragAction.ClickType', 'MIDDLE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 68).
method('DragAction.ClickType', 'RIGHT', 0, 0).
source(method('DragAction.ClickType', 'RIGHT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 68).
method('DragAction.ClickType', button, 0, 0).
source(method('DragAction.ClickType', button, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 67).
method('DragAction.ClickType', entries, 0, 0).
source(method('DragAction.ClickType', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 67).
method('DragAction.ClickType', getButton, 0, 0).
source(method('DragAction.ClickType', getButton, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 67).
method('DragAction.ClickType', getEntries, 0, 0).
source(method('DragAction.ClickType', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 67).
method('DragAction.ClickType', valueOf, 1, 1).
source(method('DragAction.ClickType', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 67).
method('DragAction.ClickType', values, 0, 0).
source(method('DragAction.ClickType', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 67).
returns('DragAction.ClickType', 'LEFT', 'DragAction.ClickType').
source(returns('DragAction.ClickType', 'LEFT', 'DragAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 68).
returns('DragAction.ClickType', 'MIDDLE', 'DragAction.ClickType').
source(returns('DragAction.ClickType', 'MIDDLE', 'DragAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 68).
returns('DragAction.ClickType', 'RIGHT', 'DragAction.ClickType').
source(returns('DragAction.ClickType', 'RIGHT', 'DragAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 68).
returns('DragAction.ClickType', valueOf, 'DragAction.ClickType').
source(returns('DragAction.ClickType', valueOf, 'DragAction.ClickType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 67).

% --- DragAction.Stage (enum com.chattriggers.ctjs.api.inventory.action.DragAction.Stage) ---
method('DragAction.Stage', 'BEGIN', 0, 0).
source(method('DragAction.Stage', 'BEGIN', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 72).
method('DragAction.Stage', 'END', 0, 0).
source(method('DragAction.Stage', 'END', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 72).
method('DragAction.Stage', 'SLOT', 0, 0).
source(method('DragAction.Stage', 'SLOT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 72).
method('DragAction.Stage', entries, 0, 0).
source(method('DragAction.Stage', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 71).
method('DragAction.Stage', getEntries, 0, 0).
source(method('DragAction.Stage', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 71).
method('DragAction.Stage', getStage, 0, 0).
source(method('DragAction.Stage', getStage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 71).
method('DragAction.Stage', stage, 0, 0).
source(method('DragAction.Stage', stage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 71).
method('DragAction.Stage', valueOf, 1, 1).
source(method('DragAction.Stage', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 71).
method('DragAction.Stage', values, 0, 0).
source(method('DragAction.Stage', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 71).
returns('DragAction.Stage', 'BEGIN', 'DragAction.Stage').
source(returns('DragAction.Stage', 'BEGIN', 'DragAction.Stage'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 72).
returns('DragAction.Stage', 'END', 'DragAction.Stage').
source(returns('DragAction.Stage', 'END', 'DragAction.Stage'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 72).
returns('DragAction.Stage', 'SLOT', 'DragAction.Stage').
source(returns('DragAction.Stage', 'SLOT', 'DragAction.Stage'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 72).
returns('DragAction.Stage', valueOf, 'DragAction.Stage').
source(returns('DragAction.Stage', valueOf, 'DragAction.Stage'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DragAction.kt', 71).

% --- DropAction (class com.chattriggers.ctjs.api.inventory.action.DropAction) ---
extends('DropAction', 'Action').
source(extends('DropAction', 'Action'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DropAction.kt', 5).
method('DropAction', getHoldingCtrl, 0, 0).
source(method('DropAction', getHoldingCtrl, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DropAction.kt', 8).
method('DropAction', holdingCtrl, 0, 0).
source(method('DropAction', holdingCtrl, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DropAction.kt', 8).
method('DropAction', setHoldingCtrl, 1, 1).
source(method('DropAction', setHoldingCtrl, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DropAction.kt', 15).
returns('DropAction', setHoldingCtrl, 'DropAction').
source(returns('DropAction', setHoldingCtrl, 'DropAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DropAction.kt', 15).
complete_owner('DropAction').
source(complete_owner('DropAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/DropAction.kt', 5).

% --- Entity (class com.chattriggers.ctjs.api.entity.Entity) ---
extends('Entity', 'CTWrapper').
source(extends('Entity', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 19).
method('Entity', 'Companion', 0, 0).
source(method('Entity', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 250).
method('Entity', 'DimensionType', 0, 0).
source(method('Entity', 'DimensionType', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 241).
method('Entity', 'UUID', 0, 0).
source(method('Entity', 'UUID', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 159).
method('Entity', air, 0, 0).
source(method('Entity', air, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 170).
method('Entity', burning, 0, 0).
source(method('Entity', burning, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 230).
method('Entity', canBeCollidedWith, 0, 0).
source(method('Entity', canBeCollidedWith, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 218).
method('Entity', canBePushed, 0, 0).
source(method('Entity', canBePushed, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 220).
method('Entity', chunk, 0, 0).
source(method('Entity', chunk, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 234).
method('Entity', className, 0, 0).
source(method('Entity', className, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 151).
method('Entity', collided, 0, 0).
source(method('Entity', collided, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 184).
method('Entity', dead, 0, 0).
source(method('Entity', dead, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 105).
method('Entity', dimension, 0, 0).
source(method('Entity', dimension, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 202).
method('Entity', distanceTo, 1, 3).
source(method('Entity', distanceTo, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 172).
method('Entity', distanceWalked, 0, 0).
source(method('Entity', distanceWalked, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 186).
method('Entity', eyeHeight, 0, 0).
source(method('Entity', eyeHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 128).
method('Entity', eyePosition, 0, 0).
source(method('Entity', eyePosition, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 216).
method('Entity', fireResistance, 0, 0).
source(method('Entity', fireResistance, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 194).
method('Entity', fromMC, 1, 1).
source(method('Entity', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 252).
method('Entity', getAir, 0, 0).
source(method('Entity', getAir, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 170).
method('Entity', getChunk, 0, 0).
source(method('Entity', getChunk, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 234).
method('Entity', getClassName, 0, 0).
source(method('Entity', getClassName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 151).
method('Entity', getDimension, 0, 0).
source(method('Entity', getDimension, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 202).
method('Entity', getDistanceWalked, 0, 0).
source(method('Entity', getDistanceWalked, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 186).
method('Entity', getEyeHeight, 0, 0).
source(method('Entity', getEyeHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 128).
method('Entity', getEyePosition, 0, 1).
source(method('Entity', getEyePosition, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 216).
method('Entity', getFireResistance, 0, 0).
source(method('Entity', getFireResistance, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 194).
method('Entity', getHeight, 0, 0).
source(method('Entity', getHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 119).
method('Entity', getLastX, 0, 0).
source(method('Entity', getLastX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 30).
method('Entity', getLastY, 0, 0).
source(method('Entity', getLastY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 32).
method('Entity', getLastZ, 0, 0).
source(method('Entity', getLastZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 34).
method('Entity', getLookVector, 0, 1).
source(method('Entity', getLookVector, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 213).
method('Entity', getMaxInPortalTime, 0, 0).
source(method('Entity', getMaxInPortalTime, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 206).
method('Entity', getMcValue, 0, 0).
source(method('Entity', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 19).
method('Entity', getMotionX, 0, 0).
source(method('Entity', getMotionX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 64).
method('Entity', getMotionY, 0, 0).
source(method('Entity', getMotionY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 72).
method('Entity', getMotionZ, 0, 0).
source(method('Entity', getMotionZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 80).
method('Entity', getName, 0, 0).
source(method('Entity', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 136).
method('Entity', getNameComponent, 0, 0).
source(method('Entity', getNameComponent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 144).
method('Entity', getPitch, 0, 0).
source(method('Entity', getPitch, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 48).
method('Entity', getPos, 0, 0).
source(method('Entity', getPos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 26).
method('Entity', getRenderX, 0, 0).
source(method('Entity', getRenderX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 36).
method('Entity', getRenderY, 0, 0).
source(method('Entity', getRenderY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 38).
method('Entity', getRenderZ, 0, 0).
source(method('Entity', getRenderZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 40).
method('Entity', getRiders, 0, 0).
source(method('Entity', getRiders, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 96).
method('Entity', getRiding, 0, 0).
source(method('Entity', getRiding, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 87).
method('Entity', getRotation, 0, 0).
source(method('Entity', getRotation, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 28).
method('Entity', getStepHeight, 0, 0).
source(method('Entity', getStepHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 188).
method('Entity', getTicksExisted, 0, 0).
source(method('Entity', getTicksExisted, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 192).
method('Entity', getUUID, 0, 0).
source(method('Entity', getUUID, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 159).
method('Entity', getWidth, 0, 0).
source(method('Entity', getWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 112).
method('Entity', getWorld, 0, 0).
source(method('Entity', getWorld, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 232).
method('Entity', getX, 0, 0).
source(method('Entity', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 20).
method('Entity', getY, 0, 0).
source(method('Entity', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 22).
method('Entity', getYaw, 0, 0).
source(method('Entity', getYaw, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 56).
method('Entity', getZ, 0, 0).
source(method('Entity', getZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 24).
method('Entity', hasNoClip, 0, 0).
source(method('Entity', hasNoClip, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 190).
method('Entity', height, 0, 0).
source(method('Entity', height, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 119).
method('Entity', immuneToFire, 0, 0).
source(method('Entity', immuneToFire, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 196).
method('Entity', inLava, 0, 0).
source(method('Entity', inLava, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 210).
method('Entity', inWater, 0, 0).
source(method('Entity', inWater, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 198).
method('Entity', invisible, 0, 0).
source(method('Entity', invisible, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 226).
method('Entity', isBurning, 0, 0).
source(method('Entity', isBurning, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 230).
method('Entity', isCollided, 0, 0).
source(method('Entity', isCollided, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 184).
method('Entity', isDead, 0, 0).
source(method('Entity', isDead, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 105).
method('Entity', isImmuneToFire, 0, 0).
source(method('Entity', isImmuneToFire, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 196).
method('Entity', isInLava, 0, 0).
source(method('Entity', isInLava, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 210).
method('Entity', isInWater, 0, 0).
source(method('Entity', isInWater, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 198).
method('Entity', isInvisible, 0, 0).
source(method('Entity', isInvisible, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 226).
method('Entity', isOnGround, 0, 0).
source(method('Entity', isOnGround, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 182).
method('Entity', isOutsideBorder, 0, 0).
source(method('Entity', isOutsideBorder, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 228).
method('Entity', isSilent, 0, 0).
source(method('Entity', isSilent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 208).
method('Entity', isSneaking, 0, 0).
source(method('Entity', isSneaking, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 222).
method('Entity', isSprinting, 0, 0).
source(method('Entity', isSprinting, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 224).
method('Entity', isWet, 0, 0).
source(method('Entity', isWet, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 200).
method('Entity', lastX, 0, 0).
source(method('Entity', lastX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 30).
method('Entity', lastY, 0, 0).
source(method('Entity', lastY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 32).
method('Entity', lastZ, 0, 0).
source(method('Entity', lastZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 34).
method('Entity', lookVector, 0, 0).
source(method('Entity', lookVector, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 213).
method('Entity', maxInPortalTime, 0, 0).
source(method('Entity', maxInPortalTime, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 206).
method('Entity', mcValue, 0, 0).
source(method('Entity', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 19).
method('Entity', motionX, 0, 0).
source(method('Entity', motionX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 64).
method('Entity', motionY, 0, 0).
source(method('Entity', motionY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 72).
method('Entity', motionZ, 0, 0).
source(method('Entity', motionZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 80).
method('Entity', name, 0, 0).
source(method('Entity', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 136).
method('Entity', nameComponent, 0, 0).
source(method('Entity', nameComponent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 144).
method('Entity', onGround, 0, 0).
source(method('Entity', onGround, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 182).
method('Entity', outsideBorder, 0, 0).
source(method('Entity', outsideBorder, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 228).
method('Entity', pitch, 0, 0).
source(method('Entity', pitch, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 48).
method('Entity', pos, 0, 0).
source(method('Entity', pos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 26).
method('Entity', renderX, 0, 0).
source(method('Entity', renderX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 36).
method('Entity', renderY, 0, 0).
source(method('Entity', renderY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 38).
method('Entity', renderZ, 0, 0).
source(method('Entity', renderZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 40).
method('Entity', riders, 0, 0).
source(method('Entity', riders, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 96).
method('Entity', riding, 0, 0).
source(method('Entity', riding, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 87).
method('Entity', rotation, 0, 0).
source(method('Entity', rotation, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 28).
method('Entity', silent, 0, 0).
source(method('Entity', silent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 208).
method('Entity', sneaking, 0, 0).
source(method('Entity', sneaking, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 222).
method('Entity', sprinting, 0, 0).
source(method('Entity', sprinting, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 224).
method('Entity', stepHeight, 0, 0).
source(method('Entity', stepHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 188).
method('Entity', ticksExisted, 0, 0).
source(method('Entity', ticksExisted, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 192).
method('Entity', toString, 0, 0).
source(method('Entity', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 236).
method('Entity', wet, 0, 0).
source(method('Entity', wet, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 200).
method('Entity', width, 0, 0).
source(method('Entity', width, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 112).
method('Entity', world, 0, 0).
source(method('Entity', world, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 232).
method('Entity', x, 0, 0).
source(method('Entity', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 20).
method('Entity', y, 0, 0).
source(method('Entity', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 22).
method('Entity', yaw, 0, 0).
source(method('Entity', yaw, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 56).
method('Entity', z, 0, 0).
source(method('Entity', z, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 24).
returns('Entity', 'DimensionType', 'Entity.DimensionType').
source(returns('Entity', 'DimensionType', 'Entity.DimensionType'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 241).
returns('Entity', chunk, 'Chunk').
source(returns('Entity', chunk, 'Chunk'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 234).
returns('Entity', fromMC, 'Entity').
source(returns('Entity', fromMC, 'Entity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 252).
returns('Entity', getChunk, 'Chunk').
source(returns('Entity', getChunk, 'Chunk'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 234).
returns('Entity', getNameComponent, 'TextComponent').
source(returns('Entity', getNameComponent, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 144).
returns('Entity', getPos, 'BlockPos').
source(returns('Entity', getPos, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 26).
returns('Entity', getRiding, 'Entity').
source(returns('Entity', getRiding, 'Entity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 87).
returns('Entity', nameComponent, 'TextComponent').
source(returns('Entity', nameComponent, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 144).
returns('Entity', pos, 'BlockPos').
source(returns('Entity', pos, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 26).
returns('Entity', riding, 'Entity').
source(returns('Entity', riding, 'Entity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 87).
complete_owner('Entity').
source(complete_owner('Entity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 19).

% --- Entity.DimensionType (enum com.chattriggers.ctjs.api.entity.Entity.DimensionType) ---
extends('Entity.DimensionType', 'CTWrapper').
source(extends('Entity.DimensionType', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 241).
method('Entity.DimensionType', 'END', 0, 0).
source(method('Entity.DimensionType', 'END', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 246).
method('Entity.DimensionType', 'NETHER', 0, 0).
source(method('Entity.DimensionType', 'NETHER', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 245).
method('Entity.DimensionType', 'OVERWORLD', 0, 0).
source(method('Entity.DimensionType', 'OVERWORLD', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 244).
method('Entity.DimensionType', 'OVERWORLD_CAVES', 0, 0).
source(method('Entity.DimensionType', 'OVERWORLD_CAVES', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 247).
method('Entity.DimensionType', entries, 0, 0).
source(method('Entity.DimensionType', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 241).
method('Entity.DimensionType', getEntries, 0, 0).
source(method('Entity.DimensionType', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 241).
method('Entity.DimensionType', getMcValue, 0, 0).
source(method('Entity.DimensionType', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 242).
method('Entity.DimensionType', mcValue, 0, 0).
source(method('Entity.DimensionType', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 242).
method('Entity.DimensionType', valueOf, 1, 1).
source(method('Entity.DimensionType', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 241).
method('Entity.DimensionType', values, 0, 0).
source(method('Entity.DimensionType', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 241).
returns('Entity.DimensionType', 'END', 'Entity.DimensionType').
source(returns('Entity.DimensionType', 'END', 'Entity.DimensionType'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 246).
returns('Entity.DimensionType', 'NETHER', 'Entity.DimensionType').
source(returns('Entity.DimensionType', 'NETHER', 'Entity.DimensionType'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 245).
returns('Entity.DimensionType', 'OVERWORLD', 'Entity.DimensionType').
source(returns('Entity.DimensionType', 'OVERWORLD', 'Entity.DimensionType'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 244).
returns('Entity.DimensionType', 'OVERWORLD_CAVES', 'Entity.DimensionType').
source(returns('Entity.DimensionType', 'OVERWORLD_CAVES', 'Entity.DimensionType'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 247).
returns('Entity.DimensionType', valueOf, 'Entity.DimensionType').
source(returns('Entity.DimensionType', valueOf, 'Entity.DimensionType'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Entity.kt', 241).

% --- EventTrigger (class com.chattriggers.ctjs.api.triggers.EventTrigger) ---
extends('EventTrigger', 'Trigger').
source(extends('EventTrigger', 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/EventTrigger.kt', 5).
method('EventTrigger', triggerIfCanceled, 1, 1).
source(method('EventTrigger', triggerIfCanceled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/EventTrigger.kt', 15).
returns('EventTrigger', triggerIfCanceled, 'EventTrigger').
source(returns('EventTrigger', triggerIfCanceled, 'EventTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/EventTrigger.kt', 15).

% --- FileLib (object com.chattriggers.ctjs.api.client.FileLib) ---
method('FileLib', 'INSTANCE', 0, 0).
source(method('FileLib', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 12).
method('FileLib', append, 2, 3).
source(method('FileLib', append, 2, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 53).
method('FileLib', decodeBase64, 1, 1).
source(method('FileLib', decodeBase64, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 291).
method('FileLib', delete, 1, 2).
source(method('FileLib', delete, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 182).
method('FileLib', deleteDirectory, 1, 1).
source(method('FileLib', deleteDirectory, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 204).
method('FileLib', encodeBase64, 1, 1).
source(method('FileLib', encodeBase64, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 280).
method('FileLib', exists, 1, 2).
source(method('FileLib', exists, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 118).
method('FileLib', getUrlContent, 1, 2).
source(method('FileLib', getUrlContent, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 166).
method('FileLib', isDirectory, 1, 2).
source(method('FileLib', isDirectory, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 141).
method('FileLib', open, 1, 1).
source(method('FileLib', open, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 301).
method('FileLib', read, 1, 2).
source(method('FileLib', read, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 78).
method('FileLib', unzip, 2, 2).
source(method('FileLib', unzip, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 228).
method('FileLib', write, 2, 4).
source(method('FileLib', write, 2, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 23).
returns('FileLib', 'INSTANCE', 'FileLib').
source(returns('FileLib', 'INSTANCE', 'FileLib'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 12).
complete_owner('FileLib').
source(complete_owner('FileLib'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/FileLib.kt', 12).

% --- Gui (class com.chattriggers.ctjs.api.render.Gui) ---
method('Gui', addButton, 1, 5).
source(method('Gui', addButton, 1, 5), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 319).
method('Gui', clearButtons, 0, 0).
source(method('Gui', clearButtons, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 367).
method('Gui', getButtonEnabled, 1, 1).
source(method('Gui', getButtonEnabled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 385).
method('Gui', getButtonHeight, 1, 1).
source(method('Gui', getButtonHeight, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 411).
method('Gui', getButtonVisibility, 1, 1).
source(method('Gui', getButtonVisibility, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 372).
method('Gui', getButtonWidth, 1, 1).
source(method('Gui', getButtonWidth, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 398).
method('Gui', getButtonX, 1, 1).
source(method('Gui', getButtonX, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 424).
method('Gui', getButtonY, 1, 1).
source(method('Gui', getButtonY, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 437).
method('Gui', initScreen, 2, 2).
source(method('Gui', initScreen, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 216).
method('Gui', isOpen, 0, 0).
source(method('Gui', isOpen, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 45).
method('Gui', isPauseScreen, 0, 0).
source(method('Gui', isPauseScreen, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 309).
method('Gui', onClose, 0, 0).
source(method('Gui', onClose, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 40).
method('Gui', onDrawScreen, 4, 4).
source(method('Gui', onDrawScreen, 4, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 270).
method('Gui', onKeyPressed, 3, 3).
source(method('Gui', onKeyPressed, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 294).
method('Gui', onMouseClicked, 3, 3).
source(method('Gui', onMouseClicked, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 239).
method('Gui', onMouseDragged, 4, 4).
source(method('Gui', onMouseDragged, 4, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 257).
method('Gui', onMouseReleased, 3, 3).
source(method('Gui', onMouseReleased, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 249).
method('Gui', onScreenClose, 0, 0).
source(method('Gui', onScreenClose, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 231).
method('Gui', open, 0, 0).
source(method('Gui', open, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 36).
method('Gui', pauseScreen, 0, 0).
source(method('Gui', pauseScreen, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 309).
method('Gui', registerActionPerformed, 1, 1).
source(method('Gui', registerActionPerformed, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 143).
method('Gui', registerClicked, 1, 1).
source(method('Gui', registerClicked, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 73).
method('Gui', registerClosed, 1, 1).
source(method('Gui', registerClosed, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 167).
method('Gui', registerDraw, 1, 1).
source(method('Gui', registerDraw, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 58).
method('Gui', registerKeyTyped, 1, 1).
source(method('Gui', registerKeyTyped, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 99).
method('Gui', registerMouseDragged, 1, 1).
source(method('Gui', registerMouseDragged, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 115).
method('Gui', registerMouseReleased, 1, 1).
source(method('Gui', registerMouseReleased, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 130).
method('Gui', registerOpened, 1, 1).
source(method('Gui', registerOpened, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 155).
method('Gui', registerScrolled, 1, 1).
source(method('Gui', registerScrolled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 85).
method('Gui', removeButton, 1, 1).
source(method('Gui', removeButton, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 362).
method('Gui', setButtonEnabled, 2, 2).
source(method('Gui', setButtonEnabled, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 394).
method('Gui', setButtonHeight, 2, 2).
source(method('Gui', setButtonHeight, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 420).
method('Gui', setButtonLoc, 3, 3).
source(method('Gui', setButtonLoc, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 458).
method('Gui', setButtonText, 2, 2).
source(method('Gui', setButtonText, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 471).
method('Gui', setButtonVisibility, 2, 2).
source(method('Gui', setButtonVisibility, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 381).
method('Gui', setButtonWidth, 2, 2).
source(method('Gui', setButtonWidth, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 407).
method('Gui', setButtonX, 2, 2).
source(method('Gui', setButtonX, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 433).
method('Gui', setButtonY, 2, 2).
source(method('Gui', setButtonY, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 446).
method('Gui', setDoesPauseGame, 1, 1).
source(method('Gui', setDoesPauseGame, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 311).
method('Gui', setTooltip, 1, 1).
source(method('Gui', setTooltip, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 489).
method('Gui', unregisterActionPerformed, 0, 0).
source(method('Gui', unregisterActionPerformed, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 201).
method('Gui', unregisterClicked, 0, 0).
source(method('Gui', unregisterClicked, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 176).
method('Gui', unregisterClosed, 0, 0).
source(method('Gui', unregisterClosed, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 211).
method('Gui', unregisterDraw, 0, 0).
source(method('Gui', unregisterDraw, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 171).
method('Gui', unregisterKeyTyped, 0, 0).
source(method('Gui', unregisterKeyTyped, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 186).
method('Gui', unregisterMouseDragged, 0, 0).
source(method('Gui', unregisterMouseDragged, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 191).
method('Gui', unregisterMouseReleased, 0, 0).
source(method('Gui', unregisterMouseReleased, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 196).
method('Gui', unregisterOpened, 0, 0).
source(method('Gui', unregisterOpened, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 206).
method('Gui', unregisterScrolled, 0, 0).
source(method('Gui', unregisterScrolled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 181).
returns('Gui', clearButtons, 'Gui').
source(returns('Gui', clearButtons, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 367).
returns('Gui', registerActionPerformed, 'Gui').
source(returns('Gui', registerActionPerformed, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 143).
returns('Gui', registerClicked, 'Gui').
source(returns('Gui', registerClicked, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 73).
returns('Gui', registerClosed, 'Gui').
source(returns('Gui', registerClosed, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 167).
returns('Gui', registerDraw, 'Gui').
source(returns('Gui', registerDraw, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 58).
returns('Gui', registerKeyTyped, 'Gui').
source(returns('Gui', registerKeyTyped, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 99).
returns('Gui', registerMouseDragged, 'Gui').
source(returns('Gui', registerMouseDragged, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 115).
returns('Gui', registerMouseReleased, 'Gui').
source(returns('Gui', registerMouseReleased, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 130).
returns('Gui', registerOpened, 'Gui').
source(returns('Gui', registerOpened, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 155).
returns('Gui', registerScrolled, 'Gui').
source(returns('Gui', registerScrolled, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 85).
returns('Gui', removeButton, 'Gui').
source(returns('Gui', removeButton, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 362).
returns('Gui', setButtonEnabled, 'Gui').
source(returns('Gui', setButtonEnabled, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 394).
returns('Gui', setButtonHeight, 'Gui').
source(returns('Gui', setButtonHeight, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 420).
returns('Gui', setButtonLoc, 'Gui').
source(returns('Gui', setButtonLoc, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 458).
returns('Gui', setButtonVisibility, 'Gui').
source(returns('Gui', setButtonVisibility, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 381).
returns('Gui', setButtonWidth, 'Gui').
source(returns('Gui', setButtonWidth, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 407).
returns('Gui', setButtonX, 'Gui').
source(returns('Gui', setButtonX, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 433).
returns('Gui', setButtonY, 'Gui').
source(returns('Gui', setButtonY, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 446).
returns('Gui', setDoesPauseGame, 'Gui').
source(returns('Gui', setDoesPauseGame, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 311).
returns('Gui', unregisterActionPerformed, 'Gui').
source(returns('Gui', unregisterActionPerformed, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 201).
returns('Gui', unregisterClicked, 'Gui').
source(returns('Gui', unregisterClicked, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 176).
returns('Gui', unregisterClosed, 'Gui').
source(returns('Gui', unregisterClosed, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 211).
returns('Gui', unregisterDraw, 'Gui').
source(returns('Gui', unregisterDraw, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 171).
returns('Gui', unregisterKeyTyped, 'Gui').
source(returns('Gui', unregisterKeyTyped, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 186).
returns('Gui', unregisterMouseDragged, 'Gui').
source(returns('Gui', unregisterMouseDragged, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 191).
returns('Gui', unregisterMouseReleased, 'Gui').
source(returns('Gui', unregisterMouseReleased, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 196).
returns('Gui', unregisterOpened, 'Gui').
source(returns('Gui', unregisterOpened, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 206).
returns('Gui', unregisterScrolled, 'Gui').
source(returns('Gui', unregisterScrolled, 'Gui'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Gui.kt', 181).

% --- Image (class com.chattriggers.ctjs.api.render.Image) ---
method('Image', 'Companion', 0, 0).
source(method('Image', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 84).
method('Image', destroy, 0, 0).
source(method('Image', destroy, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 57).
method('Image', draw, 2, 4).
source(method('Image', draw, 2, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 65).
method('Image', fromAsset, 1, 1).
source(method('Image', fromAsset, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 106).
method('Image', fromFile, 1, 1).
source(method('Image', fromFile, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 92).
method('Image', fromUrl, 1, 2).
source(method('Image', fromUrl, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 114).
method('Image', getImage, 0, 0).
source(method('Image', getImage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 17).
method('Image', getTexture, 0, 0).
source(method('Image', getTexture, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 36).
method('Image', getTextureHeight, 0, 0).
source(method('Image', getTextureHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 34).
method('Image', getTextureWidth, 0, 0).
source(method('Image', getTextureWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 32).
method('Image', image, 0, 0).
source(method('Image', image, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 17).
method('Image', setImage, 1, 1).
source(method('Image', setImage, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 17).
method('Image', texture, 0, 0).
source(method('Image', texture, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 36).
method('Image', textureHeight, 0, 0).
source(method('Image', textureHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 34).
method('Image', textureWidth, 0, 0).
source(method('Image', textureWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 32).
returns('Image', draw, 'Image').
source(returns('Image', draw, 'Image'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 65).
returns('Image', fromAsset, 'Image').
source(returns('Image', fromAsset, 'Image'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 106).
returns('Image', fromFile, 'Image').
source(returns('Image', fromFile, 'Image'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 92).
returns('Image', fromUrl, 'Image').
source(returns('Image', fromUrl, 'Image'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 114).
complete_owner('Image').
source(complete_owner('Image'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Image.kt', 17).

% --- Inventory (class com.chattriggers.ctjs.api.inventory.Inventory) ---
method('Inventory', className, 0, 0).
source(method('Inventory', className, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 175).
method('Inventory', click, 1, 3).
source(method('Inventory', click, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 120).
method('Inventory', contains, 1, 1).
source(method('Inventory', contains, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 75).
method('Inventory', drag, 1, inf).
source(method('Inventory', drag, 1, inf), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 147).
method('Inventory', drop, 2, 2).
source(method('Inventory', drop, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 134).
method('Inventory', getClassName, 0, 0).
source(method('Inventory', getClassName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 175).
method('Inventory', getInventory, 0, 0).
source(method('Inventory', getInventory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 12).
method('Inventory', getItems, 0, 0).
source(method('Inventory', getItems, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 67).
method('Inventory', getName, 0, 0).
source(method('Inventory', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 167).
method('Inventory', getScreen, 0, 0).
source(method('Inventory', getScreen, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 13).
method('Inventory', getSize, 0, 0).
source(method('Inventory', getSize, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 32).
method('Inventory', getStackInSlot, 1, 1).
source(method('Inventory', getStackInSlot, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 40).
method('Inventory', getWindowId, 0, 0).
source(method('Inventory', getWindowId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 53).
method('Inventory', indexOf, 1, 1).
source(method('Inventory', indexOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 92).
method('Inventory', inventory, 0, 0).
source(method('Inventory', inventory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 12).
method('Inventory', isItemValidForSlot, 2, 2).
source(method('Inventory', isItemValidForSlot, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 62).
method('Inventory', isScreen, 0, 0).
source(method('Inventory', isScreen, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 109).
method('Inventory', items, 0, 0).
source(method('Inventory', items, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 67).
method('Inventory', name, 0, 0).
source(method('Inventory', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 167).
method('Inventory', screen, 0, 0).
source(method('Inventory', screen, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 13).
method('Inventory', size, 0, 0).
source(method('Inventory', size, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 32).
method('Inventory', toString, 0, 0).
source(method('Inventory', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 177).
method('Inventory', windowId, 0, 0).
source(method('Inventory', windowId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 53).
returns('Inventory', click, 'Inventory').
source(returns('Inventory', click, 'Inventory'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 120).
returns('Inventory', drag, 'Inventory').
source(returns('Inventory', drag, 'Inventory'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 147).
returns('Inventory', drop, 'Inventory').
source(returns('Inventory', drop, 'Inventory'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 134).
returns('Inventory', getName, 'TextComponent').
source(returns('Inventory', getName, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 167).
returns('Inventory', getStackInSlot, 'Item').
source(returns('Inventory', getStackInSlot, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 40).
returns('Inventory', name, 'TextComponent').
source(returns('Inventory', name, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 167).
complete_owner('Inventory').
source(complete_owner('Inventory'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Inventory.kt', 11).

% --- Item (class com.chattriggers.ctjs.api.inventory.Item) ---
extends('Item', 'CTWrapper').
source(extends('Item', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 29).
method('Item', 'Companion', 0, 0).
source(method('Item', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 172).
method('Item', 'NBT', 0, 0).
source(method('Item', 'NBT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 110).
method('Item', canHarvest, 1, 1).
source(method('Item', canHarvest, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 61).
method('Item', canPlaceOn, 1, 1).
source(method('Item', canPlaceOn, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 56).
method('Item', damage, 0, 0).
source(method('Item', damage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 70).
method('Item', damageable, 0, 0).
source(method('Item', damageable, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 72).
method('Item', draw, 0, 4).
source(method('Item', draw, 0, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 121).
method('Item', durability, 0, 0).
source(method('Item', durability, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 66).
method('Item', enchantable, 0, 0).
source(method('Item', enchantable, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 52).
method('Item', enchanted, 0, 0).
source(method('Item', enchanted, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 54).
method('Item', enchantments, 0, 0).
source(method('Item', enchantments, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 48).
method('Item', fromMC, 1, 1).
source(method('Item', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 174).
method('Item', getDamage, 0, 0).
source(method('Item', getDamage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 70).
method('Item', getDurability, 0, 0).
source(method('Item', getDurability, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 66).
method('Item', getEnchantments, 0, 0).
source(method('Item', getEnchantments, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 48).
method('Item', getLore, 0, 1).
source(method('Item', getLore, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 85).
method('Item', getMaxDamage, 0, 0).
source(method('Item', getMaxDamage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 68).
method('Item', getMcValue, 0, 0).
source(method('Item', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 29).
method('Item', getNBT, 0, 0).
source(method('Item', getNBT, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 110).
method('Item', getName, 0, 0).
source(method('Item', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 74).
method('Item', getStackSize, 0, 0).
source(method('Item', getStackSize, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 42).
method('Item', getType, 0, 0).
source(method('Item', getType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 30).
method('Item', isDamageable, 0, 0).
source(method('Item', isDamageable, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 72).
method('Item', isEnchantable, 0, 0).
source(method('Item', isEnchantable, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 52).
method('Item', isEnchanted, 0, 0).
source(method('Item', isEnchanted, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 54).
method('Item', lore, 0, 0).
source(method('Item', lore, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 85).
method('Item', maxDamage, 0, 0).
source(method('Item', maxDamage, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 68).
method('Item', mcValue, 0, 0).
source(method('Item', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 29).
method('Item', name, 0, 0).
source(method('Item', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 74).
method('Item', resetLore, 0, 0).
source(method('Item', resetLore, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 105).
method('Item', resetName, 0, 0).
source(method('Item', resetName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 80).
method('Item', setLore, 1, 1).
source(method('Item', setLore, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 98).
method('Item', setName, 1, 1).
source(method('Item', setName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 76).
method('Item', setStackSize, 1, 1).
source(method('Item', setStackSize, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 44).
method('Item', stackSize, 0, 0).
source(method('Item', stackSize, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 42).
method('Item', toString, 0, 0).
source(method('Item', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 170).
method('Item', type, 0, 0).
source(method('Item', type, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 30).
returns('Item', fromMC, 'Item').
source(returns('Item', fromMC, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 174).
returns('Item', getType, 'ItemType').
source(returns('Item', getType, 'ItemType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 30).
returns('Item', setName, 'Item').
source(returns('Item', setName, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 76).
returns('Item', setStackSize, 'Item').
source(returns('Item', setStackSize, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 44).
returns('Item', type, 'ItemType').
source(returns('Item', type, 'ItemType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 30).
complete_owner('Item').
source(complete_owner('Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Item.kt', 29).

% --- ItemType (class com.chattriggers.ctjs.api.inventory.ItemType) ---
extends('ItemType', 'CTWrapper').
source(extends('ItemType', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 13).
method('ItemType', 'Companion', 0, 0).
source(method('ItemType', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 38).
method('ItemType', asItem, 0, 0).
source(method('ItemType', asItem, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 36).
method('ItemType', fromMC, 1, 1).
source(method('ItemType', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 40).
method('ItemType', getId, 0, 0).
source(method('ItemType', getId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 30).
method('ItemType', getMcValue, 0, 0).
source(method('ItemType', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 13).
method('ItemType', getName, 0, 0).
source(method('ItemType', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 26).
method('ItemType', getNameComponent, 0, 0).
source(method('ItemType', getNameComponent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 28).
method('ItemType', getRegistryName, 0, 0).
source(method('ItemType', getRegistryName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 34).
method('ItemType', getTranslationKey, 0, 0).
source(method('ItemType', getTranslationKey, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 32).
method('ItemType', id, 0, 0).
source(method('ItemType', id, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 30).
method('ItemType', mcValue, 0, 0).
source(method('ItemType', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 13).
method('ItemType', name, 0, 0).
source(method('ItemType', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 26).
method('ItemType', nameComponent, 0, 0).
source(method('ItemType', nameComponent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 28).
method('ItemType', registryName, 0, 0).
source(method('ItemType', registryName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 34).
method('ItemType', translationKey, 0, 0).
source(method('ItemType', translationKey, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 32).
returns('ItemType', asItem, 'Item').
source(returns('ItemType', asItem, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 36).
returns('ItemType', fromMC, 'ItemType').
source(returns('ItemType', fromMC, 'ItemType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 40).
returns('ItemType', getNameComponent, 'TextComponent').
source(returns('ItemType', getNameComponent, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 28).
returns('ItemType', nameComponent, 'TextComponent').
source(returns('ItemType', nameComponent, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 28).
complete_owner('ItemType').
source(complete_owner('ItemType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/ItemType.kt', 13).

% --- ITriggerType (interface com.chattriggers.ctjs.api.triggers.ITriggerType) ---
method('ITriggerType', getName, 0, 0).
source(method('ITriggerType', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/TriggerType.kt', 6).
method('ITriggerType', name, 0, 0).
source(method('ITriggerType', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/TriggerType.kt', 6).
method('ITriggerType', triggerAll, 0, inf).
source(method('ITriggerType', triggerAll, 0, inf), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/TriggerType.kt', 8).
complete_owner('ITriggerType').
source(complete_owner('ITriggerType'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/TriggerType.kt', 5).

% --- KeyAction (class com.chattriggers.ctjs.api.inventory.action.KeyAction) ---
extends('KeyAction', 'Action').
source(extends('KeyAction', 'Action'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/KeyAction.kt', 5).
method('KeyAction', getKey, 0, 0).
source(method('KeyAction', getKey, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/KeyAction.kt', 8).
method('KeyAction', key, 0, 0).
source(method('KeyAction', key, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/KeyAction.kt', 8).
method('KeyAction', setKey, 1, 1).
source(method('KeyAction', setKey, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/KeyAction.kt', 16).
returns('KeyAction', setKey, 'KeyAction').
source(returns('KeyAction', setKey, 'KeyAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/KeyAction.kt', 16).
complete_owner('KeyAction').
source(complete_owner('KeyAction'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/action/KeyAction.kt', 5).

% --- KeyBind (class com.chattriggers.ctjs.api.client.KeyBind) ---
method('KeyBind', 'Companion', 0, 0).
source(method('KeyBind', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 179).
method('KeyBind', category, 0, 0).
source(method('KeyBind', category, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 163).
method('KeyBind', description, 0, 0).
source(method('KeyBind', description, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 149).
method('KeyBind', getCategory, 0, 0).
source(method('KeyBind', getCategory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 163).
method('KeyBind', getDescription, 0, 0).
source(method('KeyBind', getDescription, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 149).
method('KeyBind', getKeyCode, 0, 0).
source(method('KeyBind', getKeyCode, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 156).
method('KeyBind', isKeyDown, 0, 0).
source(method('KeyBind', isKeyDown, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 135).
method('KeyBind', isPressed, 0, 0).
source(method('KeyBind', isPressed, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 142).
method('KeyBind', keyCode, 0, 0).
source(method('KeyBind', keyCode, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 156).
method('KeyBind', keyDown, 0, 0).
source(method('KeyBind', keyDown, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 135).
method('KeyBind', pressed, 0, 0).
source(method('KeyBind', pressed, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 142).
method('KeyBind', registerKeyDown, 1, 1).
source(method('KeyBind', registerKeyDown, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 84).
method('KeyBind', registerKeyPress, 1, 1).
source(method('KeyBind', registerKeyPress, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 76).
method('KeyBind', registerKeyRelease, 1, 1).
source(method('KeyBind', registerKeyRelease, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 80).
method('KeyBind', setState, 1, 1).
source(method('KeyBind', setState, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 170).
method('KeyBind', toString, 0, 0).
source(method('KeyBind', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 173).
method('KeyBind', unregisterKeyDown, 0, 0).
source(method('KeyBind', unregisterKeyDown, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 98).
method('KeyBind', unregisterKeyPress, 0, 0).
source(method('KeyBind', unregisterKeyPress, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 88).
method('KeyBind', unregisterKeyRelease, 0, 0).
source(method('KeyBind', unregisterKeyRelease, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 93).
returns('KeyBind', registerKeyDown, 'KeyBind').
source(returns('KeyBind', registerKeyDown, 'KeyBind'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 84).
returns('KeyBind', registerKeyPress, 'KeyBind').
source(returns('KeyBind', registerKeyPress, 'KeyBind'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 76).
returns('KeyBind', registerKeyRelease, 'KeyBind').
source(returns('KeyBind', registerKeyRelease, 'KeyBind'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 80).
returns('KeyBind', unregisterKeyDown, 'KeyBind').
source(returns('KeyBind', unregisterKeyDown, 'KeyBind'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 98).
returns('KeyBind', unregisterKeyPress, 'KeyBind').
source(returns('KeyBind', unregisterKeyPress, 'KeyBind'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 88).
returns('KeyBind', unregisterKeyRelease, 'KeyBind').
source(returns('KeyBind', unregisterKeyRelease, 'KeyBind'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 93).
complete_owner('KeyBind').
source(complete_owner('KeyBind'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/KeyBind.kt', 18).

% --- LivingEntity (class com.chattriggers.ctjs.api.entity.LivingEntity) ---
extends('LivingEntity', 'Entity').
source(extends('LivingEntity', 'Entity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 11).
method('LivingEntity', 'HP', 0, 0).
source(method('LivingEntity', 'HP', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 31).
method('LivingEntity', absorption, 0, 0).
source(method('LivingEntity', absorption, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 35).
method('LivingEntity', activePotionEffects, 0, 0).
source(method('LivingEntity', activePotionEffects, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 12).
method('LivingEntity', age, 0, 0).
source(method('LivingEntity', age, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 37).
method('LivingEntity', armorValue, 0, 0).
source(method('LivingEntity', armorValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 39).
method('LivingEntity', canSeeEntity, 1, 1).
source(method('LivingEntity', canSeeEntity, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 16).
method('LivingEntity', getAbsorption, 0, 0).
source(method('LivingEntity', getAbsorption, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 35).
method('LivingEntity', getActivePotionEffects, 0, 0).
source(method('LivingEntity', getActivePotionEffects, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 12).
method('LivingEntity', getAge, 0, 0).
source(method('LivingEntity', getAge, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 37).
method('LivingEntity', getArmorValue, 0, 0).
source(method('LivingEntity', getArmorValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 39).
method('LivingEntity', getHP, 0, 0).
source(method('LivingEntity', getHP, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 31).
method('LivingEntity', getMaxHP, 0, 0).
source(method('LivingEntity', getMaxHP, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 33).
method('LivingEntity', getMcValue, 0, 0).
source(method('LivingEntity', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 11).
method('LivingEntity', getStackInSlot, 1, 1).
source(method('LivingEntity', getStackInSlot, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 27).
method('LivingEntity', isPotionActive, 1, 1).
source(method('LivingEntity', isPotionActive, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 41).
method('LivingEntity', maxHP, 0, 0).
source(method('LivingEntity', maxHP, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 33).
method('LivingEntity', mcValue, 0, 0).
source(method('LivingEntity', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 11).
returns('LivingEntity', getStackInSlot, 'Item').
source(returns('LivingEntity', getStackInSlot, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 27).
complete_owner('LivingEntity').
source(complete_owner('LivingEntity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/LivingEntity.kt', 11).

% --- MathLib (object com.chattriggers.ctjs.api.client.MathLib) ---
method('MathLib', 'INSTANCE', 0, 0).
source(method('MathLib', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/MathLib.kt', 3).
method('MathLib', clamp, 3, 3).
source(method('MathLib', clamp, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/client/MathLib.kt', 41).
method('MathLib', clampFloat, 3, 3).
source(method('MathLib', clampFloat, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/client/MathLib.kt', 28).
method('MathLib', map, 5, 5).
source(method('MathLib', map, 5, 5), 'src/main/kotlin/com/chattriggers/ctjs/api/client/MathLib.kt', 15).
returns('MathLib', 'INSTANCE', 'MathLib').
source(returns('MathLib', 'INSTANCE', 'MathLib'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/MathLib.kt', 3).
complete_owner('MathLib').
source(complete_owner('MathLib'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/MathLib.kt', 3).

% --- NBT (object com.chattriggers.ctjs.api.inventory.nbt.NBT) ---
method('NBT', 'INSTANCE', 0, 0).
source(method('NBT', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBT.kt', 11).
method('NBT', parse, 1, 2).
source(method('NBT', parse, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBT.kt', 30).
method('NBT', toArray, 1, 1).
source(method('NBT', toArray, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBT.kt', 50).
method('NBT', toObject, 1, 1).
source(method('NBT', toObject, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBT.kt', 47).
returns('NBT', 'INSTANCE', 'NBT').
source(returns('NBT', 'INSTANCE', 'NBT'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBT.kt', 11).
returns('NBT', parse, 'NBTBase').
source(returns('NBT', parse, 'NBTBase'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBT.kt', 30).
complete_owner('NBT').
source(complete_owner('NBT'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBT.kt', 11).

% --- NBTBase (class com.chattriggers.ctjs.api.inventory.nbt.NBTBase) ---
extends('NBTBase', 'CTWrapper').
source(extends('NBTBase', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 11).
method('NBTBase', 'Companion', 0, 0).
source(method('NBTBase', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 40).
method('NBTBase', copy, 0, 0).
source(method('NBTBase', copy, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 21).
method('NBTBase', equals, 1, 1).
source(method('NBTBase', equals, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 34).
method('NBTBase', fromMC, 1, 1).
source(method('NBTBase', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 42).
method('NBTBase', getId, 0, 0).
source(method('NBTBase', getId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 15).
method('NBTBase', getMcValue, 0, 0).
source(method('NBTBase', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 11).
method('NBTBase', hasNoTags, 0, 0).
source(method('NBTBase', hasNoTags, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 26).
method('NBTBase', hasTags, 0, 0).
source(method('NBTBase', hasTags, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 32).
method('NBTBase', hashCode, 0, 0).
source(method('NBTBase', hashCode, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 36).
method('NBTBase', id, 0, 0).
source(method('NBTBase', id, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 15).
method('NBTBase', mcValue, 0, 0).
source(method('NBTBase', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 11).
method('NBTBase', toString, 0, 0).
source(method('NBTBase', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 38).
returns('NBTBase', fromMC, 'NBTBase').
source(returns('NBTBase', fromMC, 'NBTBase'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 42).
complete_owner('NBTBase').
source(complete_owner('NBTBase'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTBase.kt', 11).

% --- NBTTagCompound (class com.chattriggers.ctjs.api.inventory.nbt.NBTTagCompound) ---
extends('NBTTagCompound', 'NBTBase').
source(extends('NBTTagCompound', 'NBTBase'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 12).
method('NBTTagCompound', 'NBTDataType', 0, 0).
source(method('NBTTagCompound', 'NBTDataType', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 19).
method('NBTTagCompound', get, 1, 3).
source(method('NBTTagCompound', get, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 63).
method('NBTTagCompound', getBoolean, 1, 1).
source(method('NBTTagCompound', getBoolean, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 57).
method('NBTTagCompound', getByte, 1, 1).
source(method('NBTTagCompound', getByte, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 39).
method('NBTTagCompound', getByteArray, 1, 1).
source(method('NBTTagCompound', getByteArray, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 53).
method('NBTTagCompound', getCompoundTag, 1, 1).
source(method('NBTTagCompound', getCompoundTag, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 59).
method('NBTTagCompound', getDouble, 1, 1).
source(method('NBTTagCompound', getDouble, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 49).
method('NBTTagCompound', getFloat, 1, 1).
source(method('NBTTagCompound', getFloat, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 47).
method('NBTTagCompound', getIntArray, 1, 1).
source(method('NBTTagCompound', getIntArray, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 55).
method('NBTTagCompound', getInteger, 1, 1).
source(method('NBTTagCompound', getInteger, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 43).
method('NBTTagCompound', getKeySet, 0, 0).
source(method('NBTTagCompound', getKeySet, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 16).
method('NBTTagCompound', getLong, 1, 1).
source(method('NBTTagCompound', getLong, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 45).
method('NBTTagCompound', getMcValue, 0, 0).
source(method('NBTTagCompound', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 12).
method('NBTTagCompound', getShort, 1, 1).
source(method('NBTTagCompound', getShort, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 41).
method('NBTTagCompound', getString, 1, 1).
source(method('NBTTagCompound', getString, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 51).
method('NBTTagCompound', getTag, 1, 1).
source(method('NBTTagCompound', getTag, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 35).
method('NBTTagCompound', getTagId, 1, 1).
source(method('NBTTagCompound', getTagId, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 37).
method('NBTTagCompound', getTagList, 1, 1).
source(method('NBTTagCompound', getTagList, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 61).
method('NBTTagCompound', getTagMap, 0, 0).
source(method('NBTTagCompound', getTagMap, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 13).
method('NBTTagCompound', keySet, 0, 0).
source(method('NBTTagCompound', keySet, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 16).
method('NBTTagCompound', mcValue, 0, 0).
source(method('NBTTagCompound', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 12).
method('NBTTagCompound', putLongArray, 2, 2).
source(method('NBTTagCompound', putLongArray, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 145).
method('NBTTagCompound', removeTag, 1, 1).
source(method('NBTTagCompound', removeTag, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 167).
method('NBTTagCompound', set, 2, 2).
source(method('NBTTagCompound', set, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 149).
method('NBTTagCompound', setBoolean, 2, 2).
source(method('NBTTagCompound', setBoolean, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 105).
method('NBTTagCompound', setByte, 2, 2).
source(method('NBTTagCompound', setByte, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 109).
method('NBTTagCompound', setByteArray, 2, 2).
source(method('NBTTagCompound', setByteArray, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 137).
method('NBTTagCompound', setDouble, 2, 2).
source(method('NBTTagCompound', setDouble, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 129).
method('NBTTagCompound', setFloat, 2, 2).
source(method('NBTTagCompound', setFloat, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 125).
method('NBTTagCompound', setIntArray, 2, 2).
source(method('NBTTagCompound', setIntArray, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 141).
method('NBTTagCompound', setInteger, 2, 2).
source(method('NBTTagCompound', setInteger, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 117).
method('NBTTagCompound', setLong, 2, 2).
source(method('NBTTagCompound', setLong, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 121).
method('NBTTagCompound', setNBTBase, 2, 2).
source(method('NBTTagCompound', setNBTBase, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 99).
method('NBTTagCompound', setShort, 2, 2).
source(method('NBTTagCompound', setShort, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 113).
method('NBTTagCompound', setString, 2, 2).
source(method('NBTTagCompound', setString, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 133).
method('NBTTagCompound', tagMap, 0, 0).
source(method('NBTTagCompound', tagMap, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 13).
method('NBTTagCompound', toObject, 0, 0).
source(method('NBTTagCompound', toObject, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 171).
returns('NBTTagCompound', 'NBTDataType', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound', 'NBTDataType', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 19).
returns('NBTTagCompound', getCompoundTag, 'NBTTagCompound').
source(returns('NBTTagCompound', getCompoundTag, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 59).
returns('NBTTagCompound', getTag, 'NBTBase').
source(returns('NBTTagCompound', getTag, 'NBTBase'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 35).
returns('NBTTagCompound', getTagList, 'NBTTagList').
source(returns('NBTTagCompound', getTagList, 'NBTTagList'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 61).
returns('NBTTagCompound', putLongArray, 'NBTTagCompound').
source(returns('NBTTagCompound', putLongArray, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 145).
returns('NBTTagCompound', removeTag, 'NBTTagCompound').
source(returns('NBTTagCompound', removeTag, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 167).
returns('NBTTagCompound', set, 'NBTTagCompound').
source(returns('NBTTagCompound', set, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 149).
returns('NBTTagCompound', setBoolean, 'NBTTagCompound').
source(returns('NBTTagCompound', setBoolean, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 105).
returns('NBTTagCompound', setByte, 'NBTTagCompound').
source(returns('NBTTagCompound', setByte, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 109).
returns('NBTTagCompound', setByteArray, 'NBTTagCompound').
source(returns('NBTTagCompound', setByteArray, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 137).
returns('NBTTagCompound', setDouble, 'NBTTagCompound').
source(returns('NBTTagCompound', setDouble, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 129).
returns('NBTTagCompound', setFloat, 'NBTTagCompound').
source(returns('NBTTagCompound', setFloat, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 125).
returns('NBTTagCompound', setIntArray, 'NBTTagCompound').
source(returns('NBTTagCompound', setIntArray, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 141).
returns('NBTTagCompound', setInteger, 'NBTTagCompound').
source(returns('NBTTagCompound', setInteger, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 117).
returns('NBTTagCompound', setLong, 'NBTTagCompound').
source(returns('NBTTagCompound', setLong, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 121).
returns('NBTTagCompound', setShort, 'NBTTagCompound').
source(returns('NBTTagCompound', setShort, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 113).
returns('NBTTagCompound', setString, 'NBTTagCompound').
source(returns('NBTTagCompound', setString, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 133).
complete_owner('NBTTagCompound').
source(complete_owner('NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 12).

% --- NBTTagCompound.NBTDataType (enum com.chattriggers.ctjs.api.inventory.nbt.NBTTagCompound.NBTDataType) ---
method('NBTTagCompound.NBTDataType', 'BOOLEAN', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'BOOLEAN', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 30).
method('NBTTagCompound.NBTDataType', 'BYTE', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'BYTE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 20).
method('NBTTagCompound.NBTDataType', 'BYTE_ARRAY', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'BYTE_ARRAY', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 27).
method('NBTTagCompound.NBTDataType', 'COMPOUND_TAG', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'COMPOUND_TAG', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 31).
method('NBTTagCompound.NBTDataType', 'DOUBLE', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'DOUBLE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 25).
method('NBTTagCompound.NBTDataType', 'FLOAT', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'FLOAT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 24).
method('NBTTagCompound.NBTDataType', 'INTEGER', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'INTEGER', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 22).
method('NBTTagCompound.NBTDataType', 'INT_ARRAY', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'INT_ARRAY', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 28).
method('NBTTagCompound.NBTDataType', 'LONG', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'LONG', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 23).
method('NBTTagCompound.NBTDataType', 'LONG_ARRAY', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'LONG_ARRAY', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 29).
method('NBTTagCompound.NBTDataType', 'SHORT', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'SHORT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 21).
method('NBTTagCompound.NBTDataType', 'STRING', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'STRING', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 26).
method('NBTTagCompound.NBTDataType', 'TAG_LIST', 0, 0).
source(method('NBTTagCompound.NBTDataType', 'TAG_LIST', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 32).
method('NBTTagCompound.NBTDataType', entries, 0, 0).
source(method('NBTTagCompound.NBTDataType', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 19).
method('NBTTagCompound.NBTDataType', getEntries, 0, 0).
source(method('NBTTagCompound.NBTDataType', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 19).
method('NBTTagCompound.NBTDataType', valueOf, 1, 1).
source(method('NBTTagCompound.NBTDataType', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 19).
method('NBTTagCompound.NBTDataType', values, 0, 0).
source(method('NBTTagCompound.NBTDataType', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 19).
returns('NBTTagCompound.NBTDataType', 'BOOLEAN', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'BOOLEAN', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 30).
returns('NBTTagCompound.NBTDataType', 'BYTE', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'BYTE', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 20).
returns('NBTTagCompound.NBTDataType', 'BYTE_ARRAY', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'BYTE_ARRAY', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 27).
returns('NBTTagCompound.NBTDataType', 'COMPOUND_TAG', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'COMPOUND_TAG', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 31).
returns('NBTTagCompound.NBTDataType', 'DOUBLE', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'DOUBLE', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 25).
returns('NBTTagCompound.NBTDataType', 'FLOAT', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'FLOAT', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 24).
returns('NBTTagCompound.NBTDataType', 'INTEGER', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'INTEGER', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 22).
returns('NBTTagCompound.NBTDataType', 'INT_ARRAY', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'INT_ARRAY', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 28).
returns('NBTTagCompound.NBTDataType', 'LONG', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'LONG', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 23).
returns('NBTTagCompound.NBTDataType', 'LONG_ARRAY', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'LONG_ARRAY', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 29).
returns('NBTTagCompound.NBTDataType', 'SHORT', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'SHORT', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 21).
returns('NBTTagCompound.NBTDataType', 'STRING', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'STRING', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 26).
returns('NBTTagCompound.NBTDataType', 'TAG_LIST', 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', 'TAG_LIST', 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 32).
returns('NBTTagCompound.NBTDataType', valueOf, 'NBTTagCompound.NBTDataType').
source(returns('NBTTagCompound.NBTDataType', valueOf, 'NBTTagCompound.NBTDataType'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagCompound.kt', 19).

% --- NBTTagList (class com.chattriggers.ctjs.api.inventory.nbt.NBTTagList) ---
extends('NBTTagList', 'NBTBase').
source(extends('NBTTagList', 'NBTBase'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 8).
method('NBTTagList', appendTag, 1, 1).
source(method('NBTTagList', appendTag, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 12).
method('NBTTagList', get, 1, 2).
source(method('NBTTagList', get, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 50).
method('NBTTagList', getCompoundTagAt, 1, 1).
source(method('NBTTagList', getCompoundTagAt, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 44).
method('NBTTagList', getDoubleAt, 1, 1).
source(method('NBTTagList', getDoubleAt, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 38).
method('NBTTagList', getFloatAt, 1, 1).
source(method('NBTTagList', getFloatAt, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 36).
method('NBTTagList', getIntArrayAt, 1, 1).
source(method('NBTTagList', getIntArrayAt, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 46).
method('NBTTagList', getIntAt, 1, 1).
source(method('NBTTagList', getIntAt, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 34).
method('NBTTagList', getListAt, 1, 1).
source(method('NBTTagList', getListAt, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 42).
method('NBTTagList', getLongArrayAt, 1, 1).
source(method('NBTTagList', getLongArrayAt, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 48).
method('NBTTagList', getMcValue, 0, 0).
source(method('NBTTagList', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 8).
method('NBTTagList', getShortAt, 1, 1).
source(method('NBTTagList', getShortAt, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 32).
method('NBTTagList', getStringTagAt, 1, 1).
source(method('NBTTagList', getStringTagAt, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 40).
method('NBTTagList', getTagCount, 0, 0).
source(method('NBTTagList', getTagCount, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 9).
method('NBTTagList', insertTag, 2, 2).
source(method('NBTTagList', insertTag, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 24).
method('NBTTagList', mcValue, 0, 0).
source(method('NBTTagList', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 8).
method('NBTTagList', removeTag, 1, 1).
source(method('NBTTagList', removeTag, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 30).
method('NBTTagList', set, 2, 2).
source(method('NBTTagList', set, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 18).
method('NBTTagList', tagCount, 0, 0).
source(method('NBTTagList', tagCount, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 9).
method('NBTTagList', toArray, 0, 0).
source(method('NBTTagList', toArray, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 65).
returns('NBTTagList', getCompoundTagAt, 'NBTTagCompound').
source(returns('NBTTagList', getCompoundTagAt, 'NBTTagCompound'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 44).
returns('NBTTagList', getListAt, 'NBTTagList').
source(returns('NBTTagList', getListAt, 'NBTTagList'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 42).
complete_owner('NBTTagList').
source(complete_owner('NBTTagList'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/nbt/NBTTagList.kt', 8).

% --- PacketTrigger (class com.chattriggers.ctjs.api.triggers.PacketTrigger) ---
extends('PacketTrigger', 'ClassFilterTrigger').
source(extends('PacketTrigger', 'ClassFilterTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ClassFilterTrigger.kt', 68).

% --- Particle (class com.chattriggers.ctjs.api.entity.Particle) ---
extends('Particle', 'CTWrapper').
source(extends('Particle', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 10).
method('Particle', age, 0, 0).
source(method('Particle', age, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 46).
method('Particle', color, 0, 0).
source(method('Particle', color, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 104).
method('Particle', dead, 0, 0).
source(method('Particle', dead, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 47).
method('Particle', getAge, 0, 0).
source(method('Particle', getAge, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 46).
method('Particle', getColor, 0, 0).
source(method('Particle', getColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 104).
method('Particle', getDead, 0, 0).
source(method('Particle', getDead, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 47).
method('Particle', getLastX, 0, 0).
source(method('Particle', getLastX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 17).
method('Particle', getLastY, 0, 0).
source(method('Particle', getLastY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 20).
method('Particle', getLastZ, 0, 0).
source(method('Particle', getLastZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 23).
method('Particle', getMcValue, 0, 0).
source(method('Particle', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 10).
method('Particle', getMotionX, 0, 0).
source(method('Particle', getMotionX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 31).
method('Particle', getMotionY, 0, 0).
source(method('Particle', getMotionY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 34).
method('Particle', getMotionZ, 0, 0).
source(method('Particle', getMotionZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 37).
method('Particle', getRenderX, 0, 0).
source(method('Particle', getRenderX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 27).
method('Particle', getRenderY, 0, 0).
source(method('Particle', getRenderY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 28).
method('Particle', getRenderZ, 0, 0).
source(method('Particle', getRenderZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 29).
method('Particle', getX, 0, 0).
source(method('Particle', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 13).
method('Particle', getY, 0, 0).
source(method('Particle', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 14).
method('Particle', getZ, 0, 0).
source(method('Particle', getZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 15).
method('Particle', lastX, 0, 0).
source(method('Particle', lastX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 17).
method('Particle', lastY, 0, 0).
source(method('Particle', lastY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 20).
method('Particle', lastZ, 0, 0).
source(method('Particle', lastZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 23).
method('Particle', mcValue, 0, 0).
source(method('Particle', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 10).
method('Particle', motionX, 0, 0).
source(method('Particle', motionX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 31).
method('Particle', motionY, 0, 0).
source(method('Particle', motionY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 34).
method('Particle', motionZ, 0, 0).
source(method('Particle', motionZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 37).
method('Particle', remove, 0, 0).
source(method('Particle', remove, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 119).
method('Particle', renderX, 0, 0).
source(method('Particle', renderX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 27).
method('Particle', renderY, 0, 0).
source(method('Particle', renderY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 28).
method('Particle', renderZ, 0, 0).
source(method('Particle', renderZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 29).
method('Particle', scale, 1, 1).
source(method('Particle', scale, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 51).
method('Particle', setAge, 1, 1).
source(method('Particle', setAge, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 46).
method('Particle', setAlpha, 1, 1).
source(method('Particle', setAlpha, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 94).
method('Particle', setColor, 1, 4).
source(method('Particle', setColor, 1, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 62).
method('Particle', setDead, 1, 1).
source(method('Particle', setDead, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 47).
method('Particle', setLastX, 1, 1).
source(method('Particle', setLastX, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 17).
method('Particle', setLastY, 1, 1).
source(method('Particle', setLastY, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 20).
method('Particle', setLastZ, 1, 1).
source(method('Particle', setLastZ, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 23).
method('Particle', setMaxAge, 1, 1).
source(method('Particle', setMaxAge, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 115).
method('Particle', setMotionX, 1, 1).
source(method('Particle', setMotionX, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 31).
method('Particle', setMotionY, 1, 1).
source(method('Particle', setMotionY, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 34).
method('Particle', setMotionZ, 1, 1).
source(method('Particle', setMotionZ, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 37).
method('Particle', setX, 1, 1).
source(method('Particle', setX, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 13).
method('Particle', setY, 1, 1).
source(method('Particle', setY, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 14).
method('Particle', setZ, 1, 1).
source(method('Particle', setZ, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 15).
method('Particle', toString, 0, 0).
source(method('Particle', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 123).
method('Particle', x, 0, 0).
source(method('Particle', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 13).
method('Particle', y, 0, 0).
source(method('Particle', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 14).
method('Particle', z, 0, 0).
source(method('Particle', z, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 15).
returns('Particle', remove, 'Particle').
source(returns('Particle', remove, 'Particle'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 119).
returns('Particle', scale, 'Particle').
source(returns('Particle', scale, 'Particle'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 51).
returns('Particle', setAlpha, 'Particle').
source(returns('Particle', setAlpha, 'Particle'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 94).
returns('Particle', setMaxAge, 'Particle').
source(returns('Particle', setMaxAge, 'Particle'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 115).
complete_owner('Particle').
source(complete_owner('Particle'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Particle.kt', 10).

% --- Player (object com.chattriggers.ctjs.api.client.Player) ---
method('Player', 'ArmorWrapper', 0, 0).
source(method('Player', 'ArmorWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 352).
method('Player', 'HP', 0, 0).
source(method('Player', 'HP', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 141).
method('Player', 'INSTANCE', 0, 0).
source(method('Player', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 25).
method('Player', 'UUID', 0, 0).
source(method('Player', 'UUID', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 138).
method('Player', 'XPLevel', 0, 0).
source(method('Player', 'XPLevel', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 165).
method('Player', 'XPProgress', 0, 0).
source(method('Player', 'XPProgress', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 168).
method('Player', activePotionEffects, 0, 0).
source(method('Player', activePotionEffects, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 238).
method('Player', airLevel, 0, 0).
source(method('Player', airLevel, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 162).
method('Player', armor, 0, 0).
source(method('Player', armor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 30).
method('Player', armorPoints, 0, 0).
source(method('Player', armorPoints, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 150).
method('Player', asPlayerMP, 0, 0).
source(method('Player', asPlayerMP, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 45).
method('Player', biome, 0, 0).
source(method('Player', biome, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 171).
method('Player', container, 0, 0).
source(method('Player', container, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 338).
method('Player', displayName, 0, 0).
source(method('Player', displayName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 309).
method('Player', draw, 1, 1).
source(method('Player', draw, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 347).
method('Player', facing, 0, 0).
source(method('Player', facing, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 213).
method('Player', flying, 0, 0).
source(method('Player', flying, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 201).
method('Player', getActivePotionEffects, 0, 0).
source(method('Player', getActivePotionEffects, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 238).
method('Player', getAirLevel, 0, 0).
source(method('Player', getAirLevel, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 162).
method('Player', getArmorPoints, 0, 0).
source(method('Player', getArmorPoints, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 150).
method('Player', getBiome, 0, 0).
source(method('Player', getBiome, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 171).
method('Player', getContainer, 0, 0).
source(method('Player', getContainer, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 338).
method('Player', getDisplayName, 0, 0).
source(method('Player', getDisplayName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 309).
method('Player', getHP, 0, 0).
source(method('Player', getHP, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 141).
method('Player', getHeldItem, 0, 1).
source(method('Player', getHeldItem, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 273).
method('Player', getHeldItemIndex, 0, 0).
source(method('Player', getHeldItemIndex, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 293).
method('Player', getHunger, 0, 0).
source(method('Player', getHunger, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 144).
method('Player', getInventory, 0, 0).
source(method('Player', getInventory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 301).
method('Player', getLastX, 0, 0).
source(method('Player', getLastX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 63).
method('Player', getLastY, 0, 0).
source(method('Player', getLastY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 66).
method('Player', getLastZ, 0, 0).
source(method('Player', getLastZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 69).
method('Player', getLightLevel, 0, 0).
source(method('Player', getLightLevel, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 184).
method('Player', getMotionX, 0, 0).
source(method('Player', getMotionX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 87).
method('Player', getMotionY, 0, 0).
source(method('Player', getMotionY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 96).
method('Player', getMotionZ, 0, 0).
source(method('Player', getMotionZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 105).
method('Player', getName, 0, 0).
source(method('Player', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 129).
method('Player', getPitch, 0, 0).
source(method('Player', getPitch, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 113).
method('Player', getPlayer, 0, 0).
source(method('Player', getPlayer, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 39).
method('Player', getPos, 0, 0).
source(method('Player', getPos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 57).
method('Player', getRenderX, 0, 0).
source(method('Player', getRenderX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 72).
method('Player', getRenderY, 0, 0).
source(method('Player', getRenderY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 75).
method('Player', getRenderZ, 0, 0).
source(method('Player', getRenderZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 78).
method('Player', getRotation, 0, 0).
source(method('Player', getRotation, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 60).
method('Player', getSaturation, 0, 0).
source(method('Player', getSaturation, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 147).
method('Player', getTeam, 0, 0).
source(method('Player', getTeam, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 42).
method('Player', getUUID, 0, 0).
source(method('Player', getUUID, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 138).
method('Player', getX, 0, 0).
source(method('Player', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 48).
method('Player', getXPLevel, 0, 0).
source(method('Player', getXPLevel, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 165).
method('Player', getXPProgress, 0, 0).
source(method('Player', getXPProgress, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 168).
method('Player', getY, 0, 0).
source(method('Player', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 51).
method('Player', getYaw, 0, 0).
source(method('Player', getYaw, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 121).
method('Player', getZ, 0, 0).
source(method('Player', getZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 54).
method('Player', heldItem, 0, 0).
source(method('Player', heldItem, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 273).
method('Player', heldItemIndex, 0, 0).
source(method('Player', heldItemIndex, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 293).
method('Player', hunger, 0, 0).
source(method('Player', hunger, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 144).
method('Player', inventory, 0, 0).
source(method('Player', inventory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 301).
method('Player', isFlying, 0, 0).
source(method('Player', isFlying, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 201).
method('Player', isMoving, 0, 0).
source(method('Player', isMoving, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 187).
method('Player', isSleeping, 0, 0).
source(method('Player', isSleeping, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 204).
method('Player', isSneaking, 0, 0).
source(method('Player', isSneaking, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 190).
method('Player', isSprinting, 0, 0).
source(method('Player', isSprinting, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 193).
method('Player', lastX, 0, 0).
source(method('Player', lastX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 63).
method('Player', lastY, 0, 0).
source(method('Player', lastY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 66).
method('Player', lastZ, 0, 0).
source(method('Player', lastZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 69).
method('Player', lightLevel, 0, 0).
source(method('Player', lightLevel, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 184).
method('Player', lookingAt, 0, 0).
source(method('Player', lookingAt, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 249).
method('Player', motionX, 0, 0).
source(method('Player', motionX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 87).
method('Player', motionY, 0, 0).
source(method('Player', motionY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 96).
method('Player', motionZ, 0, 0).
source(method('Player', motionZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 105).
method('Player', moving, 0, 0).
source(method('Player', moving, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 187).
method('Player', name, 0, 0).
source(method('Player', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 129).
method('Player', pitch, 0, 0).
source(method('Player', pitch, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 113).
method('Player', player, 0, 0).
source(method('Player', player, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 39).
method('Player', pos, 0, 0).
source(method('Player', pos, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 57).
method('Player', renderX, 0, 0).
source(method('Player', renderX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 72).
method('Player', renderY, 0, 0).
source(method('Player', renderY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 75).
method('Player', renderZ, 0, 0).
source(method('Player', renderZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 78).
method('Player', rotation, 0, 0).
source(method('Player', rotation, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 60).
method('Player', saturation, 0, 0).
source(method('Player', saturation, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 147).
method('Player', setHeldItemIndex, 1, 1).
source(method('Player', setHeldItemIndex, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 283).
method('Player', setNametagName, 1, 1).
source(method('Player', setNametagName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 328).
method('Player', setTabDisplayName, 1, 1).
source(method('Player', setTabDisplayName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 317).
method('Player', sleeping, 0, 0).
source(method('Player', sleeping, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 204).
method('Player', sneaking, 0, 0).
source(method('Player', sneaking, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 190).
method('Player', sprinting, 0, 0).
source(method('Player', sprinting, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 193).
method('Player', team, 0, 0).
source(method('Player', team, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 42).
method('Player', toMC, 0, 0).
source(method('Player', toMC, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 27).
method('Player', x, 0, 0).
source(method('Player', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 48).
method('Player', y, 0, 0).
source(method('Player', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 51).
method('Player', yaw, 0, 0).
source(method('Player', yaw, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 121).
method('Player', z, 0, 0).
source(method('Player', z, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 54).
returns('Player', 'ArmorWrapper', 'Player.ArmorWrapper').
source(returns('Player', 'ArmorWrapper', 'Player.ArmorWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 352).
returns('Player', 'INSTANCE', 'Player').
source(returns('Player', 'INSTANCE', 'Player'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 25).
returns('Player', armor, 'Player.ArmorWrapper').
source(returns('Player', armor, 'Player.ArmorWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 30).
returns('Player', asPlayerMP, 'PlayerMP').
source(returns('Player', asPlayerMP, 'PlayerMP'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 45).
returns('Player', container, 'Inventory').
source(returns('Player', container, 'Inventory'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 338).
returns('Player', displayName, 'TextComponent').
source(returns('Player', displayName, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 309).
returns('Player', draw, 'Player').
source(returns('Player', draw, 'Player'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 347).
returns('Player', getContainer, 'Inventory').
source(returns('Player', getContainer, 'Inventory'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 338).
returns('Player', getDisplayName, 'TextComponent').
source(returns('Player', getDisplayName, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 309).
returns('Player', getHeldItem, 'Item').
source(returns('Player', getHeldItem, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 273).
returns('Player', getInventory, 'Inventory').
source(returns('Player', getInventory, 'Inventory'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 301).
returns('Player', getPos, 'BlockPos').
source(returns('Player', getPos, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 57).
returns('Player', getTeam, 'Team').
source(returns('Player', getTeam, 'Team'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 42).
returns('Player', heldItem, 'Item').
source(returns('Player', heldItem, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 273).
returns('Player', inventory, 'Inventory').
source(returns('Player', inventory, 'Inventory'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 301).
returns('Player', pos, 'BlockPos').
source(returns('Player', pos, 'BlockPos'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 57).
returns('Player', team, 'Team').
source(returns('Player', team, 'Team'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 42).
complete_owner('Player').
source(complete_owner('Player'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 25).

% --- Player.ArmorWrapper (class com.chattriggers.ctjs.api.client.Player.ArmorWrapper) ---
method('Player.ArmorWrapper', boots, 0, 0).
source(method('Player.ArmorWrapper', boots, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 371).
method('Player.ArmorWrapper', chestplate, 0, 0).
source(method('Player.ArmorWrapper', chestplate, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 361).
method('Player.ArmorWrapper', getBoots, 0, 0).
source(method('Player.ArmorWrapper', getBoots, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 371).
method('Player.ArmorWrapper', getChestplate, 0, 0).
source(method('Player.ArmorWrapper', getChestplate, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 361).
method('Player.ArmorWrapper', getHelmet, 0, 0).
source(method('Player.ArmorWrapper', getHelmet, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 356).
method('Player.ArmorWrapper', getLeggings, 0, 0).
source(method('Player.ArmorWrapper', getLeggings, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 366).
method('Player.ArmorWrapper', helmet, 0, 0).
source(method('Player.ArmorWrapper', helmet, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 356).
method('Player.ArmorWrapper', leggings, 0, 0).
source(method('Player.ArmorWrapper', leggings, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 366).
returns('Player.ArmorWrapper', boots, 'Item').
source(returns('Player.ArmorWrapper', boots, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 371).
returns('Player.ArmorWrapper', chestplate, 'Item').
source(returns('Player.ArmorWrapper', chestplate, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 361).
returns('Player.ArmorWrapper', getBoots, 'Item').
source(returns('Player.ArmorWrapper', getBoots, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 371).
returns('Player.ArmorWrapper', getChestplate, 'Item').
source(returns('Player.ArmorWrapper', getChestplate, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 361).
returns('Player.ArmorWrapper', getHelmet, 'Item').
source(returns('Player.ArmorWrapper', getHelmet, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 356).
returns('Player.ArmorWrapper', getLeggings, 'Item').
source(returns('Player.ArmorWrapper', getLeggings, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 366).
returns('Player.ArmorWrapper', helmet, 'Item').
source(returns('Player.ArmorWrapper', helmet, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 356).
returns('Player.ArmorWrapper', leggings, 'Item').
source(returns('Player.ArmorWrapper', leggings, 'Item'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 366).
complete_owner('Player.ArmorWrapper').
source(complete_owner('Player.ArmorWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Player.kt', 352).

% --- PlayerInteraction (class com.chattriggers.ctjs.api.entity.PlayerInteraction) ---
method('PlayerInteraction', 'AttackBlock', 0, 0).
source(method('PlayerInteraction', 'AttackBlock', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 6).
method('PlayerInteraction', 'AttackEntity', 0, 0).
source(method('PlayerInteraction', 'AttackEntity', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 7).
method('PlayerInteraction', 'BreakBlock', 0, 0).
source(method('PlayerInteraction', 'BreakBlock', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 8).
method('PlayerInteraction', 'UseBlock', 0, 0).
source(method('PlayerInteraction', 'UseBlock', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 9).
method('PlayerInteraction', 'UseEntity', 0, 0).
source(method('PlayerInteraction', 'UseEntity', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 10).
method('PlayerInteraction', 'UseItem', 0, 0).
source(method('PlayerInteraction', 'UseItem', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 11).
method('PlayerInteraction', getMainHand, 0, 0).
source(method('PlayerInteraction', getMainHand, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 5).
method('PlayerInteraction', getName, 0, 0).
source(method('PlayerInteraction', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 5).
method('PlayerInteraction', mainHand, 0, 0).
source(method('PlayerInteraction', mainHand, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 5).
method('PlayerInteraction', name, 0, 0).
source(method('PlayerInteraction', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 5).
method('PlayerInteraction', toString, 0, 0).
source(method('PlayerInteraction', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 13).
returns('PlayerInteraction', 'AttackBlock', 'PlayerInteraction.AttackBlock').
source(returns('PlayerInteraction', 'AttackBlock', 'PlayerInteraction.AttackBlock'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 6).
returns('PlayerInteraction', 'AttackEntity', 'PlayerInteraction.AttackEntity').
source(returns('PlayerInteraction', 'AttackEntity', 'PlayerInteraction.AttackEntity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 7).
returns('PlayerInteraction', 'BreakBlock', 'PlayerInteraction.BreakBlock').
source(returns('PlayerInteraction', 'BreakBlock', 'PlayerInteraction.BreakBlock'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 8).
returns('PlayerInteraction', 'UseBlock', 'PlayerInteraction.UseBlock').
source(returns('PlayerInteraction', 'UseBlock', 'PlayerInteraction.UseBlock'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 9).
returns('PlayerInteraction', 'UseEntity', 'PlayerInteraction.UseEntity').
source(returns('PlayerInteraction', 'UseEntity', 'PlayerInteraction.UseEntity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 10).
returns('PlayerInteraction', 'UseItem', 'PlayerInteraction.UseItem').
source(returns('PlayerInteraction', 'UseItem', 'PlayerInteraction.UseItem'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 11).
complete_owner('PlayerInteraction').
source(complete_owner('PlayerInteraction'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 5).

% --- PlayerInteraction.AttackBlock (object com.chattriggers.ctjs.api.entity.PlayerInteraction.AttackBlock) ---
method('PlayerInteraction.AttackBlock', 'INSTANCE', 0, 0).
source(method('PlayerInteraction.AttackBlock', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 6).
returns('PlayerInteraction.AttackBlock', 'INSTANCE', 'PlayerInteraction.AttackBlock').
source(returns('PlayerInteraction.AttackBlock', 'INSTANCE', 'PlayerInteraction.AttackBlock'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 6).
complete_owner('PlayerInteraction.AttackBlock').
source(complete_owner('PlayerInteraction.AttackBlock'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 6).

% --- PlayerInteraction.AttackEntity (object com.chattriggers.ctjs.api.entity.PlayerInteraction.AttackEntity) ---
method('PlayerInteraction.AttackEntity', 'INSTANCE', 0, 0).
source(method('PlayerInteraction.AttackEntity', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 7).
returns('PlayerInteraction.AttackEntity', 'INSTANCE', 'PlayerInteraction.AttackEntity').
source(returns('PlayerInteraction.AttackEntity', 'INSTANCE', 'PlayerInteraction.AttackEntity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 7).
complete_owner('PlayerInteraction.AttackEntity').
source(complete_owner('PlayerInteraction.AttackEntity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 7).

% --- PlayerInteraction.BreakBlock (object com.chattriggers.ctjs.api.entity.PlayerInteraction.BreakBlock) ---
method('PlayerInteraction.BreakBlock', 'INSTANCE', 0, 0).
source(method('PlayerInteraction.BreakBlock', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 8).
returns('PlayerInteraction.BreakBlock', 'INSTANCE', 'PlayerInteraction.BreakBlock').
source(returns('PlayerInteraction.BreakBlock', 'INSTANCE', 'PlayerInteraction.BreakBlock'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 8).
complete_owner('PlayerInteraction.BreakBlock').
source(complete_owner('PlayerInteraction.BreakBlock'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 8).

% --- PlayerInteraction.UseBlock (class com.chattriggers.ctjs.api.entity.PlayerInteraction.UseBlock) ---
extends('PlayerInteraction.UseBlock', 'PlayerInteraction').
source(extends('PlayerInteraction.UseBlock', 'PlayerInteraction'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 9).
complete_owner('PlayerInteraction.UseBlock').
source(complete_owner('PlayerInteraction.UseBlock'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 9).

% --- PlayerInteraction.UseEntity (class com.chattriggers.ctjs.api.entity.PlayerInteraction.UseEntity) ---
extends('PlayerInteraction.UseEntity', 'PlayerInteraction').
source(extends('PlayerInteraction.UseEntity', 'PlayerInteraction'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 10).
complete_owner('PlayerInteraction.UseEntity').
source(complete_owner('PlayerInteraction.UseEntity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 10).

% --- PlayerInteraction.UseItem (class com.chattriggers.ctjs.api.entity.PlayerInteraction.UseItem) ---
extends('PlayerInteraction.UseItem', 'PlayerInteraction').
source(extends('PlayerInteraction.UseItem', 'PlayerInteraction'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 11).
complete_owner('PlayerInteraction.UseItem').
source(complete_owner('PlayerInteraction.UseItem'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerInteraction.kt', 11).

% --- PlayerMP (class com.chattriggers.ctjs.api.entity.PlayerMP) ---
extends('PlayerMP', 'LivingEntity').
source(extends('PlayerMP', 'LivingEntity'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 14).
method('PlayerMP', displayName, 0, 0).
source(method('PlayerMP', displayName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 30).
method('PlayerMP', draw, 1, 1).
source(method('PlayerMP', draw, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 52).
method('PlayerMP', getDisplayName, 0, 0).
source(method('PlayerMP', getDisplayName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 30).
method('PlayerMP', getMcValue, 0, 0).
source(method('PlayerMP', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 14).
method('PlayerMP', getPing, 0, 0).
source(method('PlayerMP', getPing, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 17).
method('PlayerMP', getTeam, 0, 0).
source(method('PlayerMP', getTeam, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 21).
method('PlayerMP', isSpectator, 0, 0).
source(method('PlayerMP', isSpectator, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 15).
method('PlayerMP', mcValue, 0, 0).
source(method('PlayerMP', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 14).
method('PlayerMP', ping, 0, 0).
source(method('PlayerMP', ping, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 17).
method('PlayerMP', setNametagName, 1, 1).
source(method('PlayerMP', setNametagName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 42).
method('PlayerMP', setTabDisplayName, 1, 1).
source(method('PlayerMP', setTabDisplayName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 32).
method('PlayerMP', spectator, 0, 0).
source(method('PlayerMP', spectator, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 15).
method('PlayerMP', team, 0, 0).
source(method('PlayerMP', team, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 21).
returns('PlayerMP', draw, 'PlayerMP').
source(returns('PlayerMP', draw, 'PlayerMP'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 52).
returns('PlayerMP', getTeam, 'Team').
source(returns('PlayerMP', getTeam, 'Team'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 21).
returns('PlayerMP', team, 'Team').
source(returns('PlayerMP', team, 'Team'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 21).
complete_owner('PlayerMP').
source(complete_owner('PlayerMP'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/PlayerMP.kt', 14).

% --- PotionEffect (class com.chattriggers.ctjs.api.world.PotionEffect) ---
method('PotionEffect', ambient, 0, 0).
source(method('PotionEffect', ambient, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 35).
method('PotionEffect', amplifier, 0, 0).
source(method('PotionEffect', amplifier, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 29).
method('PotionEffect', duration, 0, 0).
source(method('PotionEffect', duration, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 31).
method('PotionEffect', effect, 0, 0).
source(method('PotionEffect', effect, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 10).
method('PotionEffect', getAmbient, 0, 0).
source(method('PotionEffect', getAmbient, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 35).
method('PotionEffect', getAmplifier, 0, 0).
source(method('PotionEffect', getAmplifier, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 29).
method('PotionEffect', getDuration, 0, 0).
source(method('PotionEffect', getDuration, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 31).
method('PotionEffect', getEffect, 0, 0).
source(method('PotionEffect', getEffect, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 10).
method('PotionEffect', getId, 0, 0).
source(method('PotionEffect', getId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 33).
method('PotionEffect', getLocalizedName, 0, 0).
source(method('PotionEffect', getLocalizedName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 27).
method('PotionEffect', getName, 0, 0).
source(method('PotionEffect', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 20).
method('PotionEffect', getShowsParticles, 0, 0).
source(method('PotionEffect', getShowsParticles, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 39).
method('PotionEffect', getType, 0, 0).
source(method('PotionEffect', getType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 14).
method('PotionEffect', id, 0, 0).
source(method('PotionEffect', id, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 33).
method('PotionEffect', infinite, 0, 0).
source(method('PotionEffect', infinite, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 37).
method('PotionEffect', isInfinite, 0, 0).
source(method('PotionEffect', isInfinite, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 37).
method('PotionEffect', localizedName, 0, 0).
source(method('PotionEffect', localizedName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 27).
method('PotionEffect', name, 0, 0).
source(method('PotionEffect', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 20).
method('PotionEffect', showsParticles, 0, 0).
source(method('PotionEffect', showsParticles, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 39).
method('PotionEffect', toString, 0, 0).
source(method('PotionEffect', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 41).
method('PotionEffect', type, 0, 0).
source(method('PotionEffect', type, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 14).
returns('PotionEffect', getType, 'PotionEffectType').
source(returns('PotionEffect', getType, 'PotionEffectType'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 14).
returns('PotionEffect', type, 'PotionEffectType').
source(returns('PotionEffect', type, 'PotionEffectType'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 14).
complete_owner('PotionEffect').
source(complete_owner('PotionEffect'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffect.kt', 10).

% --- PotionEffectType (class com.chattriggers.ctjs.api.world.PotionEffectType) ---
method('PotionEffectType', category, 0, 0).
source(method('PotionEffectType', category, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 32).
method('PotionEffectType', color, 0, 0).
source(method('PotionEffectType', color, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 37).
method('PotionEffectType', getCategory, 0, 0).
source(method('PotionEffectType', getCategory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 32).
method('PotionEffectType', getColor, 0, 0).
source(method('PotionEffectType', getColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 37).
method('PotionEffectType', getName, 0, 0).
source(method('PotionEffectType', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 27).
method('PotionEffectType', getRawId, 0, 0).
source(method('PotionEffectType', getRawId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 12).
method('PotionEffectType', getTranslationKey, 0, 0).
source(method('PotionEffectType', getTranslationKey, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 22).
method('PotionEffectType', getType, 0, 0).
source(method('PotionEffectType', getType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 8).
method('PotionEffectType', instant, 0, 0).
source(method('PotionEffectType', instant, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 17).
method('PotionEffectType', isInstant, 0, 0).
source(method('PotionEffectType', isInstant, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 17).
method('PotionEffectType', name, 0, 0).
source(method('PotionEffectType', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 27).
method('PotionEffectType', rawId, 0, 0).
source(method('PotionEffectType', rawId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 12).
method('PotionEffectType', translationKey, 0, 0).
source(method('PotionEffectType', translationKey, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 22).
method('PotionEffectType', type, 0, 0).
source(method('PotionEffectType', type, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 8).
returns('PotionEffectType', getName, 'TextComponent').
source(returns('PotionEffectType', getName, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 27).
returns('PotionEffectType', name, 'TextComponent').
source(returns('PotionEffectType', name, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 27).
complete_owner('PotionEffectType').
source(complete_owner('PotionEffectType'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/PotionEffectType.kt', 8).

% --- Rectangle (class com.chattriggers.ctjs.api.render.Rectangle) ---
method('Rectangle', color, 0, 0).
source(method('Rectangle', color, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 16).
method('Rectangle', draw, 0, 0).
source(method('Rectangle', draw, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 82).
method('Rectangle', getColor, 0, 0).
source(method('Rectangle', getColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 16).
method('Rectangle', getHeight, 0, 0).
source(method('Rectangle', getHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 32).
method('Rectangle', getOutline, 0, 0).
source(method('Rectangle', getOutline, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 64).
method('Rectangle', getOutlineColor, 0, 0).
source(method('Rectangle', getOutlineColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 68).
method('Rectangle', getShadowColor, 0, 0).
source(method('Rectangle', getShadowColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 54).
method('Rectangle', getShadowOffset, 0, 0).
source(method('Rectangle', getShadowOffset, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 40).
method('Rectangle', getShadowOffsetX, 0, 0).
source(method('Rectangle', getShadowOffsetX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 42).
method('Rectangle', getShadowOffsetY, 0, 0).
source(method('Rectangle', getShadowOffsetY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 44).
method('Rectangle', getThickness, 0, 0).
source(method('Rectangle', getThickness, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 72).
method('Rectangle', getWidth, 0, 0).
source(method('Rectangle', getWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 28).
method('Rectangle', getX, 0, 0).
source(method('Rectangle', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 20).
method('Rectangle', getY, 0, 0).
source(method('Rectangle', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 24).
method('Rectangle', height, 0, 0).
source(method('Rectangle', height, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 32).
method('Rectangle', isShadow, 0, 0).
source(method('Rectangle', isShadow, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 36).
method('Rectangle', outline, 0, 0).
source(method('Rectangle', outline, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 64).
method('Rectangle', outlineColor, 0, 0).
source(method('Rectangle', outlineColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 68).
method('Rectangle', setColor, 1, 1).
source(method('Rectangle', setColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 18).
method('Rectangle', setHeight, 1, 1).
source(method('Rectangle', setHeight, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 34).
method('Rectangle', setOutline, 1, 2).
source(method('Rectangle', setOutline, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 66).
method('Rectangle', setOutlineColor, 1, 1).
source(method('Rectangle', setOutlineColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 70).
method('Rectangle', setShadow, 1, 3).
source(method('Rectangle', setShadow, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 38).
method('Rectangle', setShadowColor, 1, 1).
source(method('Rectangle', setShadowColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 56).
method('Rectangle', setShadowOffset, 2, 2).
source(method('Rectangle', setShadowOffset, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 46).
method('Rectangle', setShadowOffsetX, 1, 1).
source(method('Rectangle', setShadowOffsetX, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 50).
method('Rectangle', setShadowOffsetY, 1, 1).
source(method('Rectangle', setShadowOffsetY, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 52).
method('Rectangle', setThickness, 1, 1).
source(method('Rectangle', setThickness, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 74).
method('Rectangle', setWidth, 1, 1).
source(method('Rectangle', setWidth, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 30).
method('Rectangle', setX, 1, 1).
source(method('Rectangle', setX, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 22).
method('Rectangle', setY, 1, 1).
source(method('Rectangle', setY, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 26).
method('Rectangle', shadow, 0, 0).
source(method('Rectangle', shadow, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 36).
method('Rectangle', shadowColor, 0, 0).
source(method('Rectangle', shadowColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 54).
method('Rectangle', shadowOffset, 0, 0).
source(method('Rectangle', shadowOffset, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 40).
method('Rectangle', shadowOffsetX, 0, 0).
source(method('Rectangle', shadowOffsetX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 42).
method('Rectangle', shadowOffsetY, 0, 0).
source(method('Rectangle', shadowOffsetY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 44).
method('Rectangle', thickness, 0, 0).
source(method('Rectangle', thickness, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 72).
method('Rectangle', width, 0, 0).
source(method('Rectangle', width, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 28).
method('Rectangle', x, 0, 0).
source(method('Rectangle', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 20).
method('Rectangle', y, 0, 0).
source(method('Rectangle', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 24).
returns('Rectangle', draw, 'Rectangle').
source(returns('Rectangle', draw, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 82).
returns('Rectangle', getShadowOffset, 'Vec2f').
source(returns('Rectangle', getShadowOffset, 'Vec2f'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 40).
returns('Rectangle', setColor, 'Rectangle').
source(returns('Rectangle', setColor, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 18).
returns('Rectangle', setHeight, 'Rectangle').
source(returns('Rectangle', setHeight, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 34).
returns('Rectangle', setOutline, 'Rectangle').
source(returns('Rectangle', setOutline, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 66).
returns('Rectangle', setOutlineColor, 'Rectangle').
source(returns('Rectangle', setOutlineColor, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 70).
returns('Rectangle', setShadow, 'Rectangle').
source(returns('Rectangle', setShadow, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 38).
returns('Rectangle', setShadowColor, 'Rectangle').
source(returns('Rectangle', setShadowColor, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 56).
returns('Rectangle', setShadowOffset, 'Rectangle').
source(returns('Rectangle', setShadowOffset, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 46).
returns('Rectangle', setShadowOffsetX, 'Rectangle').
source(returns('Rectangle', setShadowOffsetX, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 50).
returns('Rectangle', setShadowOffsetY, 'Rectangle').
source(returns('Rectangle', setShadowOffsetY, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 52).
returns('Rectangle', setThickness, 'Rectangle').
source(returns('Rectangle', setThickness, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 74).
returns('Rectangle', setWidth, 'Rectangle').
source(returns('Rectangle', setWidth, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 30).
returns('Rectangle', setX, 'Rectangle').
source(returns('Rectangle', setX, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 22).
returns('Rectangle', setY, 'Rectangle').
source(returns('Rectangle', setY, 'Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 26).
returns('Rectangle', shadowOffset, 'Vec2f').
source(returns('Rectangle', shadowOffset, 'Vec2f'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 40).
complete_owner('Rectangle').
source(complete_owner('Rectangle'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Rectangle.kt', 5).

% --- RegularTrigger (class com.chattriggers.ctjs.api.triggers.RegularTrigger) ---
extends('RegularTrigger', 'Trigger').
source(extends('RegularTrigger', 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/RegularTrigger.kt', 4).

% --- RenderBlockEntityTrigger (class com.chattriggers.ctjs.api.triggers.RenderBlockEntityTrigger) ---
extends('RenderBlockEntityTrigger', 'ClassFilterTrigger').
source(extends('RenderBlockEntityTrigger', 'ClassFilterTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ClassFilterTrigger.kt', 60).

% --- RenderEntityTrigger (class com.chattriggers.ctjs.api.triggers.RenderEntityTrigger) ---
extends('RenderEntityTrigger', 'ClassFilterTrigger').
source(extends('RenderEntityTrigger', 'ClassFilterTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/ClassFilterTrigger.kt', 52).

% --- Renderer (object com.chattriggers.ctjs.api.render.Renderer) ---
method('Renderer', 'AQUA', 0, 0).
source(method('Renderer', 'AQUA', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 93).
method('Renderer', 'BLACK', 0, 0).
source(method('Renderer', 'BLACK', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 60).
method('Renderer', 'BLUE', 0, 0).
source(method('Renderer', 'BLUE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 87).
method('Renderer', 'DARK_AQUA', 0, 0).
source(method('Renderer', 'DARK_AQUA', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 69).
method('Renderer', 'DARK_BLUE', 0, 0).
source(method('Renderer', 'DARK_BLUE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 63).
method('Renderer', 'DARK_GRAY', 0, 0).
source(method('Renderer', 'DARK_GRAY', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 84).
method('Renderer', 'DARK_GREEN', 0, 0).
source(method('Renderer', 'DARK_GREEN', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 66).
method('Renderer', 'DARK_PURPLE', 0, 0).
source(method('Renderer', 'DARK_PURPLE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 75).
method('Renderer', 'DARK_RED', 0, 0).
source(method('Renderer', 'DARK_RED', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 72).
method('Renderer', 'DrawMode', 0, 0).
source(method('Renderer', 'DrawMode', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 755).
method('Renderer', 'GOLD', 0, 0).
source(method('Renderer', 'GOLD', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 78).
method('Renderer', 'GRAY', 0, 0).
source(method('Renderer', 'GRAY', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 81).
method('Renderer', 'GREEN', 0, 0).
source(method('Renderer', 'GREEN', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 90).
method('Renderer', 'INSTANCE', 0, 0).
source(method('Renderer', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 36).
method('Renderer', 'LIGHT_PURPLE', 0, 0).
source(method('Renderer', 'LIGHT_PURPLE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 99).
method('Renderer', 'RED', 0, 0).
source(method('Renderer', 'RED', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 96).
method('Renderer', 'RenderSnippet', 0, 0).
source(method('Renderer', 'RenderSnippet', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 790).
method('Renderer', 'ScreenWrapper', 0, 0).
source(method('Renderer', 'ScreenWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 807).
method('Renderer', 'VertexFormat', 0, 0).
source(method('Renderer', 'VertexFormat', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 771).
method('Renderer', 'WHITE', 0, 0).
source(method('Renderer', 'WHITE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 105).
method('Renderer', 'YELLOW', 0, 0).
source(method('Renderer', 'YELLOW', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 102).
method('Renderer', begin, 0, 3).
source(method('Renderer', begin, 0, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 297).
method('Renderer', bindTexture, 1, 2).
source(method('Renderer', bindTexture, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 216).
method('Renderer', blendFunc, 1, 1).
source(method('Renderer', blendFunc, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 202).
method('Renderer', color, 1, 4).
source(method('Renderer', color, 1, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 108).
method('Renderer', colorize, 3, 4).
source(method('Renderer', colorize, 3, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 266).
method('Renderer', colorized, 0, 0).
source(method('Renderer', colorized, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 40).
method('Renderer', deleteTexture, 1, 1).
source(method('Renderer', deleteTexture, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 221).
method('Renderer', depthFunc, 1, 1).
source(method('Renderer', depthFunc, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 190).
method('Renderer', depthMask, 1, 1).
source(method('Renderer', depthMask, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 193).
method('Renderer', disableBlend, 0, 0).
source(method('Renderer', disableBlend, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 196).
method('Renderer', disableCull, 0, 0).
source(method('Renderer', disableCull, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 172).
method('Renderer', disableDepth, 0, 0).
source(method('Renderer', disableDepth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 184).
method('Renderer', disableLighting, 0, 0).
source(method('Renderer', disableLighting, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 178).
method('Renderer', draw, 0, 0).
source(method('Renderer', draw, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 426).
method('Renderer', drawCircle, 5, 5).
source(method('Renderer', drawCircle, 5, 5), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 482).
method('Renderer', drawImage, 5, 5).
source(method('Renderer', drawImage, 5, 5), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 562).
method('Renderer', drawLine, 6, 6).
source(method('Renderer', drawLine, 6, 6), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 461).
method('Renderer', drawPlayer, 1, 1).
source(method('Renderer', drawPlayer, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 602).
method('Renderer', drawRect, 5, 5).
source(method('Renderer', drawRect, 5, 5), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 445).
method('Renderer', drawString, 4, 6).
source(method('Renderer', drawString, 4, 6), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 514).
method('Renderer', drawStringWithShadow, 4, 5).
source(method('Renderer', drawStringWithShadow, 4, 5), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 547).
method('Renderer', enableBlend, 0, 0).
source(method('Renderer', enableBlend, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 199).
method('Renderer', enableCull, 0, 0).
source(method('Renderer', enableCull, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 175).
method('Renderer', enableDepth, 0, 0).
source(method('Renderer', enableDepth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 187).
method('Renderer', enableLighting, 0, 0).
source(method('Renderer', enableLighting, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 181).
method('Renderer', fixAlpha, 1, 1).
source(method('Renderer', fixAlpha, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 280).
method('Renderer', fontRenderer, 0, 0).
source(method('Renderer', fontRenderer, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 136).
method('Renderer', getColor, 3, 4).
source(method('Renderer', getColor, 3, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 146).
method('Renderer', getFontRenderer, 0, 0).
source(method('Renderer', getFontRenderer, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 136).
method('Renderer', getPartialTicks, 0, 0).
source(method('Renderer', getPartialTicks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 56).
method('Renderer', getRainbow, 1, 2).
source(method('Renderer', getRainbow, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 155).
method('Renderer', getRainbowColors, 1, 2).
source(method('Renderer', getRainbowColors, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 164).
method('Renderer', getRenderManager, 0, 0).
source(method('Renderer', getRenderManager, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 139).
method('Renderer', getRenderPos, 3, 3).
source(method('Renderer', getRenderPos, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 436).
method('Renderer', getStringWidth, 1, 1).
source(method('Renderer', getStringWidth, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 142).
method('Renderer', light, 2, 2).
source(method('Renderer', light, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 407).
method('Renderer', lineWidth, 1, 1).
source(method('Renderer', lineWidth, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 418).
method('Renderer', multiply, 1, 1).
source(method('Renderer', multiply, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 260).
method('Renderer', normal, 3, 3).
source(method('Renderer', normal, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 383).
method('Renderer', overlay, 2, 2).
source(method('Renderer', overlay, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 395).
method('Renderer', partialTicks, 0, 0).
source(method('Renderer', partialTicks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 56).
method('Renderer', popMatrix, 0, 0).
source(method('Renderer', popMatrix, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 235).
method('Renderer', pos, 2, 3).
source(method('Renderer', pos, 2, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 315).
method('Renderer', pushMatrix, 0, 1).
source(method('Renderer', pushMatrix, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 227).
method('Renderer', renderManager, 0, 0).
source(method('Renderer', renderManager, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 139).
method('Renderer', rotate, 1, 4).
source(method('Renderer', rotate, 1, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 255).
method('Renderer', scale, 1, 3).
source(method('Renderer', scale, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 249).
method('Renderer', screen, 0, 0).
source(method('Renderer', screen, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 52).
method('Renderer', tex, 2, 2).
source(method('Renderer', tex, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 328).
method('Renderer', translate, 2, 3).
source(method('Renderer', translate, 2, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 243).
method('Renderer', tryBlendFuncSeparate, 4, 4).
source(method('Renderer', tryBlendFuncSeparate, 4, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 205).
returns('Renderer', 'DrawMode', 'Renderer.DrawMode').
source(returns('Renderer', 'DrawMode', 'Renderer.DrawMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 755).
returns('Renderer', 'INSTANCE', 'Renderer').
source(returns('Renderer', 'INSTANCE', 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 36).
returns('Renderer', 'RenderSnippet', 'Renderer.RenderSnippet').
source(returns('Renderer', 'RenderSnippet', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 790).
returns('Renderer', 'ScreenWrapper', 'Renderer.ScreenWrapper').
source(returns('Renderer', 'ScreenWrapper', 'Renderer.ScreenWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 807).
returns('Renderer', 'VertexFormat', 'Renderer.VertexFormat').
source(returns('Renderer', 'VertexFormat', 'Renderer.VertexFormat'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 771).
returns('Renderer', begin, 'Renderer').
source(returns('Renderer', begin, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 297).
returns('Renderer', bindTexture, 'Renderer').
source(returns('Renderer', bindTexture, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 216).
returns('Renderer', blendFunc, 'Renderer').
source(returns('Renderer', blendFunc, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 202).
returns('Renderer', deleteTexture, 'Renderer').
source(returns('Renderer', deleteTexture, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 221).
returns('Renderer', depthFunc, 'Renderer').
source(returns('Renderer', depthFunc, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 190).
returns('Renderer', depthMask, 'Renderer').
source(returns('Renderer', depthMask, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 193).
returns('Renderer', disableBlend, 'Renderer').
source(returns('Renderer', disableBlend, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 196).
returns('Renderer', disableCull, 'Renderer').
source(returns('Renderer', disableCull, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 172).
returns('Renderer', disableDepth, 'Renderer').
source(returns('Renderer', disableDepth, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 184).
returns('Renderer', disableLighting, 'Renderer').
source(returns('Renderer', disableLighting, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 178).
returns('Renderer', drawRect, 'Renderer').
source(returns('Renderer', drawRect, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 445).
returns('Renderer', enableBlend, 'Renderer').
source(returns('Renderer', enableBlend, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 199).
returns('Renderer', enableCull, 'Renderer').
source(returns('Renderer', enableCull, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 175).
returns('Renderer', enableDepth, 'Renderer').
source(returns('Renderer', enableDepth, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 187).
returns('Renderer', enableLighting, 'Renderer').
source(returns('Renderer', enableLighting, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 181).
returns('Renderer', getRenderPos, 'Vec3f').
source(returns('Renderer', getRenderPos, 'Vec3f'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 436).
returns('Renderer', light, 'Renderer').
source(returns('Renderer', light, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 407).
returns('Renderer', lineWidth, 'Renderer').
source(returns('Renderer', lineWidth, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 418).
returns('Renderer', multiply, 'Renderer').
source(returns('Renderer', multiply, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 260).
returns('Renderer', normal, 'Renderer').
source(returns('Renderer', normal, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 383).
returns('Renderer', overlay, 'Renderer').
source(returns('Renderer', overlay, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 395).
returns('Renderer', popMatrix, 'Renderer').
source(returns('Renderer', popMatrix, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 235).
returns('Renderer', pos, 'Renderer').
source(returns('Renderer', pos, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 315).
returns('Renderer', pushMatrix, 'Renderer').
source(returns('Renderer', pushMatrix, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 227).
returns('Renderer', rotate, 'Renderer').
source(returns('Renderer', rotate, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 255).
returns('Renderer', scale, 'Renderer').
source(returns('Renderer', scale, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 249).
returns('Renderer', screen, 'Renderer.ScreenWrapper').
source(returns('Renderer', screen, 'Renderer.ScreenWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 52).
returns('Renderer', tex, 'Renderer').
source(returns('Renderer', tex, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 328).
returns('Renderer', translate, 'Renderer').
source(returns('Renderer', translate, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 243).
returns('Renderer', tryBlendFuncSeparate, 'Renderer').
source(returns('Renderer', tryBlendFuncSeparate, 'Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 205).
complete_owner('Renderer').
source(complete_owner('Renderer'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 36).

% --- Renderer.DrawMode (enum com.chattriggers.ctjs.api.render.Renderer.DrawMode) ---
method('Renderer.DrawMode', 'Companion', 0, 0).
source(method('Renderer.DrawMode', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 765).
method('Renderer.DrawMode', 'LINES', 0, 0).
source(method('Renderer.DrawMode', 'LINES', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 756).
method('Renderer.DrawMode', 'LINE_STRIP', 0, 0).
source(method('Renderer.DrawMode', 'LINE_STRIP', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 757).
method('Renderer.DrawMode', 'QUADS', 0, 0).
source(method('Renderer.DrawMode', 'QUADS', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 761).
method('Renderer.DrawMode', 'TRIANGLES', 0, 0).
source(method('Renderer.DrawMode', 'TRIANGLES', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 758).
method('Renderer.DrawMode', 'TRIANGLE_FAN', 0, 0).
source(method('Renderer.DrawMode', 'TRIANGLE_FAN', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 760).
method('Renderer.DrawMode', 'TRIANGLE_STRIP', 0, 0).
source(method('Renderer.DrawMode', 'TRIANGLE_STRIP', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 759).
method('Renderer.DrawMode', entries, 0, 0).
source(method('Renderer.DrawMode', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 755).
method('Renderer.DrawMode', fromUC, 1, 1).
source(method('Renderer.DrawMode', fromUC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 767).
method('Renderer.DrawMode', getEntries, 0, 0).
source(method('Renderer.DrawMode', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 755).
method('Renderer.DrawMode', toUC, 0, 0).
source(method('Renderer.DrawMode', toUC, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 763).
method('Renderer.DrawMode', valueOf, 1, 1).
source(method('Renderer.DrawMode', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 755).
method('Renderer.DrawMode', values, 0, 0).
source(method('Renderer.DrawMode', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 755).
returns('Renderer.DrawMode', 'LINES', 'Renderer.DrawMode').
source(returns('Renderer.DrawMode', 'LINES', 'Renderer.DrawMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 756).
returns('Renderer.DrawMode', 'LINE_STRIP', 'Renderer.DrawMode').
source(returns('Renderer.DrawMode', 'LINE_STRIP', 'Renderer.DrawMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 757).
returns('Renderer.DrawMode', 'QUADS', 'Renderer.DrawMode').
source(returns('Renderer.DrawMode', 'QUADS', 'Renderer.DrawMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 761).
returns('Renderer.DrawMode', 'TRIANGLES', 'Renderer.DrawMode').
source(returns('Renderer.DrawMode', 'TRIANGLES', 'Renderer.DrawMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 758).
returns('Renderer.DrawMode', 'TRIANGLE_FAN', 'Renderer.DrawMode').
source(returns('Renderer.DrawMode', 'TRIANGLE_FAN', 'Renderer.DrawMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 760).
returns('Renderer.DrawMode', 'TRIANGLE_STRIP', 'Renderer.DrawMode').
source(returns('Renderer.DrawMode', 'TRIANGLE_STRIP', 'Renderer.DrawMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 759).
returns('Renderer.DrawMode', valueOf, 'Renderer.DrawMode').
source(returns('Renderer.DrawMode', valueOf, 'Renderer.DrawMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 755).

% --- Renderer.RenderSnippet (enum com.chattriggers.ctjs.api.render.Renderer.RenderSnippet) ---
method('Renderer.RenderSnippet', 'ENTITY_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'ENTITY_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 792).
method('Renderer.RenderSnippet', 'GUI_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'GUI_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 801).
method('Renderer.RenderSnippet', 'PARTICLE_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'PARTICLE_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 799).
method('Renderer.RenderSnippet', 'POSITION_COLOR_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'POSITION_COLOR_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 798).
method('Renderer.RenderSnippet', 'POSITION_TEX_COLOR_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'POSITION_TEX_COLOR_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 802).
method('Renderer.RenderSnippet', 'POST_EFFECT_PROCESSOR_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'POST_EFFECT_PROCESSOR_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 804).
method('Renderer.RenderSnippet', 'RENDERTYPE_BEACON_BEAM_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'RENDERTYPE_BEACON_BEAM_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 793).
method('Renderer.RenderSnippet', 'RENDERTYPE_CLOUDS_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'RENDERTYPE_CLOUDS_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 796).
method('Renderer.RenderSnippet', 'RENDERTYPE_END_PORTAL_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'RENDERTYPE_END_PORTAL_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 795).
method('Renderer.RenderSnippet', 'RENDERTYPE_LINES_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'RENDERTYPE_LINES_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 797).
method('Renderer.RenderSnippet', 'RENDERTYPE_OUTLINE_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'RENDERTYPE_OUTLINE_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 803).
method('Renderer.RenderSnippet', 'TERRAIN_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'TERRAIN_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 791).
method('Renderer.RenderSnippet', 'TEXT_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'TEXT_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 794).
method('Renderer.RenderSnippet', 'WEATHER_SNIPPET', 0, 0).
source(method('Renderer.RenderSnippet', 'WEATHER_SNIPPET', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 800).
method('Renderer.RenderSnippet', entries, 0, 0).
source(method('Renderer.RenderSnippet', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 790).
method('Renderer.RenderSnippet', getEntries, 0, 0).
source(method('Renderer.RenderSnippet', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 790).
method('Renderer.RenderSnippet', getMcSnippet, 0, 0).
source(method('Renderer.RenderSnippet', getMcSnippet, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 790).
method('Renderer.RenderSnippet', mcSnippet, 0, 0).
source(method('Renderer.RenderSnippet', mcSnippet, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 790).
method('Renderer.RenderSnippet', valueOf, 1, 1).
source(method('Renderer.RenderSnippet', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 790).
method('Renderer.RenderSnippet', values, 0, 0).
source(method('Renderer.RenderSnippet', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 790).
returns('Renderer.RenderSnippet', 'ENTITY_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'ENTITY_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 792).
returns('Renderer.RenderSnippet', 'GUI_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'GUI_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 801).
returns('Renderer.RenderSnippet', 'PARTICLE_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'PARTICLE_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 799).
returns('Renderer.RenderSnippet', 'POSITION_COLOR_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'POSITION_COLOR_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 798).
returns('Renderer.RenderSnippet', 'POSITION_TEX_COLOR_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'POSITION_TEX_COLOR_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 802).
returns('Renderer.RenderSnippet', 'POST_EFFECT_PROCESSOR_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'POST_EFFECT_PROCESSOR_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 804).
returns('Renderer.RenderSnippet', 'RENDERTYPE_BEACON_BEAM_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'RENDERTYPE_BEACON_BEAM_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 793).
returns('Renderer.RenderSnippet', 'RENDERTYPE_CLOUDS_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'RENDERTYPE_CLOUDS_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 796).
returns('Renderer.RenderSnippet', 'RENDERTYPE_END_PORTAL_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'RENDERTYPE_END_PORTAL_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 795).
returns('Renderer.RenderSnippet', 'RENDERTYPE_LINES_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'RENDERTYPE_LINES_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 797).
returns('Renderer.RenderSnippet', 'RENDERTYPE_OUTLINE_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'RENDERTYPE_OUTLINE_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 803).
returns('Renderer.RenderSnippet', 'TERRAIN_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'TERRAIN_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 791).
returns('Renderer.RenderSnippet', 'TEXT_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'TEXT_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 794).
returns('Renderer.RenderSnippet', 'WEATHER_SNIPPET', 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', 'WEATHER_SNIPPET', 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 800).
returns('Renderer.RenderSnippet', valueOf, 'Renderer.RenderSnippet').
source(returns('Renderer.RenderSnippet', valueOf, 'Renderer.RenderSnippet'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 790).

% --- Renderer.ScreenWrapper (class com.chattriggers.ctjs.api.render.Renderer.ScreenWrapper) ---
method('Renderer.ScreenWrapper', getHeight, 0, 0).
source(method('Renderer.ScreenWrapper', getHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 810).
method('Renderer.ScreenWrapper', getScale, 0, 0).
source(method('Renderer.ScreenWrapper', getScale, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 812).
method('Renderer.ScreenWrapper', getWidth, 0, 0).
source(method('Renderer.ScreenWrapper', getWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 808).
method('Renderer.ScreenWrapper', height, 0, 0).
source(method('Renderer.ScreenWrapper', height, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 810).
method('Renderer.ScreenWrapper', scale, 0, 0).
source(method('Renderer.ScreenWrapper', scale, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 812).
method('Renderer.ScreenWrapper', width, 0, 0).
source(method('Renderer.ScreenWrapper', width, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 808).
complete_owner('Renderer.ScreenWrapper').
source(complete_owner('Renderer.ScreenWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 807).

% --- Renderer.VertexFormat (enum com.chattriggers.ctjs.api.render.Renderer.VertexFormat) ---
method('Renderer.VertexFormat', 'Companion', 0, 0).
source(method('Renderer.VertexFormat', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 784).
method('Renderer.VertexFormat', 'LINES', 0, 0).
source(method('Renderer.VertexFormat', 'LINES', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 772).
method('Renderer.VertexFormat', 'POSITION', 0, 0).
source(method('Renderer.VertexFormat', 'POSITION', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 773).
method('Renderer.VertexFormat', 'POSITION_COLOR', 0, 0).
source(method('Renderer.VertexFormat', 'POSITION_COLOR', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 774).
method('Renderer.VertexFormat', 'POSITION_COLOR_TEXTURE_LIGHT', 0, 0).
source(method('Renderer.VertexFormat', 'POSITION_COLOR_TEXTURE_LIGHT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 777).
method('Renderer.VertexFormat', 'POSITION_TEXTURE', 0, 0).
source(method('Renderer.VertexFormat', 'POSITION_TEXTURE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 775).
method('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR', 0, 0).
source(method('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 776).
method('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR_LIGHT', 0, 0).
source(method('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR_LIGHT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 779).
method('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR_NORMAL', 0, 0).
source(method('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR_NORMAL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 780).
method('Renderer.VertexFormat', 'POSITION_TEXTURE_LIGHT_COLOR', 0, 0).
source(method('Renderer.VertexFormat', 'POSITION_TEXTURE_LIGHT_COLOR', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 778).
method('Renderer.VertexFormat', entries, 0, 0).
source(method('Renderer.VertexFormat', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 771).
method('Renderer.VertexFormat', fromMC, 1, 1).
source(method('Renderer.VertexFormat', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 786).
method('Renderer.VertexFormat', getEntries, 0, 0).
source(method('Renderer.VertexFormat', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 771).
method('Renderer.VertexFormat', toMC, 0, 0).
source(method('Renderer.VertexFormat', toMC, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 782).
method('Renderer.VertexFormat', valueOf, 1, 1).
source(method('Renderer.VertexFormat', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 771).
method('Renderer.VertexFormat', values, 0, 0).
source(method('Renderer.VertexFormat', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 771).
returns('Renderer.VertexFormat', 'LINES', 'Renderer.VertexFormat').
source(returns('Renderer.VertexFormat', 'LINES', 'Renderer.VertexFormat'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 772).
returns('Renderer.VertexFormat', 'POSITION', 'Renderer.VertexFormat').
source(returns('Renderer.VertexFormat', 'POSITION', 'Renderer.VertexFormat'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 773).
returns('Renderer.VertexFormat', 'POSITION_COLOR', 'Renderer.VertexFormat').
source(returns('Renderer.VertexFormat', 'POSITION_COLOR', 'Renderer.VertexFormat'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 774).
returns('Renderer.VertexFormat', 'POSITION_COLOR_TEXTURE_LIGHT', 'Renderer.VertexFormat').
source(returns('Renderer.VertexFormat', 'POSITION_COLOR_TEXTURE_LIGHT', 'Renderer.VertexFormat'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 777).
returns('Renderer.VertexFormat', 'POSITION_TEXTURE', 'Renderer.VertexFormat').
source(returns('Renderer.VertexFormat', 'POSITION_TEXTURE', 'Renderer.VertexFormat'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 775).
returns('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR', 'Renderer.VertexFormat').
source(returns('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR', 'Renderer.VertexFormat'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 776).
returns('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR_LIGHT', 'Renderer.VertexFormat').
source(returns('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR_LIGHT', 'Renderer.VertexFormat'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 779).
returns('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR_NORMAL', 'Renderer.VertexFormat').
source(returns('Renderer.VertexFormat', 'POSITION_TEXTURE_COLOR_NORMAL', 'Renderer.VertexFormat'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 780).
returns('Renderer.VertexFormat', 'POSITION_TEXTURE_LIGHT_COLOR', 'Renderer.VertexFormat').
source(returns('Renderer.VertexFormat', 'POSITION_TEXTURE_LIGHT_COLOR', 'Renderer.VertexFormat'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 778).
returns('Renderer.VertexFormat', valueOf, 'Renderer.VertexFormat').
source(returns('Renderer.VertexFormat', valueOf, 'Renderer.VertexFormat'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer.kt', 771).

% --- Renderer3d (object com.chattriggers.ctjs.api.render.Renderer3d) ---
method('Renderer3d', 'INSTANCE', 0, 0).
source(method('Renderer3d', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 17).
method('Renderer3d', begin, 0, 3).
source(method('Renderer3d', begin, 0, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 34).
method('Renderer3d', color, 1, 4).
source(method('Renderer3d', color, 1, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 90).
method('Renderer3d', draw, 0, 0).
source(method('Renderer3d', draw, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 173).
method('Renderer3d', drawLine, 8, 8).
source(method('Renderer3d', drawLine, 8, 8), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 327).
method('Renderer3d', drawString, 1, 10).
source(method('Renderer3d', drawString, 1, 10), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 204).
method('Renderer3d', light, 2, 2).
source(method('Renderer3d', light, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 154).
method('Renderer3d', lineWidth, 1, 1).
source(method('Renderer3d', lineWidth, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 165).
method('Renderer3d', normal, 3, 3).
source(method('Renderer3d', normal, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 130).
method('Renderer3d', overlay, 2, 2).
source(method('Renderer3d', overlay, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 142).
method('Renderer3d', pos, 3, 3).
source(method('Renderer3d', pos, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 57).
method('Renderer3d', tex, 2, 2).
source(method('Renderer3d', tex, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 75).
returns('Renderer3d', 'INSTANCE', 'Renderer3d').
source(returns('Renderer3d', 'INSTANCE', 'Renderer3d'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 17).
returns('Renderer3d', begin, 'Renderer3d').
source(returns('Renderer3d', begin, 'Renderer3d'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 34).
returns('Renderer3d', color, 'Renderer3d').
source(returns('Renderer3d', color, 'Renderer3d'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 90).
returns('Renderer3d', light, 'Renderer3d').
source(returns('Renderer3d', light, 'Renderer3d'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 154).
returns('Renderer3d', lineWidth, 'Renderer3d').
source(returns('Renderer3d', lineWidth, 'Renderer3d'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 165).
returns('Renderer3d', normal, 'Renderer3d').
source(returns('Renderer3d', normal, 'Renderer3d'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 130).
returns('Renderer3d', overlay, 'Renderer3d').
source(returns('Renderer3d', overlay, 'Renderer3d'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 142).
returns('Renderer3d', pos, 'Renderer3d').
source(returns('Renderer3d', pos, 'Renderer3d'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 57).
returns('Renderer3d', tex, 'Renderer3d').
source(returns('Renderer3d', tex, 'Renderer3d'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 75).
complete_owner('Renderer3d').
source(complete_owner('Renderer3d'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Renderer3d.kt', 17).

% --- RootCommand (interface com.chattriggers.ctjs.api.commands.RootCommand) ---
method('RootCommand', register, 0, 0).
source(method('RootCommand', register, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/RootCommand.kt', 6).
complete_owner('RootCommand').
source(complete_owner('RootCommand'), 'src/main/kotlin/com/chattriggers/ctjs/api/commands/RootCommand.kt', 5).

% --- Scoreboard (object com.chattriggers.ctjs.api.world.Scoreboard) ---
method('Scoreboard', 'INSTANCE', 0, 0).
source(method('Scoreboard', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 19).
method('Scoreboard', 'Score', 0, 0).
source(method('Scoreboard', 'Score', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 235).
method('Scoreboard', addLine, 2, 2).
source(method('Scoreboard', addLine, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 147).
method('Scoreboard', createTeam, 1, 1).
source(method('Scoreboard', createTeam, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 198).
method('Scoreboard', getLineByIndex, 1, 1).
source(method('Scoreboard', getLineByIndex, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 95).
method('Scoreboard', getLines, 0, 1).
source(method('Scoreboard', getLines, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 77).
method('Scoreboard', getLinesByScore, 1, 1).
source(method('Scoreboard', getLinesByScore, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 105).
method('Scoreboard', getScoreboard, 0, 0).
source(method('Scoreboard', getScoreboard, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 31).
method('Scoreboard', getShouldRender, 0, 0).
source(method('Scoreboard', getShouldRender, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 190).
method('Scoreboard', getSidebar, 0, 0).
source(method('Scoreboard', getSidebar, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 34).
method('Scoreboard', getTitle, 0, 0).
source(method('Scoreboard', getTitle, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 43).
method('Scoreboard', lines, 0, 0).
source(method('Scoreboard', lines, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 77).
method('Scoreboard', removeIndex, 1, 2).
source(method('Scoreboard', removeIndex, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 178).
method('Scoreboard', removeScores, 1, 1).
source(method('Scoreboard', removeScores, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 167).
method('Scoreboard', scoreboard, 0, 0).
source(method('Scoreboard', scoreboard, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 31).
method('Scoreboard', setLine, 2, 3).
source(method('Scoreboard', setLine, 2, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 118).
method('Scoreboard', setShouldRender, 1, 1).
source(method('Scoreboard', setShouldRender, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 185).
method('Scoreboard', setTitle, 1, 1).
source(method('Scoreboard', setTitle, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 59).
method('Scoreboard', shouldRender, 0, 0).
source(method('Scoreboard', shouldRender, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 190).
method('Scoreboard', sidebar, 0, 0).
source(method('Scoreboard', sidebar, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 34).
method('Scoreboard', title, 0, 0).
source(method('Scoreboard', title, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 43).
method('Scoreboard', toMC, 0, 0).
source(method('Scoreboard', toMC, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 27).
returns('Scoreboard', 'INSTANCE', 'Scoreboard').
source(returns('Scoreboard', 'INSTANCE', 'Scoreboard'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 19).
returns('Scoreboard', 'Score', 'Scoreboard.Score').
source(returns('Scoreboard', 'Score', 'Scoreboard.Score'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 235).
returns('Scoreboard', createTeam, 'Team').
source(returns('Scoreboard', createTeam, 'Team'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 198).
returns('Scoreboard', getLineByIndex, 'Scoreboard.Score').
source(returns('Scoreboard', getLineByIndex, 'Scoreboard.Score'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 95).
returns('Scoreboard', getTitle, 'TextComponent').
source(returns('Scoreboard', getTitle, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 43).
returns('Scoreboard', title, 'TextComponent').
source(returns('Scoreboard', title, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 43).
complete_owner('Scoreboard').
source(complete_owner('Scoreboard'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 19).

% --- Scoreboard.Score (class com.chattriggers.ctjs.api.world.Scoreboard.Score) ---
extends('Scoreboard.Score', 'CTWrapper').
source(extends('Scoreboard.Score', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 235).
method('Scoreboard.Score', getMcValue, 0, 0).
source(method('Scoreboard.Score', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 235).
method('Scoreboard.Score', getName, 0, 0).
source(method('Scoreboard.Score', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 296).
method('Scoreboard.Score', getNumberFormat, 0, 0).
source(method('Scoreboard.Score', getNumberFormat, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 323).
method('Scoreboard.Score', getScore, 0, 0).
source(method('Scoreboard.Score', getScore, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 278).
method('Scoreboard.Score', getTeam, 0, 0).
source(method('Scoreboard.Score', getTeam, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 251).
method('Scoreboard.Score', mcValue, 0, 0).
source(method('Scoreboard.Score', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 235).
method('Scoreboard.Score', name, 0, 0).
source(method('Scoreboard.Score', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 296).
method('Scoreboard.Score', numberFormat, 0, 0).
source(method('Scoreboard.Score', numberFormat, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 323).
method('Scoreboard.Score', remove, 0, 0).
source(method('Scoreboard.Score', remove, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 350).
method('Scoreboard.Score', score, 0, 0).
source(method('Scoreboard.Score', score, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 278).
method('Scoreboard.Score', setName, 1, 1).
source(method('Scoreboard.Score', setName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 313).
method('Scoreboard.Score', setNumberFormat, 1, 1).
source(method('Scoreboard.Score', setNumberFormat, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 334).
method('Scoreboard.Score', setScore, 1, 1).
source(method('Scoreboard.Score', setScore, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 286).
method('Scoreboard.Score', setTeam, 1, 1).
source(method('Scoreboard.Score', setTeam, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 259).
method('Scoreboard.Score', team, 0, 0).
source(method('Scoreboard.Score', team, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 251).
method('Scoreboard.Score', toString, 0, 0).
source(method('Scoreboard.Score', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 358).
returns('Scoreboard.Score', getName, 'TextComponent').
source(returns('Scoreboard.Score', getName, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 296).
returns('Scoreboard.Score', getTeam, 'Team').
source(returns('Scoreboard.Score', getTeam, 'Team'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 251).
returns('Scoreboard.Score', name, 'TextComponent').
source(returns('Scoreboard.Score', name, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 296).
returns('Scoreboard.Score', setName, 'Scoreboard.Score').
source(returns('Scoreboard.Score', setName, 'Scoreboard.Score'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 313).
returns('Scoreboard.Score', setNumberFormat, 'Scoreboard.Score').
source(returns('Scoreboard.Score', setNumberFormat, 'Scoreboard.Score'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 334).
returns('Scoreboard.Score', setScore, 'Scoreboard.Score').
source(returns('Scoreboard.Score', setScore, 'Scoreboard.Score'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 286).
returns('Scoreboard.Score', setTeam, 'Scoreboard.Score').
source(returns('Scoreboard.Score', setTeam, 'Scoreboard.Score'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 259).
returns('Scoreboard.Score', team, 'Team').
source(returns('Scoreboard.Score', team, 'Team'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 251).
complete_owner('Scoreboard.Score').
source(complete_owner('Scoreboard.Score'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Scoreboard.kt', 235).

% --- Server (object com.chattriggers.ctjs.api.world.Server) ---
method('Server', 'INSTANCE', 0, 0).
source(method('Server', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 7).
method('Server', 'IP', 0, 0).
source(method('Server', 'IP', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 21).
method('Server', 'MOTD', 0, 0).
source(method('Server', 'MOTD', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 49).
method('Server', getIP, 0, 0).
source(method('Server', getIP, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 21).
method('Server', getMOTD, 0, 0).
source(method('Server', getMOTD, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 49).
method('Server', getName, 0, 0).
source(method('Server', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 35).
method('Server', getPing, 0, 0).
source(method('Server', getPing, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 63).
method('Server', isSingleplayer, 0, 0).
source(method('Server', isSingleplayer, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 12).
method('Server', name, 0, 0).
source(method('Server', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 35).
method('Server', ping, 0, 0).
source(method('Server', ping, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 63).
method('Server', singleplayer, 0, 0).
source(method('Server', singleplayer, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 12).
method('Server', toMC, 0, 0).
source(method('Server', toMC, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 9).
returns('Server', 'INSTANCE', 'Server').
source(returns('Server', 'INSTANCE', 'Server'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 7).
complete_owner('Server').
source(complete_owner('Server'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/Server.kt', 7).

% --- Settings (object com.chattriggers.ctjs.api.client.Settings) ---
method('Settings', 'ChatVisibility', 0, 0).
source(method('Settings', 'ChatVisibility', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 320).
method('Settings', 'ChatWrapper', 0, 0).
source(method('Settings', 'ChatWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 220).
method('Settings', 'CloudRenderMode', 0, 0).
source(method('Settings', 'CloudRenderMode', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 282).
method('Settings', 'Difficulty', 0, 0).
source(method('Settings', 'Difficulty', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 339).
method('Settings', 'FOV', 0, 0).
source(method('Settings', 'FOV', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 18).
method('Settings', 'GraphicsMode', 0, 0).
source(method('Settings', 'GraphicsMode', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 351).
method('Settings', 'INSTANCE', 0, 0).
source(method('Settings', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 9).
method('Settings', 'ParticlesMode', 0, 0).
source(method('Settings', 'ParticlesMode', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 301).
method('Settings', 'SkinWrapper', 0, 0).
source(method('Settings', 'SkinWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 40).
method('Settings', 'SoundWrapper', 0, 0).
source(method('Settings', 'SoundWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 84).
method('Settings', 'VideoWrapper', 0, 0).
source(method('Settings', 'VideoWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 140).
method('Settings', chat, 0, 0).
source(method('Settings', chat, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 35).
method('Settings', difficulty, 0, 0).
source(method('Settings', difficulty, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 26).
method('Settings', getDifficulty, 0, 0).
source(method('Settings', getDifficulty, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 26).
method('Settings', getFOV, 0, 0).
source(method('Settings', getFOV, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 18).
method('Settings', getSettings, 0, 0).
source(method('Settings', getSettings, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 15).
method('Settings', setFOV, 1, 1).
source(method('Settings', setFOV, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 21).
method('Settings', settings, 0, 0).
source(method('Settings', settings, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 15).
method('Settings', skin, 0, 0).
source(method('Settings', skin, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 29).
method('Settings', sound, 0, 0).
source(method('Settings', sound, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 32).
method('Settings', toMC, 0, 0).
source(method('Settings', toMC, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 11).
method('Settings', video, 0, 0).
source(method('Settings', video, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 38).
returns('Settings', 'ChatVisibility', 'Settings.ChatVisibility').
source(returns('Settings', 'ChatVisibility', 'Settings.ChatVisibility'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 320).
returns('Settings', 'ChatWrapper', 'Settings.ChatWrapper').
source(returns('Settings', 'ChatWrapper', 'Settings.ChatWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 220).
returns('Settings', 'CloudRenderMode', 'Settings.CloudRenderMode').
source(returns('Settings', 'CloudRenderMode', 'Settings.CloudRenderMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 282).
returns('Settings', 'Difficulty', 'Settings.Difficulty').
source(returns('Settings', 'Difficulty', 'Settings.Difficulty'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 339).
returns('Settings', 'GraphicsMode', 'Settings.GraphicsMode').
source(returns('Settings', 'GraphicsMode', 'Settings.GraphicsMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 351).
returns('Settings', 'INSTANCE', 'Settings').
source(returns('Settings', 'INSTANCE', 'Settings'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 9).
returns('Settings', 'ParticlesMode', 'Settings.ParticlesMode').
source(returns('Settings', 'ParticlesMode', 'Settings.ParticlesMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 301).
returns('Settings', 'SkinWrapper', 'Settings.SkinWrapper').
source(returns('Settings', 'SkinWrapper', 'Settings.SkinWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 40).
returns('Settings', 'SoundWrapper', 'Settings.SoundWrapper').
source(returns('Settings', 'SoundWrapper', 'Settings.SoundWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 84).
returns('Settings', 'VideoWrapper', 'Settings.VideoWrapper').
source(returns('Settings', 'VideoWrapper', 'Settings.VideoWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 140).
returns('Settings', chat, 'Settings.ChatWrapper').
source(returns('Settings', chat, 'Settings.ChatWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 35).
returns('Settings', skin, 'Settings.SkinWrapper').
source(returns('Settings', skin, 'Settings.SkinWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 29).
returns('Settings', sound, 'Settings.SoundWrapper').
source(returns('Settings', sound, 'Settings.SoundWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 32).
returns('Settings', video, 'Settings.VideoWrapper').
source(returns('Settings', video, 'Settings.VideoWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 38).
complete_owner('Settings').
source(complete_owner('Settings'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 9).

% --- Settings.ChatVisibility (enum com.chattriggers.ctjs.api.client.Settings.ChatVisibility) ---
extends('Settings.ChatVisibility', 'CTWrapper').
source(extends('Settings.ChatVisibility', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 320).
method('Settings.ChatVisibility', 'Companion', 0, 0).
source(method('Settings.ChatVisibility', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 325).
method('Settings.ChatVisibility', 'FULL', 0, 0).
source(method('Settings.ChatVisibility', 'FULL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 321).
method('Settings.ChatVisibility', 'HIDDEN', 0, 0).
source(method('Settings.ChatVisibility', 'HIDDEN', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 323).
method('Settings.ChatVisibility', 'SYSTEM', 0, 0).
source(method('Settings.ChatVisibility', 'SYSTEM', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 322).
method('Settings.ChatVisibility', entries, 0, 0).
source(method('Settings.ChatVisibility', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 320).
method('Settings.ChatVisibility', from, 1, 1).
source(method('Settings.ChatVisibility', from, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 330).
method('Settings.ChatVisibility', fromMC, 1, 1).
source(method('Settings.ChatVisibility', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 327).
method('Settings.ChatVisibility', getEntries, 0, 0).
source(method('Settings.ChatVisibility', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 320).
method('Settings.ChatVisibility', getMcValue, 0, 0).
source(method('Settings.ChatVisibility', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 320).
method('Settings.ChatVisibility', mcValue, 0, 0).
source(method('Settings.ChatVisibility', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 320).
method('Settings.ChatVisibility', valueOf, 1, 1).
source(method('Settings.ChatVisibility', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 320).
method('Settings.ChatVisibility', values, 0, 0).
source(method('Settings.ChatVisibility', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 320).
returns('Settings.ChatVisibility', 'FULL', 'Settings.ChatVisibility').
source(returns('Settings.ChatVisibility', 'FULL', 'Settings.ChatVisibility'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 321).
returns('Settings.ChatVisibility', 'HIDDEN', 'Settings.ChatVisibility').
source(returns('Settings.ChatVisibility', 'HIDDEN', 'Settings.ChatVisibility'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 323).
returns('Settings.ChatVisibility', 'SYSTEM', 'Settings.ChatVisibility').
source(returns('Settings.ChatVisibility', 'SYSTEM', 'Settings.ChatVisibility'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 322).
returns('Settings.ChatVisibility', valueOf, 'Settings.ChatVisibility').
source(returns('Settings.ChatVisibility', valueOf, 'Settings.ChatVisibility'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 320).

% --- Settings.ChatWrapper (class com.chattriggers.ctjs.api.client.Settings.ChatWrapper) ---
method('Settings.ChatWrapper', colors, 0, 0).
source(method('Settings.ChatWrapper', colors, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 227).
method('Settings.ChatWrapper', focusedHeight, 0, 0).
source(method('Settings.ChatWrapper', focusedHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 257).
method('Settings.ChatWrapper', getColors, 0, 0).
source(method('Settings.ChatWrapper', getColors, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 227).
method('Settings.ChatWrapper', getFocusedHeight, 0, 0).
source(method('Settings.ChatWrapper', getFocusedHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 257).
method('Settings.ChatWrapper', getOpacity, 0, 0).
source(method('Settings.ChatWrapper', getOpacity, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 239).
method('Settings.ChatWrapper', getPromptOnWebLinks, 0, 0).
source(method('Settings.ChatWrapper', getPromptOnWebLinks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 245).
method('Settings.ChatWrapper', getReducedDebugInfo, 0, 0).
source(method('Settings.ChatWrapper', getReducedDebugInfo, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 275).
method('Settings.ChatWrapper', getScale, 0, 0).
source(method('Settings.ChatWrapper', getScale, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 251).
method('Settings.ChatWrapper', getUnfocusedHeight, 0, 0).
source(method('Settings.ChatWrapper', getUnfocusedHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 263).
method('Settings.ChatWrapper', getVisibility, 0, 0).
source(method('Settings.ChatWrapper', getVisibility, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 221).
method('Settings.ChatWrapper', getWebLinks, 0, 0).
source(method('Settings.ChatWrapper', getWebLinks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 233).
method('Settings.ChatWrapper', getWidth, 0, 0).
source(method('Settings.ChatWrapper', getWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 269).
method('Settings.ChatWrapper', opacity, 0, 0).
source(method('Settings.ChatWrapper', opacity, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 239).
method('Settings.ChatWrapper', promptOnWebLinks, 0, 0).
source(method('Settings.ChatWrapper', promptOnWebLinks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 245).
method('Settings.ChatWrapper', reducedDebugInfo, 0, 0).
source(method('Settings.ChatWrapper', reducedDebugInfo, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 275).
method('Settings.ChatWrapper', scale, 0, 0).
source(method('Settings.ChatWrapper', scale, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 251).
method('Settings.ChatWrapper', setColors, 1, 1).
source(method('Settings.ChatWrapper', setColors, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 229).
method('Settings.ChatWrapper', setFocusedHeight, 1, 1).
source(method('Settings.ChatWrapper', setFocusedHeight, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 259).
method('Settings.ChatWrapper', setOpacity, 1, 1).
source(method('Settings.ChatWrapper', setOpacity, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 241).
method('Settings.ChatWrapper', setPromptOnWebLinks, 1, 1).
source(method('Settings.ChatWrapper', setPromptOnWebLinks, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 247).
method('Settings.ChatWrapper', setReducedDebugInfo, 1, 1).
source(method('Settings.ChatWrapper', setReducedDebugInfo, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 277).
method('Settings.ChatWrapper', setScale, 1, 1).
source(method('Settings.ChatWrapper', setScale, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 253).
method('Settings.ChatWrapper', setUnfocusedHeight, 1, 1).
source(method('Settings.ChatWrapper', setUnfocusedHeight, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 265).
method('Settings.ChatWrapper', setVisibility, 1, 1).
source(method('Settings.ChatWrapper', setVisibility, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 223).
method('Settings.ChatWrapper', setWebLinks, 1, 1).
source(method('Settings.ChatWrapper', setWebLinks, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 235).
method('Settings.ChatWrapper', setWidth, 1, 1).
source(method('Settings.ChatWrapper', setWidth, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 271).
method('Settings.ChatWrapper', unfocusedHeight, 0, 0).
source(method('Settings.ChatWrapper', unfocusedHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 263).
method('Settings.ChatWrapper', visibility, 0, 0).
source(method('Settings.ChatWrapper', visibility, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 221).
method('Settings.ChatWrapper', webLinks, 0, 0).
source(method('Settings.ChatWrapper', webLinks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 233).
method('Settings.ChatWrapper', width, 0, 0).
source(method('Settings.ChatWrapper', width, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 269).
complete_owner('Settings.ChatWrapper').
source(complete_owner('Settings.ChatWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 220).

% --- Settings.CloudRenderMode (enum com.chattriggers.ctjs.api.client.Settings.CloudRenderMode) ---
extends('Settings.CloudRenderMode', 'CTWrapper').
source(extends('Settings.CloudRenderMode', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 282).
method('Settings.CloudRenderMode', 'Companion', 0, 0).
source(method('Settings.CloudRenderMode', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 287).
method('Settings.CloudRenderMode', 'FANCY', 0, 0).
source(method('Settings.CloudRenderMode', 'FANCY', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 285).
method('Settings.CloudRenderMode', 'FAST', 0, 0).
source(method('Settings.CloudRenderMode', 'FAST', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 284).
method('Settings.CloudRenderMode', 'OFF', 0, 0).
source(method('Settings.CloudRenderMode', 'OFF', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 283).
method('Settings.CloudRenderMode', entries, 0, 0).
source(method('Settings.CloudRenderMode', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 282).
method('Settings.CloudRenderMode', from, 1, 1).
source(method('Settings.CloudRenderMode', from, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 292).
method('Settings.CloudRenderMode', fromMC, 1, 1).
source(method('Settings.CloudRenderMode', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 289).
method('Settings.CloudRenderMode', getEntries, 0, 0).
source(method('Settings.CloudRenderMode', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 282).
method('Settings.CloudRenderMode', getMcValue, 0, 0).
source(method('Settings.CloudRenderMode', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 282).
method('Settings.CloudRenderMode', mcValue, 0, 0).
source(method('Settings.CloudRenderMode', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 282).
method('Settings.CloudRenderMode', valueOf, 1, 1).
source(method('Settings.CloudRenderMode', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 282).
method('Settings.CloudRenderMode', values, 0, 0).
source(method('Settings.CloudRenderMode', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 282).
returns('Settings.CloudRenderMode', 'FANCY', 'Settings.CloudRenderMode').
source(returns('Settings.CloudRenderMode', 'FANCY', 'Settings.CloudRenderMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 285).
returns('Settings.CloudRenderMode', 'FAST', 'Settings.CloudRenderMode').
source(returns('Settings.CloudRenderMode', 'FAST', 'Settings.CloudRenderMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 284).
returns('Settings.CloudRenderMode', 'OFF', 'Settings.CloudRenderMode').
source(returns('Settings.CloudRenderMode', 'OFF', 'Settings.CloudRenderMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 283).
returns('Settings.CloudRenderMode', valueOf, 'Settings.CloudRenderMode').
source(returns('Settings.CloudRenderMode', valueOf, 'Settings.CloudRenderMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 282).

% --- Settings.Difficulty (enum com.chattriggers.ctjs.api.client.Settings.Difficulty) ---
extends('Settings.Difficulty', 'CTWrapper').
source(extends('Settings.Difficulty', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 339).
method('Settings.Difficulty', 'Companion', 0, 0).
source(method('Settings.Difficulty', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 345).
method('Settings.Difficulty', 'EASY', 0, 0).
source(method('Settings.Difficulty', 'EASY', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 341).
method('Settings.Difficulty', 'HARD', 0, 0).
source(method('Settings.Difficulty', 'HARD', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 343).
method('Settings.Difficulty', 'NORMAL', 0, 0).
source(method('Settings.Difficulty', 'NORMAL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 342).
method('Settings.Difficulty', 'PEACEFUL', 0, 0).
source(method('Settings.Difficulty', 'PEACEFUL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 340).
method('Settings.Difficulty', entries, 0, 0).
source(method('Settings.Difficulty', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 339).
method('Settings.Difficulty', fromMC, 1, 1).
source(method('Settings.Difficulty', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 347).
method('Settings.Difficulty', getEntries, 0, 0).
source(method('Settings.Difficulty', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 339).
method('Settings.Difficulty', getMcValue, 0, 0).
source(method('Settings.Difficulty', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 339).
method('Settings.Difficulty', mcValue, 0, 0).
source(method('Settings.Difficulty', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 339).
method('Settings.Difficulty', valueOf, 1, 1).
source(method('Settings.Difficulty', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 339).
method('Settings.Difficulty', values, 0, 0).
source(method('Settings.Difficulty', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 339).
returns('Settings.Difficulty', 'EASY', 'Settings.Difficulty').
source(returns('Settings.Difficulty', 'EASY', 'Settings.Difficulty'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 341).
returns('Settings.Difficulty', 'HARD', 'Settings.Difficulty').
source(returns('Settings.Difficulty', 'HARD', 'Settings.Difficulty'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 343).
returns('Settings.Difficulty', 'NORMAL', 'Settings.Difficulty').
source(returns('Settings.Difficulty', 'NORMAL', 'Settings.Difficulty'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 342).
returns('Settings.Difficulty', 'PEACEFUL', 'Settings.Difficulty').
source(returns('Settings.Difficulty', 'PEACEFUL', 'Settings.Difficulty'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 340).
returns('Settings.Difficulty', valueOf, 'Settings.Difficulty').
source(returns('Settings.Difficulty', valueOf, 'Settings.Difficulty'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 339).

% --- Settings.GraphicsMode (enum com.chattriggers.ctjs.api.client.Settings.GraphicsMode) ---
extends('Settings.GraphicsMode', 'CTWrapper').
source(extends('Settings.GraphicsMode', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 351).
method('Settings.GraphicsMode', 'Companion', 0, 0).
source(method('Settings.GraphicsMode', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 356).
method('Settings.GraphicsMode', 'FABULOUS', 0, 0).
source(method('Settings.GraphicsMode', 'FABULOUS', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 354).
method('Settings.GraphicsMode', 'FANCY', 0, 0).
source(method('Settings.GraphicsMode', 'FANCY', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 353).
method('Settings.GraphicsMode', 'FAST', 0, 0).
source(method('Settings.GraphicsMode', 'FAST', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 352).
method('Settings.GraphicsMode', entries, 0, 0).
source(method('Settings.GraphicsMode', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 351).
method('Settings.GraphicsMode', fromMC, 1, 1).
source(method('Settings.GraphicsMode', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 358).
method('Settings.GraphicsMode', getEntries, 0, 0).
source(method('Settings.GraphicsMode', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 351).
method('Settings.GraphicsMode', getMcValue, 0, 0).
source(method('Settings.GraphicsMode', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 351).
method('Settings.GraphicsMode', mcValue, 0, 0).
source(method('Settings.GraphicsMode', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 351).
method('Settings.GraphicsMode', valueOf, 1, 1).
source(method('Settings.GraphicsMode', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 351).
method('Settings.GraphicsMode', values, 0, 0).
source(method('Settings.GraphicsMode', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 351).
returns('Settings.GraphicsMode', 'FABULOUS', 'Settings.GraphicsMode').
source(returns('Settings.GraphicsMode', 'FABULOUS', 'Settings.GraphicsMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 354).
returns('Settings.GraphicsMode', 'FANCY', 'Settings.GraphicsMode').
source(returns('Settings.GraphicsMode', 'FANCY', 'Settings.GraphicsMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 353).
returns('Settings.GraphicsMode', 'FAST', 'Settings.GraphicsMode').
source(returns('Settings.GraphicsMode', 'FAST', 'Settings.GraphicsMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 352).
returns('Settings.GraphicsMode', valueOf, 'Settings.GraphicsMode').
source(returns('Settings.GraphicsMode', valueOf, 'Settings.GraphicsMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 351).

% --- Settings.ParticlesMode (enum com.chattriggers.ctjs.api.client.Settings.ParticlesMode) ---
extends('Settings.ParticlesMode', 'CTWrapper').
source(extends('Settings.ParticlesMode', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 301).
method('Settings.ParticlesMode', 'ALL', 0, 0).
source(method('Settings.ParticlesMode', 'ALL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 302).
method('Settings.ParticlesMode', 'Companion', 0, 0).
source(method('Settings.ParticlesMode', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 306).
method('Settings.ParticlesMode', 'DECREASED', 0, 0).
source(method('Settings.ParticlesMode', 'DECREASED', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 303).
method('Settings.ParticlesMode', 'MINIMAL', 0, 0).
source(method('Settings.ParticlesMode', 'MINIMAL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 304).
method('Settings.ParticlesMode', entries, 0, 0).
source(method('Settings.ParticlesMode', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 301).
method('Settings.ParticlesMode', from, 1, 1).
source(method('Settings.ParticlesMode', from, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 311).
method('Settings.ParticlesMode', fromMC, 1, 1).
source(method('Settings.ParticlesMode', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 308).
method('Settings.ParticlesMode', getEntries, 0, 0).
source(method('Settings.ParticlesMode', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 301).
method('Settings.ParticlesMode', getMcValue, 0, 0).
source(method('Settings.ParticlesMode', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 301).
method('Settings.ParticlesMode', mcValue, 0, 0).
source(method('Settings.ParticlesMode', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 301).
method('Settings.ParticlesMode', valueOf, 1, 1).
source(method('Settings.ParticlesMode', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 301).
method('Settings.ParticlesMode', values, 0, 0).
source(method('Settings.ParticlesMode', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 301).
returns('Settings.ParticlesMode', 'ALL', 'Settings.ParticlesMode').
source(returns('Settings.ParticlesMode', 'ALL', 'Settings.ParticlesMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 302).
returns('Settings.ParticlesMode', 'DECREASED', 'Settings.ParticlesMode').
source(returns('Settings.ParticlesMode', 'DECREASED', 'Settings.ParticlesMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 303).
returns('Settings.ParticlesMode', 'MINIMAL', 'Settings.ParticlesMode').
source(returns('Settings.ParticlesMode', 'MINIMAL', 'Settings.ParticlesMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 304).
returns('Settings.ParticlesMode', valueOf, 'Settings.ParticlesMode').
source(returns('Settings.ParticlesMode', valueOf, 'Settings.ParticlesMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 301).

% --- Settings.SkinWrapper (class com.chattriggers.ctjs.api.client.Settings.SkinWrapper) ---
method('Settings.SkinWrapper', capeEnabled, 0, 0).
source(method('Settings.SkinWrapper', capeEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 41).
method('Settings.SkinWrapper', hatEnabled, 0, 0).
source(method('Settings.SkinWrapper', hatEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 77).
method('Settings.SkinWrapper', isCapeEnabled, 0, 0).
source(method('Settings.SkinWrapper', isCapeEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 41).
method('Settings.SkinWrapper', isHatEnabled, 0, 0).
source(method('Settings.SkinWrapper', isHatEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 77).
method('Settings.SkinWrapper', isJacketEnabled, 0, 0).
source(method('Settings.SkinWrapper', isJacketEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 47).
method('Settings.SkinWrapper', isLeftPantsLegEnabled, 0, 0).
source(method('Settings.SkinWrapper', isLeftPantsLegEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 65).
method('Settings.SkinWrapper', isLeftSleeveEnabled, 0, 0).
source(method('Settings.SkinWrapper', isLeftSleeveEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 53).
method('Settings.SkinWrapper', isRightPantsLegEnabled, 0, 0).
source(method('Settings.SkinWrapper', isRightPantsLegEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 71).
method('Settings.SkinWrapper', isRightSleeveEnabled, 0, 0).
source(method('Settings.SkinWrapper', isRightSleeveEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 59).
method('Settings.SkinWrapper', jacketEnabled, 0, 0).
source(method('Settings.SkinWrapper', jacketEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 47).
method('Settings.SkinWrapper', leftPantsLegEnabled, 0, 0).
source(method('Settings.SkinWrapper', leftPantsLegEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 65).
method('Settings.SkinWrapper', leftSleeveEnabled, 0, 0).
source(method('Settings.SkinWrapper', leftSleeveEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 53).
method('Settings.SkinWrapper', rightPantsLegEnabled, 0, 0).
source(method('Settings.SkinWrapper', rightPantsLegEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 71).
method('Settings.SkinWrapper', rightSleeveEnabled, 0, 0).
source(method('Settings.SkinWrapper', rightSleeveEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 59).
method('Settings.SkinWrapper', setCapeEnabled, 1, 1).
source(method('Settings.SkinWrapper', setCapeEnabled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 43).
method('Settings.SkinWrapper', setHatEnabled, 1, 1).
source(method('Settings.SkinWrapper', setHatEnabled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 79).
method('Settings.SkinWrapper', setJacketEnabled, 1, 1).
source(method('Settings.SkinWrapper', setJacketEnabled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 49).
method('Settings.SkinWrapper', setLeftPantsLegEnabled, 1, 1).
source(method('Settings.SkinWrapper', setLeftPantsLegEnabled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 67).
method('Settings.SkinWrapper', setLeftSleeveEnabled, 1, 1).
source(method('Settings.SkinWrapper', setLeftSleeveEnabled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 55).
method('Settings.SkinWrapper', setRightPantsLegEnabled, 1, 1).
source(method('Settings.SkinWrapper', setRightPantsLegEnabled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 73).
method('Settings.SkinWrapper', setRightSleeveEnabled, 1, 1).
source(method('Settings.SkinWrapper', setRightSleeveEnabled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 61).
complete_owner('Settings.SkinWrapper').
source(complete_owner('Settings.SkinWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 40).

% --- Settings.SoundWrapper (class com.chattriggers.ctjs.api.client.Settings.SoundWrapper) ---
method('Settings.SoundWrapper', ambient, 0, 0).
source(method('Settings.SoundWrapper', ambient, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 133).
method('Settings.SoundWrapper', blocks, 0, 0).
source(method('Settings.SoundWrapper', blocks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 109).
method('Settings.SoundWrapper', friendlyCreatures, 0, 0).
source(method('Settings.SoundWrapper', friendlyCreatures, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 121).
method('Settings.SoundWrapper', getAmbient, 0, 0).
source(method('Settings.SoundWrapper', getAmbient, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 133).
method('Settings.SoundWrapper', getBlocks, 0, 0).
source(method('Settings.SoundWrapper', getBlocks, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 109).
method('Settings.SoundWrapper', getFriendlyCreatures, 0, 0).
source(method('Settings.SoundWrapper', getFriendlyCreatures, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 121).
method('Settings.SoundWrapper', getHostileCreatures, 0, 0).
source(method('Settings.SoundWrapper', getHostileCreatures, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 115).
method('Settings.SoundWrapper', getMasterVolume, 0, 0).
source(method('Settings.SoundWrapper', getMasterVolume, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 85).
method('Settings.SoundWrapper', getMusicVolume, 0, 0).
source(method('Settings.SoundWrapper', getMusicVolume, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 91).
method('Settings.SoundWrapper', getNoteblockVolume, 0, 0).
source(method('Settings.SoundWrapper', getNoteblockVolume, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 97).
method('Settings.SoundWrapper', getPlayers, 0, 0).
source(method('Settings.SoundWrapper', getPlayers, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 127).
method('Settings.SoundWrapper', getWeather, 0, 0).
source(method('Settings.SoundWrapper', getWeather, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 103).
method('Settings.SoundWrapper', hostileCreatures, 0, 0).
source(method('Settings.SoundWrapper', hostileCreatures, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 115).
method('Settings.SoundWrapper', masterVolume, 0, 0).
source(method('Settings.SoundWrapper', masterVolume, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 85).
method('Settings.SoundWrapper', musicVolume, 0, 0).
source(method('Settings.SoundWrapper', musicVolume, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 91).
method('Settings.SoundWrapper', noteblockVolume, 0, 0).
source(method('Settings.SoundWrapper', noteblockVolume, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 97).
method('Settings.SoundWrapper', players, 0, 0).
source(method('Settings.SoundWrapper', players, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 127).
method('Settings.SoundWrapper', setAmbient, 1, 1).
source(method('Settings.SoundWrapper', setAmbient, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 135).
method('Settings.SoundWrapper', setBlocks, 1, 1).
source(method('Settings.SoundWrapper', setBlocks, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 111).
method('Settings.SoundWrapper', setFriendlyCreatures, 1, 1).
source(method('Settings.SoundWrapper', setFriendlyCreatures, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 123).
method('Settings.SoundWrapper', setHostileCreatures, 1, 1).
source(method('Settings.SoundWrapper', setHostileCreatures, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 117).
method('Settings.SoundWrapper', setMasterVolume, 1, 1).
source(method('Settings.SoundWrapper', setMasterVolume, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 87).
method('Settings.SoundWrapper', setMusicVolume, 1, 1).
source(method('Settings.SoundWrapper', setMusicVolume, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 93).
method('Settings.SoundWrapper', setNoteblockVolume, 1, 1).
source(method('Settings.SoundWrapper', setNoteblockVolume, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 99).
method('Settings.SoundWrapper', setPlayers, 1, 1).
source(method('Settings.SoundWrapper', setPlayers, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 129).
method('Settings.SoundWrapper', setWeather, 1, 1).
source(method('Settings.SoundWrapper', setWeather, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 105).
method('Settings.SoundWrapper', weather, 0, 0).
source(method('Settings.SoundWrapper', weather, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 103).
complete_owner('Settings.SoundWrapper').
source(complete_owner('Settings.SoundWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 84).

% --- Settings.VideoWrapper (class com.chattriggers.ctjs.api.client.Settings.VideoWrapper) ---
method('Settings.VideoWrapper', bobbing, 0, 0).
source(method('Settings.VideoWrapper', bobbing, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 165).
method('Settings.VideoWrapper', brightness, 0, 0).
source(method('Settings.VideoWrapper', brightness, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 177).
method('Settings.VideoWrapper', clouds, 0, 0).
source(method('Settings.VideoWrapper', clouds, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 183).
method('Settings.VideoWrapper', entityShadows, 0, 0).
source(method('Settings.VideoWrapper', entityShadows, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 213).
method('Settings.VideoWrapper', fullscreen, 0, 0).
source(method('Settings.VideoWrapper', fullscreen, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 195).
method('Settings.VideoWrapper', getBobbing, 0, 0).
source(method('Settings.VideoWrapper', getBobbing, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 165).
method('Settings.VideoWrapper', getBrightness, 0, 0).
source(method('Settings.VideoWrapper', getBrightness, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 177).
method('Settings.VideoWrapper', getClouds, 0, 0).
source(method('Settings.VideoWrapper', getClouds, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 183).
method('Settings.VideoWrapper', getEntityShadows, 0, 0).
source(method('Settings.VideoWrapper', getEntityShadows, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 213).
method('Settings.VideoWrapper', getFullscreen, 0, 0).
source(method('Settings.VideoWrapper', getFullscreen, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 195).
method('Settings.VideoWrapper', getGraphicsMode, 0, 0).
source(method('Settings.VideoWrapper', getGraphicsMode, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 141).
method('Settings.VideoWrapper', getGuiScale, 0, 0).
source(method('Settings.VideoWrapper', getGuiScale, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 171).
method('Settings.VideoWrapper', getMaxFrameRate, 0, 0).
source(method('Settings.VideoWrapper', getMaxFrameRate, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 159).
method('Settings.VideoWrapper', getMipmapLevels, 0, 0).
source(method('Settings.VideoWrapper', getMipmapLevels, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 207).
method('Settings.VideoWrapper', getParticles, 0, 0).
source(method('Settings.VideoWrapper', getParticles, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 189).
method('Settings.VideoWrapper', getRenderDistance, 0, 0).
source(method('Settings.VideoWrapper', getRenderDistance, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 147).
method('Settings.VideoWrapper', getSmoothLighting, 0, 0).
source(method('Settings.VideoWrapper', getSmoothLighting, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 153).
method('Settings.VideoWrapper', getVsync, 0, 0).
source(method('Settings.VideoWrapper', getVsync, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 201).
method('Settings.VideoWrapper', graphicsMode, 0, 0).
source(method('Settings.VideoWrapper', graphicsMode, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 141).
method('Settings.VideoWrapper', guiScale, 0, 0).
source(method('Settings.VideoWrapper', guiScale, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 171).
method('Settings.VideoWrapper', maxFrameRate, 0, 0).
source(method('Settings.VideoWrapper', maxFrameRate, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 159).
method('Settings.VideoWrapper', mipmapLevels, 0, 0).
source(method('Settings.VideoWrapper', mipmapLevels, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 207).
method('Settings.VideoWrapper', particles, 0, 0).
source(method('Settings.VideoWrapper', particles, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 189).
method('Settings.VideoWrapper', renderDistance, 0, 0).
source(method('Settings.VideoWrapper', renderDistance, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 147).
method('Settings.VideoWrapper', setBobbing, 1, 1).
source(method('Settings.VideoWrapper', setBobbing, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 167).
method('Settings.VideoWrapper', setBrightness, 1, 1).
source(method('Settings.VideoWrapper', setBrightness, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 179).
method('Settings.VideoWrapper', setClouds, 1, 1).
source(method('Settings.VideoWrapper', setClouds, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 185).
method('Settings.VideoWrapper', setEntityShadows, 1, 1).
source(method('Settings.VideoWrapper', setEntityShadows, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 215).
method('Settings.VideoWrapper', setFullscreen, 1, 1).
source(method('Settings.VideoWrapper', setFullscreen, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 197).
method('Settings.VideoWrapper', setGraphicsMode, 1, 1).
source(method('Settings.VideoWrapper', setGraphicsMode, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 143).
method('Settings.VideoWrapper', setGuiScale, 1, 1).
source(method('Settings.VideoWrapper', setGuiScale, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 173).
method('Settings.VideoWrapper', setMaxFrameRate, 1, 1).
source(method('Settings.VideoWrapper', setMaxFrameRate, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 161).
method('Settings.VideoWrapper', setMipmapLevels, 1, 1).
source(method('Settings.VideoWrapper', setMipmapLevels, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 209).
method('Settings.VideoWrapper', setParticles, 1, 1).
source(method('Settings.VideoWrapper', setParticles, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 191).
method('Settings.VideoWrapper', setRenderDistance, 1, 1).
source(method('Settings.VideoWrapper', setRenderDistance, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 149).
method('Settings.VideoWrapper', setSmoothLighting, 1, 1).
source(method('Settings.VideoWrapper', setSmoothLighting, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 155).
method('Settings.VideoWrapper', setVsync, 1, 1).
source(method('Settings.VideoWrapper', setVsync, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 203).
method('Settings.VideoWrapper', smoothLighting, 0, 0).
source(method('Settings.VideoWrapper', smoothLighting, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 153).
method('Settings.VideoWrapper', vsync, 0, 0).
source(method('Settings.VideoWrapper', vsync, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 201).
complete_owner('Settings.VideoWrapper').
source(complete_owner('Settings.VideoWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Settings.kt', 140).

% --- Shape (class com.chattriggers.ctjs.api.render.Shape) ---
method('Shape', addVertex, 2, 2).
source(method('Shape', addVertex, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 37).
method('Shape', clearVertices, 0, 0).
source(method('Shape', clearVertices, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 52).
method('Shape', clone, 0, 0).
source(method('Shape', clone, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 17).
method('Shape', color, 0, 0).
source(method('Shape', color, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 24).
method('Shape', copy, 0, 0).
source(method('Shape', copy, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 15).
method('Shape', draw, 0, 0).
source(method('Shape', draw, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 102).
method('Shape', drawMode, 0, 0).
source(method('Shape', drawMode, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 28).
method('Shape', getColor, 0, 0).
source(method('Shape', getColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 24).
method('Shape', getDrawMode, 0, 0).
source(method('Shape', getDrawMode, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 28).
method('Shape', getVertexes, 0, 0).
source(method('Shape', getVertexes, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 35).
method('Shape', insertVertex, 3, 3).
source(method('Shape', insertVertex, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 42).
method('Shape', removeVertex, 1, 1).
source(method('Shape', removeVertex, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 47).
method('Shape', setCircle, 4, 4).
source(method('Shape', setCircle, 4, 4), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 79).
method('Shape', setColor, 1, 1).
source(method('Shape', setColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 26).
method('Shape', setDrawMode, 1, 1).
source(method('Shape', setDrawMode, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 33).
method('Shape', setLine, 5, 5).
source(method('Shape', setLine, 5, 5), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 60).
method('Shape', vertexes, 0, 0).
source(method('Shape', vertexes, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 35).
returns('Shape', addVertex, 'Shape').
source(returns('Shape', addVertex, 'Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 37).
returns('Shape', clearVertices, 'Shape').
source(returns('Shape', clearVertices, 'Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 52).
returns('Shape', clone, 'Shape').
source(returns('Shape', clone, 'Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 17).
returns('Shape', copy, 'Shape').
source(returns('Shape', copy, 'Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 15).
returns('Shape', draw, 'Shape').
source(returns('Shape', draw, 'Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 102).
returns('Shape', drawMode, 'Renderer.DrawMode').
source(returns('Shape', drawMode, 'Renderer.DrawMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 28).
returns('Shape', getDrawMode, 'Renderer.DrawMode').
source(returns('Shape', getDrawMode, 'Renderer.DrawMode'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 28).
returns('Shape', insertVertex, 'Shape').
source(returns('Shape', insertVertex, 'Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 42).
returns('Shape', removeVertex, 'Shape').
source(returns('Shape', removeVertex, 'Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 47).
returns('Shape', setCircle, 'Shape').
source(returns('Shape', setCircle, 'Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 79).
returns('Shape', setColor, 'Shape').
source(returns('Shape', setColor, 'Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 26).
returns('Shape', setDrawMode, 'Shape').
source(returns('Shape', setDrawMode, 'Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 33).
returns('Shape', setLine, 'Shape').
source(returns('Shape', setLine, 'Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 60).
complete_owner('Shape').
source(complete_owner('Shape'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Shape.kt', 9).

% --- Slot (class com.chattriggers.ctjs.api.inventory.Slot) ---
extends('Slot', 'CTWrapper').
source(extends('Slot', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 6).
method('Slot', displayX, 0, 0).
source(method('Slot', displayX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 9).
method('Slot', displayY, 0, 0).
source(method('Slot', displayY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 11).
method('Slot', enabled, 0, 0).
source(method('Slot', enabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 17).
method('Slot', getDisplayX, 0, 0).
source(method('Slot', getDisplayX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 9).
method('Slot', getDisplayY, 0, 0).
source(method('Slot', getDisplayY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 11).
method('Slot', getIndex, 0, 0).
source(method('Slot', getIndex, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 7).
method('Slot', getInventory, 0, 0).
source(method('Slot', getInventory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 13).
method('Slot', getItem, 0, 0).
source(method('Slot', getItem, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 15).
method('Slot', getMcValue, 0, 0).
source(method('Slot', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 6).
method('Slot', index, 0, 0).
source(method('Slot', index, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 7).
method('Slot', inventory, 0, 0).
source(method('Slot', inventory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 13).
method('Slot', isEnabled, 0, 0).
source(method('Slot', isEnabled, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 17).
method('Slot', item, 0, 0).
source(method('Slot', item, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 15).
method('Slot', mcValue, 0, 0).
source(method('Slot', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 6).
method('Slot', toString, 0, 0).
source(method('Slot', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 19).
returns('Slot', getInventory, 'Inventory').
source(returns('Slot', getInventory, 'Inventory'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 13).
returns('Slot', inventory, 'Inventory').
source(returns('Slot', inventory, 'Inventory'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 13).
complete_owner('Slot').
source(complete_owner('Slot'), 'src/main/kotlin/com/chattriggers/ctjs/api/inventory/Slot.kt', 6).

% --- Sound (class com.chattriggers.ctjs.api.client.Sound) ---
method('Sound', 'AttenuationType', 0, 0).
source(method('Sound', 'AttenuationType', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 484).
method('Sound', 'Category', 0, 0).
source(method('Sound', 'Category', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 458).
method('Sound', attenuation, 0, 0).
source(method('Sound', attenuation, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 226).
method('Sound', attenuationType, 0, 0).
source(method('Sound', attenuationType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 212).
method('Sound', category, 0, 0).
source(method('Sound', category, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 138).
method('Sound', destroy, 0, 0).
source(method('Sound', destroy, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 124).
method('Sound', getAttenuation, 0, 0).
source(method('Sound', getAttenuation, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 226).
method('Sound', getAttenuationType, 0, 0).
source(method('Sound', getAttenuationType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 212).
method('Sound', getCategory, 0, 0).
source(method('Sound', getCategory, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 138).
method('Sound', getLoop, 0, 0).
source(method('Sound', getLoop, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 238).
method('Sound', getLoopDelay, 0, 0).
source(method('Sound', getLoopDelay, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 250).
method('Sound', getPitch, 0, 0).
source(method('Sound', getPitch, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 196).
method('Sound', getPosition, 0, 0).
source(method('Sound', getPosition, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 183).
method('Sound', getVolume, 0, 0).
source(method('Sound', getVolume, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 154).
method('Sound', getX, 0, 0).
source(method('Sound', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 165).
method('Sound', getY, 0, 0).
source(method('Sound', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 167).
method('Sound', getZ, 0, 0).
source(method('Sound', getZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 169).
method('Sound', loop, 0, 0).
source(method('Sound', loop, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 238).
method('Sound', loopDelay, 0, 0).
source(method('Sound', loopDelay, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 250).
method('Sound', pause, 0, 0).
source(method('Sound', pause, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 287).
method('Sound', pitch, 0, 0).
source(method('Sound', pitch, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 196).
method('Sound', play, 0, 1).
source(method('Sound', play, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 263).
method('Sound', position, 0, 0).
source(method('Sound', position, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 183).
method('Sound', rewind, 0, 0).
source(method('Sound', rewind, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 316).
method('Sound', setAttenuation, 1, 1).
source(method('Sound', setAttenuation, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 231).
method('Sound', setAttenuationType, 1, 1).
source(method('Sound', setAttenuationType, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 219).
method('Sound', setCategory, 1, 1).
source(method('Sound', setCategory, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 145).
method('Sound', setLoop, 1, 1).
source(method('Sound', setLoop, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 243).
method('Sound', setLoopDelay, 1, 1).
source(method('Sound', setLoopDelay, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 255).
method('Sound', setPitch, 1, 1).
source(method('Sound', setPitch, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 203).
method('Sound', setPosition, 3, 3).
source(method('Sound', setPosition, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 185).
method('Sound', setVolume, 1, 1).
source(method('Sound', setVolume, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 161).
method('Sound', setX, 1, 1).
source(method('Sound', setX, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 171).
method('Sound', setY, 1, 1).
source(method('Sound', setY, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 175).
method('Sound', setZ, 1, 1).
source(method('Sound', setZ, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 179).
method('Sound', stop, 0, 0).
source(method('Sound', stop, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 304).
method('Sound', volume, 0, 0).
source(method('Sound', volume, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 154).
method('Sound', x, 0, 0).
source(method('Sound', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 165).
method('Sound', y, 0, 0).
source(method('Sound', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 167).
method('Sound', z, 0, 0).
source(method('Sound', z, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 169).
returns('Sound', 'AttenuationType', 'Sound.AttenuationType').
source(returns('Sound', 'AttenuationType', 'Sound.AttenuationType'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 484).
returns('Sound', 'Category', 'Sound.Category').
source(returns('Sound', 'Category', 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 458).
returns('Sound', setAttenuation, 'Sound').
source(returns('Sound', setAttenuation, 'Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 231).
returns('Sound', setAttenuationType, 'Sound').
source(returns('Sound', setAttenuationType, 'Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 219).
returns('Sound', setCategory, 'Sound').
source(returns('Sound', setCategory, 'Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 145).
returns('Sound', setLoop, 'Sound').
source(returns('Sound', setLoop, 'Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 243).
returns('Sound', setLoopDelay, 'Sound').
source(returns('Sound', setLoopDelay, 'Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 255).
returns('Sound', setPitch, 'Sound').
source(returns('Sound', setPitch, 'Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 203).
returns('Sound', setPosition, 'Sound').
source(returns('Sound', setPosition, 'Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 185).
returns('Sound', setVolume, 'Sound').
source(returns('Sound', setVolume, 'Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 161).
returns('Sound', setX, 'Sound').
source(returns('Sound', setX, 'Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 171).
returns('Sound', setY, 'Sound').
source(returns('Sound', setY, 'Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 175).
returns('Sound', setZ, 'Sound').
source(returns('Sound', setZ, 'Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 179).
complete_owner('Sound').
source(complete_owner('Sound'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 57).

% --- Sound.AttenuationType (enum com.chattriggers.ctjs.api.client.Sound.AttenuationType) ---
extends('Sound.AttenuationType', 'CTWrapper').
source(extends('Sound.AttenuationType', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 484).
method('Sound.AttenuationType', 'Companion', 0, 0).
source(method('Sound.AttenuationType', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 488).
method('Sound.AttenuationType', 'LINEAR', 0, 0).
source(method('Sound.AttenuationType', 'LINEAR', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 486).
method('Sound.AttenuationType', 'NONE', 0, 0).
source(method('Sound.AttenuationType', 'NONE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 485).
method('Sound.AttenuationType', entries, 0, 0).
source(method('Sound.AttenuationType', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 484).
method('Sound.AttenuationType', from, 1, 1).
source(method('Sound.AttenuationType', from, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 493).
method('Sound.AttenuationType', fromMC, 1, 1).
source(method('Sound.AttenuationType', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 490).
method('Sound.AttenuationType', getEntries, 0, 0).
source(method('Sound.AttenuationType', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 484).
method('Sound.AttenuationType', getMcValue, 0, 0).
source(method('Sound.AttenuationType', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 484).
method('Sound.AttenuationType', mcValue, 0, 0).
source(method('Sound.AttenuationType', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 484).
method('Sound.AttenuationType', valueOf, 1, 1).
source(method('Sound.AttenuationType', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 484).
method('Sound.AttenuationType', values, 0, 0).
source(method('Sound.AttenuationType', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 484).
returns('Sound.AttenuationType', 'LINEAR', 'Sound.AttenuationType').
source(returns('Sound.AttenuationType', 'LINEAR', 'Sound.AttenuationType'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 486).
returns('Sound.AttenuationType', 'NONE', 'Sound.AttenuationType').
source(returns('Sound.AttenuationType', 'NONE', 'Sound.AttenuationType'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 485).
returns('Sound.AttenuationType', valueOf, 'Sound.AttenuationType').
source(returns('Sound.AttenuationType', valueOf, 'Sound.AttenuationType'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 484).

% --- Sound.Category (enum com.chattriggers.ctjs.api.client.Sound.Category) ---
extends('Sound.Category', 'CTWrapper').
source(extends('Sound.Category', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 458).
method('Sound.Category', 'AMBIENT', 0, 0).
source(method('Sound.Category', 'AMBIENT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 467).
method('Sound.Category', 'BLOCKS', 0, 0).
source(method('Sound.Category', 'BLOCKS', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 463).
method('Sound.Category', 'Companion', 0, 0).
source(method('Sound.Category', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 470).
method('Sound.Category', 'HOSTILE', 0, 0).
source(method('Sound.Category', 'HOSTILE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 464).
method('Sound.Category', 'MASTER', 0, 0).
source(method('Sound.Category', 'MASTER', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 459).
method('Sound.Category', 'MUSIC', 0, 0).
source(method('Sound.Category', 'MUSIC', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 460).
method('Sound.Category', 'NEUTRAL', 0, 0).
source(method('Sound.Category', 'NEUTRAL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 465).
method('Sound.Category', 'PLAYERS', 0, 0).
source(method('Sound.Category', 'PLAYERS', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 466).
method('Sound.Category', 'RECORDS', 0, 0).
source(method('Sound.Category', 'RECORDS', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 461).
method('Sound.Category', 'VOICE', 0, 0).
source(method('Sound.Category', 'VOICE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 468).
method('Sound.Category', 'WEATHER', 0, 0).
source(method('Sound.Category', 'WEATHER', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 462).
method('Sound.Category', entries, 0, 0).
source(method('Sound.Category', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 458).
method('Sound.Category', from, 1, 1).
source(method('Sound.Category', from, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 475).
method('Sound.Category', fromMC, 1, 1).
source(method('Sound.Category', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 472).
method('Sound.Category', getEntries, 0, 0).
source(method('Sound.Category', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 458).
method('Sound.Category', getMcValue, 0, 0).
source(method('Sound.Category', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 458).
method('Sound.Category', mcValue, 0, 0).
source(method('Sound.Category', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 458).
method('Sound.Category', valueOf, 1, 1).
source(method('Sound.Category', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 458).
method('Sound.Category', values, 0, 0).
source(method('Sound.Category', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 458).
returns('Sound.Category', 'AMBIENT', 'Sound.Category').
source(returns('Sound.Category', 'AMBIENT', 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 467).
returns('Sound.Category', 'BLOCKS', 'Sound.Category').
source(returns('Sound.Category', 'BLOCKS', 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 463).
returns('Sound.Category', 'HOSTILE', 'Sound.Category').
source(returns('Sound.Category', 'HOSTILE', 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 464).
returns('Sound.Category', 'MASTER', 'Sound.Category').
source(returns('Sound.Category', 'MASTER', 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 459).
returns('Sound.Category', 'MUSIC', 'Sound.Category').
source(returns('Sound.Category', 'MUSIC', 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 460).
returns('Sound.Category', 'NEUTRAL', 'Sound.Category').
source(returns('Sound.Category', 'NEUTRAL', 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 465).
returns('Sound.Category', 'PLAYERS', 'Sound.Category').
source(returns('Sound.Category', 'PLAYERS', 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 466).
returns('Sound.Category', 'RECORDS', 'Sound.Category').
source(returns('Sound.Category', 'RECORDS', 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 461).
returns('Sound.Category', 'VOICE', 'Sound.Category').
source(returns('Sound.Category', 'VOICE', 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 468).
returns('Sound.Category', 'WEATHER', 'Sound.Category').
source(returns('Sound.Category', 'WEATHER', 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 462).
returns('Sound.Category', valueOf, 'Sound.Category').
source(returns('Sound.Category', valueOf, 'Sound.Category'), 'src/main/kotlin/com/chattriggers/ctjs/api/client/Sound.kt', 458).

% --- SoundPlayTrigger (class com.chattriggers.ctjs.api.triggers.SoundPlayTrigger) ---
extends('SoundPlayTrigger', 'Trigger').
source(extends('SoundPlayTrigger', 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/SoundPlayTrigger.kt', 4).
method('SoundPlayTrigger', setCriteria, 1, 1).
source(method('SoundPlayTrigger', setCriteria, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/SoundPlayTrigger.kt', 13).
returns('SoundPlayTrigger', setCriteria, 'SoundPlayTrigger').
source(returns('SoundPlayTrigger', setCriteria, 'SoundPlayTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/SoundPlayTrigger.kt', 13).

% --- StepTrigger (class com.chattriggers.ctjs.api.triggers.StepTrigger) ---
extends('StepTrigger', 'Trigger').
source(extends('StepTrigger', 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/StepTrigger.kt', 5).
method('StepTrigger', register, 0, 0).
source(method('StepTrigger', register, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/StepTrigger.kt', 33).
method('StepTrigger', setDelay, 1, 1).
source(method('StepTrigger', setDelay, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/StepTrigger.kt', 28).
method('StepTrigger', setFps, 1, 1).
source(method('StepTrigger', setFps, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/StepTrigger.kt', 17).
returns('StepTrigger', register, 'Trigger').
source(returns('StepTrigger', register, 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/StepTrigger.kt', 33).
returns('StepTrigger', setDelay, 'StepTrigger').
source(returns('StepTrigger', setDelay, 'StepTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/StepTrigger.kt', 28).
returns('StepTrigger', setFps, 'StepTrigger').
source(returns('StepTrigger', setFps, 'StepTrigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/StepTrigger.kt', 17).

% --- TabList (object com.chattriggers.ctjs.api.world.TabList) ---
method('TabList', 'INSTANCE', 0, 0).
source(method('TabList', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 26).
method('TabList', 'Name', 0, 0).
source(method('TabList', 'Name', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 300).
method('TabList', addName, 1, 2).
source(method('TabList', addName, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 198).
method('TabList', clearFooter, 0, 0).
source(method('TabList', clearFooter, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 139).
method('TabList', clearHeader, 0, 0).
source(method('TabList', clearHeader, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 90).
method('TabList', footer, 0, 0).
source(method('TabList', footer, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 114).
method('TabList', footerComponent, 0, 0).
source(method('TabList', footerComponent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 98).
method('TabList', getFooter, 0, 0).
source(method('TabList', getFooter, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 114).
method('TabList', getFooterComponent, 0, 0).
source(method('TabList', getFooterComponent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 98).
method('TabList', getHeader, 0, 0).
source(method('TabList', getHeader, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 65).
method('TabList', getHeaderComponent, 0, 0).
source(method('TabList', getHeaderComponent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 50).
method('TabList', getNames, 0, 0).
source(method('TabList', getNames, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 165).
method('TabList', getNamesByObjectives, 0, 0).
source(method('TabList', getNamesByObjectives, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 147).
method('TabList', getObjective, 0, 0).
source(method('TabList', getObjective, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 42).
method('TabList', getUnformattedNames, 0, 0).
source(method('TabList', getUnformattedNames, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 180).
method('TabList', header, 0, 0).
source(method('TabList', header, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 65).
method('TabList', headerComponent, 0, 0).
source(method('TabList', headerComponent, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 50).
method('TabList', names, 0, 0).
source(method('TabList', names, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 165).
method('TabList', namesByObjectives, 0, 0).
source(method('TabList', namesByObjectives, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 147).
method('TabList', objective, 0, 0).
source(method('TabList', objective, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 42).
method('TabList', removeNames, 1, 1).
source(method('TabList', removeNames, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 252).
method('TabList', setFooter, 1, 1).
source(method('TabList', setFooter, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 123).
method('TabList', setHeader, 1, 1).
source(method('TabList', setHeader, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 74).
method('TabList', toMC, 0, 0).
source(method('TabList', toMC, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 36).
method('TabList', unformattedNames, 0, 0).
source(method('TabList', unformattedNames, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 180).
returns('TabList', 'INSTANCE', 'TabList').
source(returns('TabList', 'INSTANCE', 'TabList'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 26).
returns('TabList', 'Name', 'TabList.Name').
source(returns('TabList', 'Name', 'TabList.Name'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 300).
returns('TabList', footerComponent, 'TextComponent').
source(returns('TabList', footerComponent, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 98).
returns('TabList', getFooterComponent, 'TextComponent').
source(returns('TabList', getFooterComponent, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 98).
returns('TabList', getHeaderComponent, 'TextComponent').
source(returns('TabList', getHeaderComponent, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 50).
returns('TabList', headerComponent, 'TextComponent').
source(returns('TabList', headerComponent, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 50).
complete_owner('TabList').
source(complete_owner('TabList'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 26).

% --- TabList.Name (class com.chattriggers.ctjs.api.world.TabList.Name) ---
extends('TabList.Name', 'CTWrapper').
source(extends('TabList.Name', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 300).
method('TabList.Name', getLatency, 0, 0).
source(method('TabList.Name', getLatency, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 310).
method('TabList.Name', getMcValue, 0, 0).
source(method('TabList.Name', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 300).
method('TabList.Name', getName, 0, 0).
source(method('TabList.Name', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 360).
method('TabList.Name', getTeam, 0, 0).
source(method('TabList.Name', getTeam, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 333).
method('TabList.Name', latency, 0, 0).
source(method('TabList.Name', latency, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 310).
method('TabList.Name', mcValue, 0, 0).
source(method('TabList.Name', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 300).
method('TabList.Name', name, 0, 0).
source(method('TabList.Name', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 360).
method('TabList.Name', remove, 0, 0).
source(method('TabList.Name', remove, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 385).
method('TabList.Name', setLatency, 1, 1).
source(method('TabList.Name', setLatency, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 323).
method('TabList.Name', setName, 1, 1).
source(method('TabList.Name', setName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 377).
method('TabList.Name', setTeam, 1, 1).
source(method('TabList.Name', setTeam, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 342).
method('TabList.Name', team, 0, 0).
source(method('TabList.Name', team, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 333).
method('TabList.Name', toString, 0, 0).
source(method('TabList.Name', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 396).
returns('TabList.Name', getName, 'TextComponent').
source(returns('TabList.Name', getName, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 360).
returns('TabList.Name', getTeam, 'Team').
source(returns('TabList.Name', getTeam, 'Team'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 333).
returns('TabList.Name', name, 'TextComponent').
source(returns('TabList.Name', name, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 360).
returns('TabList.Name', setLatency, 'TabList.Name').
source(returns('TabList.Name', setLatency, 'TabList.Name'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 323).
returns('TabList.Name', setName, 'TabList.Name').
source(returns('TabList.Name', setName, 'TabList.Name'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 377).
returns('TabList.Name', setTeam, 'TabList.Name').
source(returns('TabList.Name', setTeam, 'TabList.Name'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 342).
returns('TabList.Name', team, 'Team').
source(returns('TabList.Name', team, 'Team'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 333).
complete_owner('TabList.Name').
source(complete_owner('TabList.Name'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/TabList.kt', 300).

% --- Team (class com.chattriggers.ctjs.api.entity.Team) ---
extends('Team', 'CTWrapper').
source(extends('Team', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 12).
method('Team', 'Visibility', 0, 0).
source(method('Team', 'Visibility', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 130).
method('Team', canSeeInvisibleTeammates, 0, 0).
source(method('Team', canSeeInvisibleTeammates, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 118).
method('Team', color, 0, 0).
source(method('Team', color, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 86).
method('Team', deathMessageVisibility, 0, 0).
source(method('Team', deathMessageVisibility, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 128).
method('Team', friendlyFire, 0, 0).
source(method('Team', friendlyFire, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 113).
method('Team', getColor, 0, 0).
source(method('Team', getColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 86).
method('Team', getDeathMessageVisibility, 0, 0).
source(method('Team', getDeathMessageVisibility, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 128).
method('Team', getFriendlyFire, 0, 0).
source(method('Team', getFriendlyFire, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 113).
method('Team', getMcValue, 0, 0).
source(method('Team', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 12).
method('Team', getMembers, 0, 0).
source(method('Team', getMembers, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 42).
method('Team', getName, 0, 0).
source(method('Team', getName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 21).
method('Team', getNameTagVisibility, 0, 0).
source(method('Team', getNameTagVisibility, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 123).
method('Team', getPrefix, 0, 0).
source(method('Team', getPrefix, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 47).
method('Team', getRegisteredName, 0, 0).
source(method('Team', getRegisteredName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 16).
method('Team', getSuffix, 0, 0).
source(method('Team', getSuffix, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 68).
method('Team', mcValue, 0, 0).
source(method('Team', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 12).
method('Team', members, 0, 0).
source(method('Team', members, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 42).
method('Team', name, 0, 0).
source(method('Team', name, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 21).
method('Team', nameTagVisibility, 0, 0).
source(method('Team', nameTagVisibility, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 123).
method('Team', prefix, 0, 0).
source(method('Team', prefix, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 47).
method('Team', registeredName, 0, 0).
source(method('Team', registeredName, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 16).
method('Team', setColor, 1, 1).
source(method('Team', setColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 93).
method('Team', setName, 1, 1).
source(method('Team', setName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 28).
method('Team', setPrefix, 1, 1).
source(method('Team', setPrefix, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 54).
method('Team', setSuffix, 1, 1).
source(method('Team', setSuffix, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 75).
method('Team', suffix, 0, 0).
source(method('Team', suffix, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 68).
returns('Team', 'Visibility', 'Team.Visibility').
source(returns('Team', 'Visibility', 'Team.Visibility'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 130).
returns('Team', setColor, 'Team').
source(returns('Team', setColor, 'Team'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 93).
complete_owner('Team').
source(complete_owner('Team'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 12).

% --- Team.Visibility (enum com.chattriggers.ctjs.api.entity.Team.Visibility) ---
extends('Team.Visibility', 'CTWrapper').
source(extends('Team.Visibility', 'CTWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 130).
method('Team.Visibility', 'ALWAYS', 0, 0).
source(method('Team.Visibility', 'ALWAYS', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 131).
method('Team.Visibility', 'Companion', 0, 0).
source(method('Team.Visibility', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 136).
method('Team.Visibility', 'HIDE_FOR_OTHERS_TEAMS', 0, 0).
source(method('Team.Visibility', 'HIDE_FOR_OTHERS_TEAMS', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 133).
method('Team.Visibility', 'HIDE_FOR_OWN_TEAM', 0, 0).
source(method('Team.Visibility', 'HIDE_FOR_OWN_TEAM', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 134).
method('Team.Visibility', 'NEVER', 0, 0).
source(method('Team.Visibility', 'NEVER', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 132).
method('Team.Visibility', entries, 0, 0).
source(method('Team.Visibility', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 130).
method('Team.Visibility', fromMC, 1, 1).
source(method('Team.Visibility', fromMC, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 138).
method('Team.Visibility', getEntries, 0, 0).
source(method('Team.Visibility', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 130).
method('Team.Visibility', getMcValue, 0, 0).
source(method('Team.Visibility', getMcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 130).
method('Team.Visibility', mcValue, 0, 0).
source(method('Team.Visibility', mcValue, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 130).
method('Team.Visibility', valueOf, 1, 1).
source(method('Team.Visibility', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 130).
method('Team.Visibility', values, 0, 0).
source(method('Team.Visibility', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 130).
returns('Team.Visibility', 'ALWAYS', 'Team.Visibility').
source(returns('Team.Visibility', 'ALWAYS', 'Team.Visibility'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 131).
returns('Team.Visibility', 'HIDE_FOR_OTHERS_TEAMS', 'Team.Visibility').
source(returns('Team.Visibility', 'HIDE_FOR_OTHERS_TEAMS', 'Team.Visibility'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 133).
returns('Team.Visibility', 'HIDE_FOR_OWN_TEAM', 'Team.Visibility').
source(returns('Team.Visibility', 'HIDE_FOR_OWN_TEAM', 'Team.Visibility'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 134).
returns('Team.Visibility', 'NEVER', 'Team.Visibility').
source(returns('Team.Visibility', 'NEVER', 'Team.Visibility'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 132).
returns('Team.Visibility', valueOf, 'Team.Visibility').
source(returns('Team.Visibility', valueOf, 'Team.Visibility'), 'src/main/kotlin/com/chattriggers/ctjs/api/entity/Team.kt', 130).

% --- Text (class com.chattriggers.ctjs.api.render.Text) ---
method('Text', 'Align', 0, 0).
source(method('Text', 'Align', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 218).
method('Text', align, 0, 0).
source(method('Text', align, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 72).
method('Text', background, 0, 0).
source(method('Text', background, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 82).
method('Text', backgroundColor, 0, 0).
source(method('Text', backgroundColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 94).
method('Text', color, 0, 0).
source(method('Text', color, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 57).
method('Text', draw, 1, 3).
source(method('Text', draw, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 150).
method('Text', exceedsMaxLines, 0, 0).
source(method('Text', exceedsMaxLines, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 145).
method('Text', formatted, 0, 0).
source(method('Text', formatted, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 61).
method('Text', getAlign, 0, 0).
source(method('Text', getAlign, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 72).
method('Text', getBackground, 0, 0).
source(method('Text', getBackground, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 82).
method('Text', getBackgroundColor, 0, 0).
source(method('Text', getBackgroundColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 94).
method('Text', getColor, 0, 0).
source(method('Text', getColor, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 57).
method('Text', getFormatted, 0, 0).
source(method('Text', getFormatted, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 61).
method('Text', getHeight, 0, 0).
source(method('Text', getHeight, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 139).
method('Text', getLines, 0, 0).
source(method('Text', getLines, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 116).
method('Text', getMaxLines, 0, 0).
source(method('Text', getMaxLines, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 118).
method('Text', getMaxWidth, 0, 0).
source(method('Text', getMaxWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 137).
method('Text', getScale, 0, 0).
source(method('Text', getScale, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 122).
method('Text', getShadow, 0, 0).
source(method('Text', getShadow, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 68).
method('Text', getString, 0, 0).
source(method('Text', getString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 50).
method('Text', getWidth, 0, 0).
source(method('Text', getWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 114).
method('Text', getX, 0, 0).
source(method('Text', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 100).
method('Text', getY, 0, 0).
source(method('Text', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 104).
method('Text', height, 0, 0).
source(method('Text', height, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 139).
method('Text', lines, 0, 0).
source(method('Text', lines, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 116).
method('Text', maxLines, 0, 0).
source(method('Text', maxLines, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 118).
method('Text', maxWidth, 0, 0).
source(method('Text', maxWidth, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 137).
method('Text', scale, 0, 0).
source(method('Text', scale, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 122).
method('Text', setAlign, 1, 1).
source(method('Text', setAlign, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 74).
method('Text', setBackground, 1, 1).
source(method('Text', setBackground, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 90).
method('Text', setBackgroundColor, 1, 1).
source(method('Text', setBackgroundColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 96).
method('Text', setColor, 1, 1).
source(method('Text', setColor, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 59).
method('Text', setFormatted, 1, 1).
source(method('Text', setFormatted, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 63).
method('Text', setMaxLines, 1, 1).
source(method('Text', setMaxLines, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 120).
method('Text', setMaxWidth, 1, 1).
source(method('Text', setMaxWidth, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 132).
method('Text', setScale, 1, 1).
source(method('Text', setScale, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 124).
method('Text', setShadow, 1, 1).
source(method('Text', setShadow, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 70).
method('Text', setString, 1, 1).
source(method('Text', setString, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 52).
method('Text', setX, 1, 1).
source(method('Text', setX, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 102).
method('Text', setY, 1, 1).
source(method('Text', setY, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 106).
method('Text', shadow, 0, 0).
source(method('Text', shadow, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 68).
method('Text', string, 0, 0).
source(method('Text', string, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 50).
method('Text', toString, 0, 0).
source(method('Text', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 210).
method('Text', width, 0, 0).
source(method('Text', width, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 114).
method('Text', x, 0, 0).
source(method('Text', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 100).
method('Text', y, 0, 0).
source(method('Text', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 104).
returns('Text', 'Align', 'Text.Align').
source(returns('Text', 'Align', 'Text.Align'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 218).
returns('Text', align, 'Text.Align').
source(returns('Text', align, 'Text.Align'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 72).
returns('Text', draw, 'Text').
source(returns('Text', draw, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 150).
returns('Text', getAlign, 'Text.Align').
source(returns('Text', getAlign, 'Text.Align'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 72).
returns('Text', setAlign, 'Text').
source(returns('Text', setAlign, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 74).
returns('Text', setBackground, 'Text').
source(returns('Text', setBackground, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 90).
returns('Text', setBackgroundColor, 'Text').
source(returns('Text', setBackgroundColor, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 96).
returns('Text', setColor, 'Text').
source(returns('Text', setColor, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 59).
returns('Text', setFormatted, 'Text').
source(returns('Text', setFormatted, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 63).
returns('Text', setMaxLines, 'Text').
source(returns('Text', setMaxLines, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 120).
returns('Text', setMaxWidth, 'Text').
source(returns('Text', setMaxWidth, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 132).
returns('Text', setScale, 'Text').
source(returns('Text', setScale, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 124).
returns('Text', setShadow, 'Text').
source(returns('Text', setShadow, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 70).
returns('Text', setString, 'Text').
source(returns('Text', setString, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 52).
returns('Text', setX, 'Text').
source(returns('Text', setX, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 102).
returns('Text', setY, 'Text').
source(returns('Text', setY, 'Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 106).
complete_owner('Text').
source(complete_owner('Text'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 9).

% --- Text.Align (enum com.chattriggers.ctjs.api.render.Text.Align) ---
method('Text.Align', 'CENTER', 0, 0).
source(method('Text.Align', 'CENTER', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 219).
method('Text.Align', 'LEFT', 0, 0).
source(method('Text.Align', 'LEFT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 219).
method('Text.Align', 'RIGHT', 0, 0).
source(method('Text.Align', 'RIGHT', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 219).
method('Text.Align', entries, 0, 0).
source(method('Text.Align', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 218).
method('Text.Align', getEntries, 0, 0).
source(method('Text.Align', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 218).
method('Text.Align', valueOf, 1, 1).
source(method('Text.Align', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 218).
method('Text.Align', values, 0, 0).
source(method('Text.Align', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 218).
returns('Text.Align', 'CENTER', 'Text.Align').
source(returns('Text.Align', 'CENTER', 'Text.Align'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 219).
returns('Text.Align', 'LEFT', 'Text.Align').
source(returns('Text.Align', 'LEFT', 'Text.Align'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 219).
returns('Text.Align', 'RIGHT', 'Text.Align').
source(returns('Text.Align', 'RIGHT', 'Text.Align'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 219).
returns('Text.Align', valueOf, 'Text.Align').
source(returns('Text.Align', valueOf, 'Text.Align'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Text.kt', 218).

% --- TextComponent (class com.chattriggers.ctjs.api.message.TextComponent) ---
method('TextComponent', actionBar, 0, 0).
source(method('TextComponent', actionBar, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 217).
method('TextComponent', chat, 0, 0).
source(method('TextComponent', chat, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 192).
method('TextComponent', chatLineId, 0, 0).
source(method('TextComponent', chatLineId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 113).
method('TextComponent', contains, 1, 1).
source(method('TextComponent', contains, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 269).
method('TextComponent', containsAll, 1, 1).
source(method('TextComponent', containsAll, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 271).
method('TextComponent', contents, 0, 0).
source(method('TextComponent', contents, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 247).
method('TextComponent', delete, 0, 0).
source(method('TextComponent', delete, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 179).
method('TextComponent', edit, 0, inf).
source(method('TextComponent', edit, 0, inf), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 162).
method('TextComponent', empty, 0, 0).
source(method('TextComponent', empty, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 277).
method('TextComponent', formattedText, 0, 0).
source(method('TextComponent', formattedText, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 101).
method('TextComponent', get, 1, 1).
source(method('TextComponent', get, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 273).
method('TextComponent', getChatLineId, 0, 0).
source(method('TextComponent', getChatLineId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 113).
method('TextComponent', getContents, 0, 0).
source(method('TextComponent', getContents, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 247).
method('TextComponent', getFormattedText, 0, 0).
source(method('TextComponent', getFormattedText, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 101).
method('TextComponent', getSiblings, 0, 0).
source(method('TextComponent', getSiblings, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 253).
method('TextComponent', getSize, 0, 0).
source(method('TextComponent', getSize, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 267).
method('TextComponent', getString, 0, 0).
source(method('TextComponent', getString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 249).
method('TextComponent', getStyle, 0, 0).
source(method('TextComponent', getStyle, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 251).
method('TextComponent', getUnformattedText, 0, 0).
source(method('TextComponent', getUnformattedText, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 94).
method('TextComponent', getVisualOrderText, 0, 0).
source(method('TextComponent', getVisualOrderText, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 255).
method('TextComponent', indexOf, 1, 1).
source(method('TextComponent', indexOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 275).
method('TextComponent', isEmpty, 0, 0).
source(method('TextComponent', isEmpty, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 277).
method('TextComponent', isRecursive, 0, 0).
source(method('TextComponent', isRecursive, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 128).
method('TextComponent', iterator, 0, 0).
source(method('TextComponent', iterator, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 279).
method('TextComponent', recursive, 0, 0).
source(method('TextComponent', recursive, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 128).
method('TextComponent', siblings, 0, 0).
source(method('TextComponent', siblings, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 253).
method('TextComponent', size, 0, 0).
source(method('TextComponent', size, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 267).
method('TextComponent', string, 0, 0).
source(method('TextComponent', string, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 249).
method('TextComponent', style, 0, 0).
source(method('TextComponent', style, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 251).
method('TextComponent', toString, 0, 0).
source(method('TextComponent', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 230).
method('TextComponent', unformattedText, 0, 0).
source(method('TextComponent', unformattedText, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 94).
method('TextComponent', visualOrderText, 0, 0).
source(method('TextComponent', visualOrderText, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 255).
method('TextComponent', withChatLineId, 0, 1).
source(method('TextComponent', withChatLineId, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 119).
method('TextComponent', withRecursive, 0, 1).
source(method('TextComponent', withRecursive, 0, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 136).
method('TextComponent', withText, 1, 1).
source(method('TextComponent', withText, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 142).
method('TextComponent', withTextAt, 2, 2).
source(method('TextComponent', withTextAt, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 148).
method('TextComponent', withoutTextAt, 1, 1).
source(method('TextComponent', withoutTextAt, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 154).
returns('TextComponent', actionBar, 'TextComponent').
source(returns('TextComponent', actionBar, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 217).
returns('TextComponent', chat, 'TextComponent').
source(returns('TextComponent', chat, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 192).
returns('TextComponent', delete, 'TextComponent').
source(returns('TextComponent', delete, 'TextComponent'), 'src/main/kotlin/com/chattriggers/ctjs/api/message/TextComponent.kt', 179).

% --- Thread (class com.chattriggers.ctjs.engine.WrappedThread) ---
method('Thread', 'Companion', 0, 0).
source(method('Thread', 'Companion', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 33).
method('Thread', alive, 0, 0).
source(method('Thread', alive, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 28).
method('Thread', currentThread, 0, 0).
source(method('Thread', currentThread, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 39).
method('Thread', destroy, 0, 0).
source(method('Thread', destroy, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 27).
method('Thread', getId, 0, 0).
source(method('Thread', getId, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 31).
method('Thread', id, 0, 0).
source(method('Thread', id, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 31).
method('Thread', interrupt, 0, 0).
source(method('Thread', interrupt, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 25).
method('Thread', interrupted, 0, 0).
source(method('Thread', interrupted, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 26).
method('Thread', isAlive, 0, 0).
source(method('Thread', isAlive, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 28).
method('Thread', isInterrupted, 0, 0).
source(method('Thread', isInterrupted, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 26).
method('Thread', resume, 0, 0).
source(method('Thread', resume, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 30).
method('Thread', run, 0, 0).
source(method('Thread', run, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 23).
method('Thread', sleep, 1, 2).
source(method('Thread', sleep, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 36).
method('Thread', start, 0, 0).
source(method('Thread', start, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 9).
method('Thread', stop, 0, 0).
source(method('Thread', stop, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 24).
method('Thread', suspend, 0, 0).
source(method('Thread', suspend, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 29).
complete_owner('Thread').
source(complete_owner('Thread'), 'src/main/kotlin/com/chattriggers/ctjs/engine/WrappedThread.kt', 8).

% --- Toast (class com.chattriggers.ctjs.api.render.Toast) ---
method('Toast', background, 0, 0).
source(method('Toast', background, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 46).
method('Toast', description, 0, 0).
source(method('Toast', description, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 41).
method('Toast', displayTime, 0, 0).
source(method('Toast', displayTime, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 65).
method('Toast', extractRenderState, 3, 3).
source(method('Toast', extractRenderState, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 108).
method('Toast', getBackground, 0, 0).
source(method('Toast', getBackground, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 46).
method('Toast', getDescription, 0, 0).
source(method('Toast', getDescription, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 41).
method('Toast', getDisplayTime, 0, 0).
source(method('Toast', getDisplayTime, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 65).
method('Toast', getIcon, 0, 0).
source(method('Toast', getIcon, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 51).
method('Toast', getTitle, 0, 0).
source(method('Toast', getTitle, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 36).
method('Toast', getWantedVisibility, 0, 0).
source(method('Toast', getWantedVisibility, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 96).
method('Toast', height, 0, 0).
source(method('Toast', height, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 89).
method('Toast', icon, 0, 0).
source(method('Toast', icon, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 51).
method('Toast', setBackground, 1, 1).
source(method('Toast', setBackground, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 46).
method('Toast', setDescription, 1, 1).
source(method('Toast', setDescription, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 41).
method('Toast', setDisplayTime, 1, 1).
source(method('Toast', setDisplayTime, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 65).
method('Toast', setIcon, 1, 1).
source(method('Toast', setIcon, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 51).
method('Toast', setTitle, 1, 1).
source(method('Toast', setTitle, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 36).
method('Toast', show, 0, 0).
source(method('Toast', show, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 91).
method('Toast', title, 0, 0).
source(method('Toast', title, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 36).
method('Toast', update, 2, 2).
source(method('Toast', update, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 98).
method('Toast', wantedVisibility, 0, 0).
source(method('Toast', wantedVisibility, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 96).
method('Toast', width, 0, 0).
source(method('Toast', width, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 88).
returns('Toast', show, 'Toast').
source(returns('Toast', show, 'Toast'), 'src/main/kotlin/com/chattriggers/ctjs/api/render/Toast.kt', 91).

% --- Trigger (class com.chattriggers.ctjs.api.triggers.Trigger) ---
method('Trigger', 'Priority', 0, 0).
source(method('Trigger', 'Priority', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 75).
method('Trigger', compareTo, 1, 1).
source(method('Trigger', compareTo, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 68).
method('Trigger', getMethod, 0, 0).
source(method('Trigger', getMethod, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 7).
method('Trigger', getType, 0, 0).
source(method('Trigger', getType, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 8).
method('Trigger', isRegistered, 0, 0).
source(method('Trigger', isRegistered, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 12).
method('Trigger', method, 0, 0).
source(method('Trigger', method, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 7).
method('Trigger', register, 0, 0).
source(method('Trigger', register, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 43).
method('Trigger', registered, 0, 0).
source(method('Trigger', registered, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 12).
method('Trigger', setMethod, 1, 1).
source(method('Trigger', setMethod, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 7).
method('Trigger', setPriority, 1, 1).
source(method('Trigger', setPriority, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 27).
method('Trigger', setType, 1, 1).
source(method('Trigger', setType, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 8).
method('Trigger', type, 0, 0).
source(method('Trigger', type, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 8).
method('Trigger', unregister, 0, 0).
source(method('Trigger', unregister, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 54).
returns('Trigger', 'Priority', 'Trigger.Priority').
source(returns('Trigger', 'Priority', 'Trigger.Priority'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 75).
returns('Trigger', getType, 'ITriggerType').
source(returns('Trigger', getType, 'ITriggerType'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 8).
returns('Trigger', register, 'Trigger').
source(returns('Trigger', register, 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 43).
returns('Trigger', setPriority, 'Trigger').
source(returns('Trigger', setPriority, 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 27).
returns('Trigger', type, 'ITriggerType').
source(returns('Trigger', type, 'ITriggerType'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 8).
returns('Trigger', unregister, 'Trigger').
source(returns('Trigger', unregister, 'Trigger'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 54).

% --- Trigger.Priority (enum com.chattriggers.ctjs.api.triggers.Trigger.Priority) ---
method('Trigger.Priority', 'HIGH', 0, 0).
source(method('Trigger.Priority', 'HIGH', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 78).
method('Trigger.Priority', 'HIGHEST', 0, 0).
source(method('Trigger.Priority', 'HIGHEST', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 77).
method('Trigger.Priority', 'LOW', 0, 0).
source(method('Trigger.Priority', 'LOW', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 80).
method('Trigger.Priority', 'LOWEST', 0, 0).
source(method('Trigger.Priority', 'LOWEST', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 81).
method('Trigger.Priority', 'NORMAL', 0, 0).
source(method('Trigger.Priority', 'NORMAL', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 79).
method('Trigger.Priority', entries, 0, 0).
source(method('Trigger.Priority', entries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 75).
method('Trigger.Priority', getEntries, 0, 0).
source(method('Trigger.Priority', getEntries, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 75).
method('Trigger.Priority', valueOf, 1, 1).
source(method('Trigger.Priority', valueOf, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 75).
method('Trigger.Priority', values, 0, 0).
source(method('Trigger.Priority', values, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 75).
returns('Trigger.Priority', 'HIGH', 'Trigger.Priority').
source(returns('Trigger.Priority', 'HIGH', 'Trigger.Priority'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 78).
returns('Trigger.Priority', 'HIGHEST', 'Trigger.Priority').
source(returns('Trigger.Priority', 'HIGHEST', 'Trigger.Priority'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 77).
returns('Trigger.Priority', 'LOW', 'Trigger.Priority').
source(returns('Trigger.Priority', 'LOW', 'Trigger.Priority'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 80).
returns('Trigger.Priority', 'LOWEST', 'Trigger.Priority').
source(returns('Trigger.Priority', 'LOWEST', 'Trigger.Priority'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 81).
returns('Trigger.Priority', 'NORMAL', 'Trigger.Priority').
source(returns('Trigger.Priority', 'NORMAL', 'Trigger.Priority'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 79).
returns('Trigger.Priority', valueOf, 'Trigger.Priority').
source(returns('Trigger.Priority', valueOf, 'Trigger.Priority'), 'src/main/kotlin/com/chattriggers/ctjs/api/triggers/Trigger.kt', 75).

% --- TriggerRegister (object com.chattriggers.ctjs.engine.Register) ---
method('TriggerRegister', 'INSTANCE', 0, 0).
source(method('TriggerRegister', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 6).
method('TriggerRegister', createCustomTrigger, 1, 1).
source(method('TriggerRegister', createCustomTrigger, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 41).
method('TriggerRegister', register, 2, 2).
source(method('TriggerRegister', register, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 28).
method('TriggerRegister', registerActionBar, 1, 1).
source(method('TriggerRegister', registerActionBar, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 89).
method('TriggerRegister', registerChat, 1, 1).
source(method('TriggerRegister', registerChat, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 68).
method('TriggerRegister', registerClicked, 1, 1).
source(method('TriggerRegister', registerClicked, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 137).
method('TriggerRegister', registerCommand, 1, 1).
source(method('TriggerRegister', registerCommand, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 377).
method('TriggerRegister', registerDragged, 1, 1).
source(method('TriggerRegister', registerDragged, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 177).
method('TriggerRegister', registerDrawBlockHighlight, 1, 1).
source(method('TriggerRegister', registerDrawBlockHighlight, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 326).
method('TriggerRegister', registerDropItem, 1, 1).
source(method('TriggerRegister', registerDropItem, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 431).
method('TriggerRegister', registerEntityDamage, 1, 1).
source(method('TriggerRegister', registerEntityDamage, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 508).
method('TriggerRegister', registerEntityDeath, 1, 1).
source(method('TriggerRegister', registerEntityDeath, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 522).
method('TriggerRegister', registerGameLoad, 1, 1).
source(method('TriggerRegister', registerGameLoad, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 343).
method('TriggerRegister', registerGameUnload, 1, 1).
source(method('TriggerRegister', registerGameUnload, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 359).
method('TriggerRegister', registerGuiClosed, 1, 1).
source(method('TriggerRegister', registerGuiClosed, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 412).
method('TriggerRegister', registerGuiKey, 1, 1).
source(method('TriggerRegister', registerGuiKey, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 561).
method('TriggerRegister', registerGuiMouseClick, 1, 1).
source(method('TriggerRegister', registerGuiMouseClick, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 584).
method('TriggerRegister', registerGuiMouseDrag, 1, 1).
source(method('TriggerRegister', registerGuiMouseDrag, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 608).
method('TriggerRegister', registerGuiOpened, 1, 1).
source(method('TriggerRegister', registerGuiOpened, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 395).
method('TriggerRegister', registerGuiRender, 1, 1).
source(method('TriggerRegister', registerGuiRender, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 541).
method('TriggerRegister', registerItemTooltip, 1, 1).
source(method('TriggerRegister', registerItemTooltip, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 472).
method('TriggerRegister', registerMessageSent, 1, 1).
source(method('TriggerRegister', registerMessageSent, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 449).
method('TriggerRegister', registerPacketReceived, 1, 1).
source(method('TriggerRegister', registerPacketReceived, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 648).
method('TriggerRegister', registerPacketSent, 1, 1).
source(method('TriggerRegister', registerPacketSent, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 628).
method('TriggerRegister', registerPlayerInteract, 1, 1).
source(method('TriggerRegister', registerPlayerInteract, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 494).
method('TriggerRegister', registerPostGuiRender, 1, 1).
source(method('TriggerRegister', registerPostGuiRender, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 737).
method('TriggerRegister', registerPostRenderWorld, 1, 1).
source(method('TriggerRegister', registerPostRenderWorld, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 276).
method('TriggerRegister', registerPreRenderWorld, 1, 1).
source(method('TriggerRegister', registerPreRenderWorld, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 259).
method('TriggerRegister', registerRenderBlockEntity, 1, 1).
source(method('TriggerRegister', registerRenderBlockEntity, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 718).
method('TriggerRegister', registerRenderEntity, 1, 1).
source(method('TriggerRegister', registerRenderEntity, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 697).
method('TriggerRegister', registerRenderOverlay, 1, 1).
source(method('TriggerRegister', registerRenderOverlay, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 290).
method('TriggerRegister', registerRenderPlayerList, 1, 1).
source(method('TriggerRegister', registerRenderPlayerList, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 308).
method('TriggerRegister', registerRenderWorld, 1, 1).
source(method('TriggerRegister', registerRenderWorld, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 244).
method('TriggerRegister', registerScrolled, 1, 1).
source(method('TriggerRegister', registerScrolled, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 156).
method('TriggerRegister', registerServerConnect, 1, 1).
source(method('TriggerRegister', registerServerConnect, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 662).
method('TriggerRegister', registerServerDisconnect, 1, 1).
source(method('TriggerRegister', registerServerDisconnect, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 676).
method('TriggerRegister', registerSoundPlay, 1, 1).
source(method('TriggerRegister', registerSoundPlay, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 200).
method('TriggerRegister', registerSpawnParticle, 1, 1).
source(method('TriggerRegister', registerSpawnParticle, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 755).
method('TriggerRegister', registerStep, 1, 1).
source(method('TriggerRegister', registerStep, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 238).
method('TriggerRegister', registerTick, 1, 1).
source(method('TriggerRegister', registerTick, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 217).
method('TriggerRegister', registerWorldLoad, 1, 1).
source(method('TriggerRegister', registerWorldLoad, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 103).
method('TriggerRegister', registerWorldUnload, 1, 1).
source(method('TriggerRegister', registerWorldUnload, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 117).
returns('TriggerRegister', 'INSTANCE', 'TriggerRegister').
source(returns('TriggerRegister', 'INSTANCE', 'TriggerRegister'), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 6).
complete_owner('TriggerRegister').
source(complete_owner('TriggerRegister'), 'src/main/kotlin/com/chattriggers/ctjs/engine/Register.kt', 6).

% --- Vec2f (class com.chattriggers.ctjs.api.vec.Vec2f) ---
method('Vec2f', angleTo, 1, 1).
source(method('Vec2f', angleTo, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 19).
method('Vec2f', component1, 0, 0).
source(method('Vec2f', component1, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 6).
method('Vec2f', component2, 0, 0).
source(method('Vec2f', component2, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 6).
method('Vec2f', copy, 2, 2).
source(method('Vec2f', copy, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 6).
method('Vec2f', dotProduct, 1, 1).
source(method('Vec2f', dotProduct, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 17).
method('Vec2f', getX, 0, 0).
source(method('Vec2f', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 6).
method('Vec2f', getY, 0, 0).
source(method('Vec2f', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 6).
method('Vec2f', magnitude, 0, 0).
source(method('Vec2f', magnitude, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 9).
method('Vec2f', magnitudeSquared, 0, 0).
source(method('Vec2f', magnitudeSquared, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 7).
method('Vec2f', minus, 1, 1).
source(method('Vec2f', minus, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 31).
method('Vec2f', normalized, 0, 0).
source(method('Vec2f', normalized, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 23).
method('Vec2f', plus, 1, 1).
source(method('Vec2f', plus, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 29).
method('Vec2f', scaled, 1, 2).
source(method('Vec2f', scaled, 1, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 13).
method('Vec2f', toString, 0, 0).
source(method('Vec2f', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 33).
method('Vec2f', translated, 2, 2).
source(method('Vec2f', translated, 2, 2), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 11).
method('Vec2f', unaryMinus, 0, 0).
source(method('Vec2f', unaryMinus, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 27).
method('Vec2f', x, 0, 0).
source(method('Vec2f', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 6).
method('Vec2f', y, 0, 0).
source(method('Vec2f', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 6).
returns('Vec2f', copy, 'Vec2f').
source(returns('Vec2f', copy, 'Vec2f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 6).
returns('Vec2f', plus, 'Vec2f').
source(returns('Vec2f', plus, 'Vec2f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 29).
returns('Vec2f', scaled, 'Vec2f').
source(returns('Vec2f', scaled, 'Vec2f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 13).
returns('Vec2f', translated, 'Vec2f').
source(returns('Vec2f', translated, 'Vec2f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 11).
returns('Vec2f', unaryMinus, 'Vec2f').
source(returns('Vec2f', unaryMinus, 'Vec2f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 27).
complete_owner('Vec2f').
source(complete_owner('Vec2f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec2f.kt', 6).

% --- Vec3f (class com.chattriggers.ctjs.api.vec.Vec3f) ---
method('Vec3f', angleTo, 1, 1).
source(method('Vec3f', angleTo, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 27).
method('Vec3f', component1, 0, 0).
source(method('Vec3f', component1, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 6).
method('Vec3f', component2, 0, 0).
source(method('Vec3f', component2, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 6).
method('Vec3f', component3, 0, 0).
source(method('Vec3f', component3, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 6).
method('Vec3f', copy, 3, 3).
source(method('Vec3f', copy, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 6).
method('Vec3f', crossProduct, 1, 1).
source(method('Vec3f', crossProduct, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 19).
method('Vec3f', dotProduct, 1, 1).
source(method('Vec3f', dotProduct, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 25).
method('Vec3f', getX, 0, 0).
source(method('Vec3f', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 7).
method('Vec3f', getY, 0, 0).
source(method('Vec3f', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 7).
method('Vec3f', getZ, 0, 0).
source(method('Vec3f', getZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 7).
method('Vec3f', magnitude, 0, 0).
source(method('Vec3f', magnitude, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 11).
method('Vec3f', magnitudeSquared, 0, 0).
source(method('Vec3f', magnitudeSquared, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 9).
method('Vec3f', minus, 1, 1).
source(method('Vec3f', minus, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 39).
method('Vec3f', normalized, 0, 0).
source(method('Vec3f', normalized, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 31).
method('Vec3f', plus, 1, 1).
source(method('Vec3f', plus, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 37).
method('Vec3f', scaled, 1, 3).
source(method('Vec3f', scaled, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 15).
method('Vec3f', toString, 0, 0).
source(method('Vec3f', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 41).
method('Vec3f', translated, 3, 3).
source(method('Vec3f', translated, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 13).
method('Vec3f', unaryMinus, 0, 0).
source(method('Vec3f', unaryMinus, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 35).
method('Vec3f', x, 0, 0).
source(method('Vec3f', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 7).
method('Vec3f', y, 0, 0).
source(method('Vec3f', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 7).
method('Vec3f', z, 0, 0).
source(method('Vec3f', z, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 7).
returns('Vec3f', copy, 'Vec3f').
source(returns('Vec3f', copy, 'Vec3f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 6).
returns('Vec3f', crossProduct, 'Vec3f').
source(returns('Vec3f', crossProduct, 'Vec3f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 19).
returns('Vec3f', plus, 'Vec3f').
source(returns('Vec3f', plus, 'Vec3f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 37).
returns('Vec3f', scaled, 'Vec3f').
source(returns('Vec3f', scaled, 'Vec3f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 15).
returns('Vec3f', translated, 'Vec3f').
source(returns('Vec3f', translated, 'Vec3f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 13).
returns('Vec3f', unaryMinus, 'Vec3f').
source(returns('Vec3f', unaryMinus, 'Vec3f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 35).
complete_owner('Vec3f').
source(complete_owner('Vec3f'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3f.kt', 6).

% --- Vec3i (class com.chattriggers.ctjs.api.vec.Vec3i) ---
method('Vec3i', angleTo, 1, 1).
source(method('Vec3i', angleTo, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 28).
method('Vec3i', crossProduct, 1, 1).
source(method('Vec3i', crossProduct, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 20).
method('Vec3i', dotProduct, 1, 1).
source(method('Vec3i', dotProduct, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 26).
method('Vec3i', equals, 1, 1).
source(method('Vec3i', equals, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 44).
method('Vec3i', getX, 0, 0).
source(method('Vec3i', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 8).
method('Vec3i', getY, 0, 0).
source(method('Vec3i', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 8).
method('Vec3i', getZ, 0, 0).
source(method('Vec3i', getZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 8).
method('Vec3i', hashCode, 0, 0).
source(method('Vec3i', hashCode, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 42).
method('Vec3i', magnitude, 0, 0).
source(method('Vec3i', magnitude, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 12).
method('Vec3i', magnitudeSquared, 0, 0).
source(method('Vec3i', magnitudeSquared, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 10).
method('Vec3i', minus, 1, 1).
source(method('Vec3i', minus, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 40).
method('Vec3i', normalized, 0, 0).
source(method('Vec3i', normalized, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 32).
method('Vec3i', plus, 1, 1).
source(method('Vec3i', plus, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 38).
method('Vec3i', scaled, 1, 3).
source(method('Vec3i', scaled, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 16).
method('Vec3i', toString, 0, 0).
source(method('Vec3i', toString, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 46).
method('Vec3i', translated, 3, 3).
source(method('Vec3i', translated, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 14).
method('Vec3i', unaryMinus, 0, 0).
source(method('Vec3i', unaryMinus, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 36).
method('Vec3i', x, 0, 0).
source(method('Vec3i', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 8).
method('Vec3i', y, 0, 0).
source(method('Vec3i', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 8).
method('Vec3i', z, 0, 0).
source(method('Vec3i', z, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 8).
returns('Vec3i', crossProduct, 'Vec3i').
source(returns('Vec3i', crossProduct, 'Vec3i'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 20).
returns('Vec3i', plus, 'Vec3i').
source(returns('Vec3i', plus, 'Vec3i'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 38).
returns('Vec3i', scaled, 'Vec3i').
source(returns('Vec3i', scaled, 'Vec3i'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 16).
returns('Vec3i', translated, 'Vec3i').
source(returns('Vec3i', translated, 'Vec3i'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 14).
returns('Vec3i', unaryMinus, 'Vec3i').
source(returns('Vec3i', unaryMinus, 'Vec3i'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 36).
complete_owner('Vec3i').
source(complete_owner('Vec3i'), 'src/main/kotlin/com/chattriggers/ctjs/api/vec/Vec3i.kt', 7).

% --- World (object com.chattriggers.ctjs.api.world.World) ---
method('World', 'BorderWrapper', 0, 0).
source(method('World', 'BorderWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 236).
method('World', 'INSTANCE', 0, 0).
source(method('World', 'INSTANCE', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 41).
method('World', 'ParticleWrapper', 0, 0).
source(method('World', 'ParticleWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 299).
method('World', 'SpawnWrapper', 0, 0).
source(method('World', 'SpawnWrapper', 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 276).
method('World', allBlockEntities, 0, 0).
source(method('World', allBlockEntities, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 198).
method('World', allEntities, 0, 0).
source(method('World', allEntities, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 182).
method('World', allPlayers, 0, 0).
source(method('World', allPlayers, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 164).
method('World', border, 0, 0).
source(method('World', border, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 52).
method('World', difficulty, 0, 0).
source(method('World', difficulty, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 76).
method('World', getAllBlockEntities, 0, 0).
source(method('World', getAllBlockEntities, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 198).
method('World', getAllBlockEntitiesOfType, 1, 1).
source(method('World', getAllBlockEntitiesOfType, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 215).
method('World', getAllEntities, 0, 0).
source(method('World', getAllEntities, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 182).
method('World', getAllEntitiesOfType, 1, 1).
source(method('World', getAllEntitiesOfType, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 191).
method('World', getAllPlayers, 0, 0).
source(method('World', getAllPlayers, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 164).
method('World', getBlockAt, 1, 3).
source(method('World', getBlockAt, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 90).
method('World', getBlockLightLevel, 1, 3).
source(method('World', getBlockLightLevel, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 145).
method('World', getBlockStateAt, 1, 1).
source(method('World', getBlockStateAt, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 110).
method('World', getChunk, 3, 3).
source(method('World', getChunk, 3, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 179).
method('World', getDifficulty, 0, 0).
source(method('World', getDifficulty, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 76).
method('World', getPlayerByName, 1, 1).
source(method('World', getPlayerByName, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 173).
method('World', getRainingStrength, 0, 0).
source(method('World', getRainingStrength, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 70).
method('World', getSkyLightLevel, 1, 3).
source(method('World', getSkyLightLevel, 1, 3), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 123).
method('World', getTicksPerSecond, 0, 0).
source(method('World', getTicksPerSecond, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 228).
method('World', getTime, 0, 0).
source(method('World', getTime, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 73).
method('World', getWorld, 0, 0).
source(method('World', getWorld, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 61).
method('World', hasPlayer, 1, 1).
source(method('World', hasPlayer, 1, 1), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 176).
method('World', isLoaded, 0, 0).
source(method('World', isLoaded, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 64).
method('World', isRaining, 0, 0).
source(method('World', isRaining, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 67).
method('World', loaded, 0, 0).
source(method('World', loaded, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 64).
method('World', particle, 0, 0).
source(method('World', particle, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 49).
method('World', raining, 0, 0).
source(method('World', raining, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 67).
method('World', rainingStrength, 0, 0).
source(method('World', rainingStrength, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 70).
method('World', spawn, 0, 0).
source(method('World', spawn, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 46).
method('World', ticksPerSecond, 0, 0).
source(method('World', ticksPerSecond, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 228).
method('World', time, 0, 0).
source(method('World', time, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 73).
method('World', toMC, 0, 0).
source(method('World', toMC, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 43).
method('World', world, 0, 0).
source(method('World', world, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 61).
returns('World', 'BorderWrapper', 'World.BorderWrapper').
source(returns('World', 'BorderWrapper', 'World.BorderWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 236).
returns('World', 'INSTANCE', 'World').
source(returns('World', 'INSTANCE', 'World'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 41).
returns('World', 'ParticleWrapper', 'World.ParticleWrapper').
source(returns('World', 'ParticleWrapper', 'World.ParticleWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 299).
returns('World', 'SpawnWrapper', 'World.SpawnWrapper').
source(returns('World', 'SpawnWrapper', 'World.SpawnWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 276).
returns('World', border, 'World.BorderWrapper').
source(returns('World', border, 'World.BorderWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 52).
returns('World', difficulty, 'Settings.Difficulty').
source(returns('World', difficulty, 'Settings.Difficulty'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 76).
returns('World', getChunk, 'Chunk').
source(returns('World', getChunk, 'Chunk'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 179).
returns('World', getDifficulty, 'Settings.Difficulty').
source(returns('World', getDifficulty, 'Settings.Difficulty'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 76).
returns('World', particle, 'World.ParticleWrapper').
source(returns('World', particle, 'World.ParticleWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 49).
returns('World', spawn, 'World.SpawnWrapper').
source(returns('World', spawn, 'World.SpawnWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 46).
complete_owner('World').
source(complete_owner('World'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 41).

% --- World.BorderWrapper (class com.chattriggers.ctjs.api.world.World.BorderWrapper) ---
method('World.BorderWrapper', centerX, 0, 0).
source(method('World.BorderWrapper', centerX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 242).
method('World.BorderWrapper', centerZ, 0, 0).
source(method('World.BorderWrapper', centerZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 249).
method('World.BorderWrapper', getCenterX, 0, 0).
source(method('World.BorderWrapper', getCenterX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 242).
method('World.BorderWrapper', getCenterZ, 0, 0).
source(method('World.BorderWrapper', getCenterZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 249).
method('World.BorderWrapper', getSize, 0, 0).
source(method('World.BorderWrapper', getSize, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 256).
method('World.BorderWrapper', getTargetSize, 0, 0).
source(method('World.BorderWrapper', getTargetSize, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 263).
method('World.BorderWrapper', getTimeUntilTarget, 0, 0).
source(method('World.BorderWrapper', getTimeUntilTarget, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 270).
method('World.BorderWrapper', size, 0, 0).
source(method('World.BorderWrapper', size, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 256).
method('World.BorderWrapper', targetSize, 0, 0).
source(method('World.BorderWrapper', targetSize, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 263).
method('World.BorderWrapper', timeUntilTarget, 0, 0).
source(method('World.BorderWrapper', timeUntilTarget, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 270).
complete_owner('World.BorderWrapper').
source(complete_owner('World.BorderWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 236).

% --- World.ParticleWrapper (class com.chattriggers.ctjs.api.world.World.ParticleWrapper) ---
method('World.ParticleWrapper', getParticleNames, 0, 0).
source(method('World.ParticleWrapper', getParticleNames, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 306).
method('World.ParticleWrapper', particleNames, 0, 0).
source(method('World.ParticleWrapper', particleNames, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 306).
method('World.ParticleWrapper', spawnParticle, 1, 7).
source(method('World.ParticleWrapper', spawnParticle, 1, 7), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 321).
returns('World.ParticleWrapper', spawnParticle, 'Particle').
source(returns('World.ParticleWrapper', spawnParticle, 'Particle'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 321).
complete_owner('World.ParticleWrapper').
source(complete_owner('World.ParticleWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 299).

% --- World.SpawnWrapper (class com.chattriggers.ctjs.api.world.World.SpawnWrapper) ---
method('World.SpawnWrapper', getX, 0, 0).
source(method('World.SpawnWrapper', getX, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 282).
method('World.SpawnWrapper', getY, 0, 0).
source(method('World.SpawnWrapper', getY, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 289).
method('World.SpawnWrapper', getZ, 0, 0).
source(method('World.SpawnWrapper', getZ, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 296).
method('World.SpawnWrapper', x, 0, 0).
source(method('World.SpawnWrapper', x, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 282).
method('World.SpawnWrapper', y, 0, 0).
source(method('World.SpawnWrapper', y, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 289).
method('World.SpawnWrapper', z, 0, 0).
source(method('World.SpawnWrapper', z, 0, 0), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 296).
complete_owner('World.SpawnWrapper').
source(complete_owner('World.SpawnWrapper'), 'src/main/kotlin/com/chattriggers/ctjs/api/world/World.kt', 276).
