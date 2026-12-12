import { defineConfig } from 'vite'
import rabbita from '@rabbita/vite'

const ui = rabbita({ mainPkgDir: 'main' })

export default defineConfig({
  base: './',
  build: {
    chunkSizeWarningLimit: 1200,
  },
  // Rabbita refreshes the MoonBit build whenever it resolves a different
  // .js file. Only the virtual UI entry belongs to that plugin.
  plugins: [{
    ...ui,
    resolveId(source, ...args) {
      const entry = source.split('?', 1)[0]
      if (entry !== '/main.js' && entry !== 'main.js') return null
      return ui.resolveId.call(this, source, ...args)
    },
  }],
})
