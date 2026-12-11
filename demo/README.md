# Demo Scripts (ChatTriggers 3.0.0-beta / MC 26.2)

Demo-only standalone CTJS scripts verified against the KBS-CTJS knowledge base (`0 UNSUPPORTED`).

- `move-delta.js`: Moves the player by a target `(dx, dz)` delta or forward distance via `Client.getKeyBindFromDescription("key.keyboard.w" | "key.keyboard.s" | "key.keyboard.a" | "key.keyboard.d")` (MC 26.2 `KeyMapping.saveString()` keys), `KeyBind.setState(...)`, `Player.getX()`/`getZ()`/`getYaw()`/`getMotionX()`/`getMotionZ()`, and `tick`.
  - `/gerak` — move `+5` blocks in the current facing direction
  - `/gerak <dist>` — move `dist` blocks in the current facing direction
  - `/gerak <dx> <dz>` — move by exact world-space delta `(dx, dz)`
  - `/gerak stop` — stop immediately and release movement keys
- `move-slot.js`: Moves or swaps an item between container slots via `Player.getContainer()` and `Inventory.click(slot, false, "LEFT")`.
  - `/pindahslot` — move slot `9 -> 36` (top-left main inventory -> hotbar slot 1 in survival inventory) after opening inventory (`E`) or a chest
  - `/pindahslot <from> <to>` — move/swap slot `from -> to` in the next opened container (`0..size-1`)
  - `/pindahslot stop` — cancel a pending move
