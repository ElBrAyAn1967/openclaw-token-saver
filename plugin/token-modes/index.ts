/**
 * Token Modes CLI Plugin
 *
 * Comandos CLI para cambiar entre modos de ahorro de tokens:
 * - openclaw ahorro
 * - openclaw normal
 * - openclaw turbo
 * - openclaw ultra
 */

import type { OpenClawPluginApi } from "openclaw/plugin-sdk";
import { execSync } from "node:child_process";
import { existsSync, readFileSync } from "node:fs";
import { homedir } from "node:os";
import { join } from "node:path";

export function activate(api: OpenClawPluginApi) {
  const profilesDir = join(homedir(), ".openclaw", "profiles");

  // Helper function to apply a profile
  const applyProfile = async (mode: string, profileFile: string) => {
    const profilePath = join(profilesDir, profileFile);
    const configPath = join(homedir(), ".openclaw", "openclaw.json");

    if (!existsSync(profilePath)) {
      console.error(`❌ Error: Perfil ${profileFile} no encontrado en ${profilesDir}`);
      console.error(`   Asegúrate de tener el archivo de perfil configurado.`);
      process.exit(1);
    }

    try {
      console.log(`🔄 Aplicando modo ${mode.toUpperCase()}...`);

      // Read profile and current config
      const profile = JSON.parse(readFileSync(profilePath, "utf-8"));
      const currentConfig = JSON.parse(readFileSync(configPath, "utf-8"));

      // Deep merge function
      const deepMerge = (target: any, source: any): any => {
        const output = { ...target };
        for (const key in source) {
          if (source[key] && typeof source[key] === "object" && !Array.isArray(source[key])) {
            output[key] = deepMerge(output[key] || {}, source[key]);
          } else {
            output[key] = source[key];
          }
        }
        return output;
      };

      // Merge and save
      const mergedConfig = deepMerge(currentConfig, profile);
      const fs = require("fs");
      fs.writeFileSync(configPath, JSON.stringify(mergedConfig, null, 2), "utf-8");

      console.log(`\n✅ Modo ${mode.toUpperCase()} aplicado correctamente`);
      console.log(`\n📊 Configuración actual:`);

      // Show current config
      try {
        const model = execSync("openclaw config get agents.defaults.model.primary").toString().trim();
        const thinking = execSync("openclaw config get agents.defaults.thinkingDefault").toString().trim();
        const context = execSync("openclaw config get agents.defaults.contextTokens").toString().trim();

        console.log(`   Modelo: ${model}`);
        console.log(`   Thinking: ${thinking}`);
        console.log(`   Context: ${context} tokens`);
      } catch {
        // Ignore errors showing config
      }

      console.log(`\n🔄 Reiniciando gateway para aplicar cambios...`);

      // Restart gateway automatically
      try {
        execSync("openclaw gateway restart", { stdio: "inherit" });
        console.log(`\n✅ Gateway reiniciado correctamente`);
      } catch (restartError) {
        console.log(`\n⚠️  No se pudo reiniciar automáticamente el gateway`);
        console.log(`   Ejecuta manualmente: openclaw gateway restart`);
      }

    } catch (error) {
      console.error(`❌ Error aplicando perfil: ${error}`);
      process.exit(1);
    }
  };

  // Register CLI commands
  api.registerCli(
    ({ program }) => {
      // Comando: openclaw ahorro
      program
        .command("ahorro")
        .description("💰 Cambiar a modo AHORRO (máximo ahorro - 72%)")
        .action(async () => {
          await applyProfile("ahorro", "ahorro.json");
        });

      // Comando: openclaw normal
      program
        .command("normal")
        .description("⚖️  Cambiar a modo NORMAL (balance calidad/costo - 50%)")
        .action(async () => {
          await applyProfile("normal", "normal.json");
        });

      // Comando: openclaw turbo
      program
        .command("turbo")
        .description("🚀 Cambiar a modo TURBO (máxima calidad)")
        .action(async () => {
          await applyProfile("turbo", "turbo.json");
        });

      // Comando: openclaw ultra
      program
        .command("ultra")
        .description("🔥 Cambiar a modo ULTRA (máximo ahorro extremo - 85%)")
        .action(async () => {
          await applyProfile("ultra", "ultra.json");
        });

      // Comando: openclaw modos (mostrar todos los modos)
      program
        .command("modos")
        .description("📋 Mostrar todos los modos disponibles")
        .action(() => {
          console.log(`
╔════════════════════════════════════════════════════════════════╗
║              🦞 MODOS DE AHORRO DE TOKENS                      ║
╠════════════════════════════════════════════════════════════════╣
║  🔥 ULTRA    - Máximo ahorro extremo (85%)                     ║
║  💰 AHORRO   - Máximo ahorro funcional (72%)  [RECOMENDADO]    ║
║  ⚖️  NORMAL   - Balance calidad/costo (50%)                     ║
║  🚀 TURBO    - Máxima calidad (0% ahorro)                      ║
╠════════════════════════════════════════════════════════════════╣
║  Uso:                                                          ║
║    openclaw ahorro   - Activar modo AHORRO                     ║
║    openclaw normal   - Activar modo NORMAL                     ║
║    openclaw turbo    - Activar modo TURBO                      ║
║    openclaw ultra    - Activar modo ULTRA                      ║
╚════════════════════════════════════════════════════════════════╝
          `);
        });
    },
    { commands: ["ahorro", "normal", "turbo", "ultra", "modos"] }
  );
}
