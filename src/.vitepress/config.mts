import { defineConfig } from 'vitepress'

export default defineConfig({
  base: '/home/',
  title: 'Pages Hub',
  description: 'Central navigation portal for published research and documentation sites.',
  appearance: 'dark',
  cleanUrls: true,
  themeConfig: {
    nav: [
      { text: 'Home', link: '/' },
      { text: 'Pages', link: '/pages' },
      { text: 'About', link: '/about' },
    ],
    sidebar: [
      {
        text: 'Navigation',
        items: [
          { text: 'Home', link: '/' },
          { text: 'Pages Directory', link: '/pages' },
          { text: 'About This Hub', link: '/about' },
        ],
      },
    ],
    search: {
      provider: 'local',
    },
  },
  markdown: {
    config(md) {
      const defaultCodeInline = md.renderer.rules.code_inline
      md.renderer.rules.code_inline = (tokens, idx, options, env, self) => {
        const token = tokens[idx]
        token.attrSet('v-pre', '')
        return defaultCodeInline
          ? defaultCodeInline(tokens, idx, options, env, self)
          : `<code${self.renderAttrs(token)}>${md.utils.escapeHtml(token.content)}</code>`
      }
    },
  },
})
