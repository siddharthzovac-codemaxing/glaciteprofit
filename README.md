# Glacite Profit (Fabric 26.2 · Unobfuscated · Java 25)

Strictly **client-side, read-only** Hypixel SkyBlock mod built for **Minecraft 26.2**, **Fabric Loader 0.19.3**, **Fabric API 0.152.2+26.2**, **Fabric Loom 1.17-SNAPSHOT**, **Gradle 9.5.1**, and **Java 25**.

## Strict Watchdog & Safety Architecture
- **Zero Mixins**: 100% official Fabric API events (`HudElementRegistry`, `ClientReceiveMessageEvents.GAME`, `ClientTickEvents.END_CLIENT_TICK`, `ItemTooltipCallback`, `ClientCommandRegistrationCallback`, `ClientPlayConnectionEvents`, `KeyMappingHelper`).
- **Zero deprecated APIs**: Uses `HudElementRegistry` and `GuiGraphicsExtractor` + `RenderPipelines.GUI_TEXTURED`.
- **Strictly read-only**: Never sends or cancels packets, never automates inputs/clicks/movement/chat, never alters hitboxes, never renders X-ray.
- **No corpses / no powder**: Frozen Corpses, corpse keys/rewards, and all powder types are excluded at both catalog and parser layers.

## Get the Playable `.jar` for Modrinth (Important!)
Modrinth App **only accepts a compiled `.jar` file** (not a `.zip` archive — dropping a `.zip` causes *"unable to infer project type for input file"*).

### Option A — Build in the Cloud (Zero Java Install)
1. Create a free GitHub repository (public or private).
2. Extract this zip and upload the contents (including `.github/workflows/build.yml`).
3. Open the **Actions** tab → click the completed **Build Fabric 26.2 Mod JAR** run → download **`glaciteprofit-fabric-26.2-jar`**.
4. **Extract that downloaded artifact zip ONCE** to get **`glaciteprofit-2.0.0.jar`**.

### Option B — Build Locally (1-Click Script)
1. Install **JDK 25** (Eclipse Temurin 25) and **Gradle 9.5.1+**.
2. Extract this zip and run **`BUILD_MOD.bat`** (Windows) or **`chmod +x build_mod.sh && ./build_mod.sh`** (macOS/Linux).
3. Your compiled mod JAR will appear at:
   `build/libs/glaciteprofit-2.0.0.jar` (ignore `-sources.jar`).

## Add to Fabric 26.2 on Modrinth App
1. Open the **Modrinth App**.
2. Create or open a **Fabric 26.2** instance and make sure **Fabric API** is installed.
3. Click the **folder icon** → **Open folder** → double-click **`mods`**.
4. Drag **ONLY `glaciteprofit-2.0.0.jar`** (must end in **`.jar`**, NOT `.zip`) into `mods/`, and click **Play**!
