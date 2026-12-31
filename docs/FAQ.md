# FAQ

**Are explosions ever cancelled?** No. Paper defers surplus explosions to the next tick; Fabric options that spread work (`denseDefer`) also never delete anything.

**Why does the crater differ from vanilla?** Only `WAVEFRONT` (small blasts, chosen by `AUTO` for power ≤ 5) is allowed to differ. Set `algorithm: RAY_CACHE` for a crater identical to vanilla.

**Is it faster on my server?** Measure it: `/tntopt bench` on your terrain, and spark for the whole server. We do not publish headline multipliers.

**Spigot / Bukkit?** Not supported — the plugin uses Paper-only API.

**Do I need it on the client?** Not for a Fabric server. Install it client-side for particle/TNT-render limits and the Mod Menu screen.

**I used "TNT Optimizer". How do I migrate?** Delete the old jar. Paper imports `plugins/TNTOptimizer/` once automatically. Commands/permissions are unchanged.

**How do I keep a world or a player vanilla?** `worlds.mode/list` (or `/tntopt worlds`) for worlds; the permission `tntoptimizer.bypass` for players; a WorldGuard flag `tnt-optimizer deny` for regions (add-on jar).

**Does it phone home?** No. The update checker is off by default and only reads the public releases API. The bStats build sends nothing unless you set `metrics-plugin-id`.

**Where do I report problems?** [Issues](../../../issues/new/choose); questions go to [Discussions](../../../discussions).
