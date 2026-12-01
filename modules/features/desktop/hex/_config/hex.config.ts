import { defineHexConfig } from "@hex/commands"
import { execFile } from "node:child_process"
import { promisify } from "node:util"

const run = promisify(execFile)
const rex =
  "/Users/robert/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS/rex"

export default defineHexConfig({
  transformations: {
    "rex-submit": {
      name: "Submit in Rex",
      description: "Type the dictation into the focused Rex pane and press Enter",
      transform: async (text) => {
        await run(rex, ["send"], { input: text.trim() })
        // A gap so Claude Code reads Enter as a keypress, not part of a paste.
        await new Promise((resolve) => setTimeout(resolve, 100))
        await run(rex, ["send-key", "enter"])
        return ""
      },
    },
  },
})
